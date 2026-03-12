#include <dlfcn.h>
#include <sys/stat.h>

#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <exception>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <optional>
#include <string>
#include <utility>
#include <vector>

#include <unistd.h>

namespace fs = std::filesystem;

namespace {

using afl_custom_init_t = void *(*)(void *, unsigned int);
using afl_custom_fuzz_t = size_t (*)(void *, uint8_t *, size_t, uint8_t **,
                                     uint8_t *, size_t, size_t);
using afl_custom_fuzz_count_t = unsigned int (*)(void *, const unsigned char *,
                                                 size_t);
using afl_custom_post_process_t = size_t (*)(void *, unsigned char *, size_t,
                                             unsigned char **);
using afl_custom_queue_new_entry_t = uint8_t (*)(void *, const unsigned char *,
                                                 const unsigned char *);
using afl_custom_deinit_t = void (*)(void *);

struct MutatorHooks {
  std::string path;
  void *dl_handle = nullptr;
  void *data = nullptr;
  afl_custom_init_t init = nullptr;
  afl_custom_fuzz_t fuzz = nullptr;
  afl_custom_fuzz_count_t fuzz_count = nullptr;
  afl_custom_post_process_t post_process = nullptr;
  afl_custom_queue_new_entry_t queue_new_entry = nullptr;
  afl_custom_deinit_t deinit = nullptr;
};

struct Options {
  std::vector<std::string> mutators;
  std::vector<std::string> env_kv_pairs;
  std::optional<std::string> input_file;
  std::optional<std::string> queue_new_file;
  std::optional<std::string> queue_orig_file;
  std::optional<std::string> trace_dir;
  bool run_fuzz = false;
  bool run_post_process = false;
  bool run_queue_new_entry = false;
  bool write_queue_from_input = false;
  bool write_queue_from_fuzz = false;
  bool write_queue_from_post = false;
  bool skip_deinit = false;
  unsigned int fuzz_iteration = 0;
};

std::string read_file(const std::string &path) {
  std::ifstream ifs(path, std::ios::binary);
  if (!ifs) {
    throw std::runtime_error("failed to open file for reading: " + path);
  }
  return std::string((std::istreambuf_iterator<char>(ifs)),
                     std::istreambuf_iterator<char>());
}

void write_file(const std::string &path, const std::string &content) {
  fs::create_directories(fs::path(path).parent_path());
  std::ofstream ofs(path, std::ios::binary | std::ios::trunc);
  if (!ofs) {
    throw std::runtime_error("failed to open file for writing: " + path);
  }
  ofs.write(content.data(), static_cast<std::streamsize>(content.size()));
}

void write_trace_blob(const std::optional<std::string> &trace_dir,
                     size_t step,
                     const std::string &label,
                     const std::string &blob) {
  if (!trace_dir) {
    return;
  }
  char filename[64];
  snprintf(filename, sizeof(filename), "%03zu_%s.bin", step, label.c_str());
  write_file((fs::path(*trace_dir) / filename).string(), blob);
}

void write_trace_text(const std::optional<std::string> &trace_dir,
                     size_t step,
                     const std::string &label,
                     const std::string &text) {
  if (!trace_dir) {
    return;
  }
  char filename[64];
  snprintf(filename, sizeof(filename), "%03zu_%s.txt", step, label.c_str());
  write_file((fs::path(*trace_dir) / filename).string(), text);
}

std::string format_hook_presence(const MutatorHooks &hooks) {
  auto yn = [](const void *ptr) { return ptr ? "yes" : "no"; };
  char buffer[512];
  snprintf(buffer, sizeof(buffer),
           "init=%s fuzz=%s fuzz_count=%s post_process=%s queue_new_entry=%s deinit=%s",
           yn(reinterpret_cast<const void *>(hooks.init)),
           yn(reinterpret_cast<const void *>(hooks.fuzz)),
           yn(reinterpret_cast<const void *>(hooks.fuzz_count)),
           yn(reinterpret_cast<const void *>(hooks.post_process)),
           yn(reinterpret_cast<const void *>(hooks.queue_new_entry)),
           yn(reinterpret_cast<const void *>(hooks.deinit)));
  return std::string(buffer);
}

std::string format_size_message(const std::string &path) {
  struct stat st {};
  if (stat(path.c_str(), &st) != 0) {
    return "missing";
  }
  char buffer[128];
  snprintf(buffer, sizeof(buffer), "%lld bytes",
           static_cast<long long>(st.st_size));
  return std::string(buffer);
}

void ensure_parent_dir(const std::optional<std::string> &path) {
  if (path && fs::path(*path).has_parent_path()) {
    fs::create_directories(fs::path(*path).parent_path());
  }
}

Options parse_args(int argc, char **argv) {
  Options options;

  for (int i = 1; i < argc; ++i) {
    std::string arg = argv[i];

    auto require_value = [&](const char *name) -> std::string {
      if (i + 1 >= argc) {
        throw std::runtime_error(std::string("missing value after ") + name);
      }
      return std::string(argv[++i]);
    };

    if (arg == "--mutator") {
      options.mutators.push_back(require_value("--mutator"));
    } else if (arg == "--setenv") {
      options.env_kv_pairs.push_back(require_value("--setenv"));
    } else if (arg == "--input") {
      options.input_file = require_value("--input");
    } else if (arg == "--queue-new") {
      options.queue_new_file = require_value("--queue-new");
    } else if (arg == "--queue-orig") {
      options.queue_orig_file = require_value("--queue-orig");
    } else if (arg == "--trace-dir") {
      options.trace_dir = require_value("--trace-dir");
    } else if (arg == "--run-fuzz") {
      options.run_fuzz = true;
    } else if (arg == "--run-post-process") {
      options.run_post_process = true;
    } else if (arg == "--run-queue-new-entry") {
      options.run_queue_new_entry = true;
    } else if (arg == "--write-queue-from-input") {
      options.write_queue_from_input = true;
    } else if (arg == "--write-queue-from-fuzz") {
      options.write_queue_from_fuzz = true;
    } else if (arg == "--write-queue-from-post") {
      options.write_queue_from_post = true;
    } else if (arg == "--skip-deinit") {
      options.skip_deinit = true;
    } else if (arg == "--fuzz-iteration") {
      options.fuzz_iteration = static_cast<unsigned int>(std::stoul(require_value("--fuzz-iteration")));
    } else if (arg == "--help") {
      std::cout
          << "Usage: custom_mutator_hook_replayer --mutator path.so [--mutator path.so ...] [options]\n"
          << "Options:\n"
          << "  --setenv KEY=VALUE           set one environment variable before init\n"
          << "  --input FILE                 input testcase for fuzz/post_process\n"
          << "  --run-fuzz                   call fuzz_count/fuzz once for each mutator that exports them\n"
          << "  --run-post-process           call post_process in mutator order on the current buffer\n"
          << "  --queue-new FILE             queue file path used by queue_new_entry\n"
          << "  --queue-orig FILE            mother queue file path for queue_new_entry\n"
          << "  --run-queue-new-entry        call queue_new_entry in mutator order\n"
          << "  --write-queue-from-input     write input buffer into --queue-new before queue_new_entry\n"
          << "  --write-queue-from-fuzz      write raw fuzz buffer into --queue-new before queue_new_entry\n"
          << "  --write-queue-from-post      write post-processed buffer into --queue-new before queue_new_entry\n"
          << "  --trace-dir DIR              save step-by-step buffers and logs\n"
          << "  --skip-deinit                do not call afl_custom_deinit\n"
          << "  --fuzz-iteration N           use the Nth fuzz output when fuzz_count>1 (default 0)\n";
      std::exit(0);
    } else {
      throw std::runtime_error("unknown argument: " + arg);
    }
  }

  if (options.mutators.empty()) {
    throw std::runtime_error("at least one --mutator is required");
  }

  unsigned int queue_sources =
      static_cast<unsigned int>(options.write_queue_from_input) +
      static_cast<unsigned int>(options.write_queue_from_fuzz) +
      static_cast<unsigned int>(options.write_queue_from_post);
  if (queue_sources > 1) {
    throw std::runtime_error(
        "choose at most one of --write-queue-from-input/--write-queue-from-fuzz/--write-queue-from-post");
  }

  return options;
}

void apply_environment(const std::vector<std::string> &env_kv_pairs) {
  for (const auto &kv : env_kv_pairs) {
    auto pos = kv.find('=');
    if (pos == std::string::npos || pos == 0) {
      throw std::runtime_error("invalid KEY=VALUE pair for --setenv: " + kv);
    }
    auto key = kv.substr(0, pos);
    auto value = kv.substr(pos + 1);
    if (setenv(key.c_str(), value.c_str(), 1) != 0) {
      throw std::runtime_error("setenv failed for key: " + key);
    }
  }
}

MutatorHooks load_mutator(const std::string &path) {
  MutatorHooks hooks;
  hooks.path = path;
  hooks.dl_handle = dlopen(path.c_str(), RTLD_NOW);
  if (!hooks.dl_handle) {
    throw std::runtime_error(std::string("dlopen failed for ") + path + ": " + dlerror());
  }

  hooks.init = reinterpret_cast<afl_custom_init_t>(dlsym(hooks.dl_handle, "afl_custom_init"));
  if (!hooks.init) {
    throw std::runtime_error("required symbol afl_custom_init not found in " + path);
  }
  hooks.fuzz = reinterpret_cast<afl_custom_fuzz_t>(dlsym(hooks.dl_handle, "afl_custom_fuzz"));
  hooks.fuzz_count = reinterpret_cast<afl_custom_fuzz_count_t>(dlsym(hooks.dl_handle, "afl_custom_fuzz_count"));
  hooks.post_process = reinterpret_cast<afl_custom_post_process_t>(dlsym(hooks.dl_handle, "afl_custom_post_process"));
  hooks.queue_new_entry = reinterpret_cast<afl_custom_queue_new_entry_t>(dlsym(hooks.dl_handle, "afl_custom_queue_new_entry"));
  hooks.deinit = reinterpret_cast<afl_custom_deinit_t>(dlsym(hooks.dl_handle, "afl_custom_deinit"));
  return hooks;
}

std::string run_fuzz_stage(const Options &options,
                           std::vector<MutatorHooks> &mutators,
                           const std::string &input_blob,
                           const std::optional<std::string> &trace_dir,
                           size_t &step) {
  std::string current = input_blob;
  write_trace_blob(trace_dir, step++, "fuzz_input", current);

  for (size_t i = 0; i < mutators.size(); ++i) {
    auto &hooks = mutators[i];
    if (!hooks.fuzz) {
      continue;
    }

    unsigned int count = 1;
    if (hooks.fuzz_count) {
      count = hooks.fuzz_count(hooks.data,
                               reinterpret_cast<const unsigned char *>(current.data()),
                               current.size());
    }

    std::cout << "[fuzz] mutator " << hooks.path << " fuzz_count=" << count << "\n";

    if (count == 0) {
      std::cout << "[fuzz] mutator " << hooks.path << " reported fuzz_count=0, skipping fuzz\n";
      write_trace_text(trace_dir, step++, "fuzz_skip_" + std::to_string(i),
                       "fuzz_count=0\n");
      continue;
    }

    if (options.fuzz_iteration >= count) {
      throw std::runtime_error("requested --fuzz-iteration is out of range for mutator: " + hooks.path);
    }

    uint8_t *out_buf = nullptr;
    size_t out_size = 0;
    for (unsigned int iter = 0; iter <= options.fuzz_iteration; ++iter) {
      out_size = hooks.fuzz(hooks.data,
                            reinterpret_cast<uint8_t *>(current.data()),
                            current.size(),
                            &out_buf,
                            nullptr,
                            0,
                            0);
    }

    if (out_buf == nullptr && out_size > 0) {
      throw std::runtime_error("fuzz returned size > 0 but out_buf is null for mutator: " + hooks.path);
    }

    current.assign(reinterpret_cast<const char *>(out_buf), out_size);
    std::cout << "[fuzz] mutator " << hooks.path << " produced " << out_size << " bytes\n";
    write_trace_blob(trace_dir, step++, "after_fuzz_" + std::to_string(i), current);
  }

  return current;
}

std::string run_post_process_stage(std::vector<MutatorHooks> &mutators,
                                   const std::string &input_blob,
                                   const std::optional<std::string> &trace_dir,
                                   size_t &step) {
  std::string current = input_blob;
  write_trace_blob(trace_dir, step++, "post_input", current);

  for (size_t i = 0; i < mutators.size(); ++i) {
    auto &hooks = mutators[i];
    if (!hooks.post_process) {
      continue;
    }

    unsigned char *out_buf = nullptr;
    size_t out_size = hooks.post_process(hooks.data,
                                         reinterpret_cast<unsigned char *>(current.data()),
                                         current.size(),
                                         &out_buf);
    if (out_buf == nullptr && out_size > 0) {
      throw std::runtime_error("post_process returned size > 0 but out_buf is null for mutator: " + hooks.path);
    }

    std::string next(reinterpret_cast<const char *>(out_buf), out_size);
    std::cout << "[post_process] mutator " << hooks.path << " produced " << out_size << " bytes\n";
    write_trace_blob(trace_dir, step++, "after_post_" + std::to_string(i), next);

    if (out_buf != reinterpret_cast<unsigned char *>(current.data())) {
      free(out_buf);
    }

    current = std::move(next);
  }

  return current;
}

void maybe_write_queue_source(const Options &options,
                              const std::string &input_blob,
                              const std::string &fuzz_blob,
                              const std::string &post_blob) {
  if (!options.queue_new_file) {
    return;
  }

  if (options.write_queue_from_input) {
    write_file(*options.queue_new_file, input_blob);
  } else if (options.write_queue_from_fuzz) {
    write_file(*options.queue_new_file, fuzz_blob);
  } else if (options.write_queue_from_post) {
    write_file(*options.queue_new_file, post_blob);
  }
}

void run_queue_new_entry_stage(std::vector<MutatorHooks> &mutators,
                               const Options &options,
                               const std::optional<std::string> &trace_dir,
                               size_t &step) {
  if (!options.queue_new_file) {
    throw std::runtime_error("--run-queue-new-entry requires --queue-new");
  }

  std::cout << "[queue] initial size of " << *options.queue_new_file << ": "
            << format_size_message(*options.queue_new_file) << "\n";
  if (fs::exists(*options.queue_new_file)) {
    write_trace_blob(trace_dir, step++, "queue_before", read_file(*options.queue_new_file));
  }

  for (size_t i = 0; i < mutators.size(); ++i) {
    auto &hooks = mutators[i];
    if (!hooks.queue_new_entry) {
      continue;
    }

    uint8_t updated = hooks.queue_new_entry(
        hooks.data,
        reinterpret_cast<const unsigned char *>(options.queue_new_file->c_str()),
        options.queue_orig_file
            ? reinterpret_cast<const unsigned char *>(options.queue_orig_file->c_str())
            : nullptr);

    std::cout << "[queue] mutator " << hooks.path << " returned updated="
              << static_cast<unsigned int>(updated) << ", file now "
              << format_size_message(*options.queue_new_file) << "\n";

    if (fs::exists(*options.queue_new_file)) {
      write_trace_blob(trace_dir, step++, "after_queue_" + std::to_string(i),
                       read_file(*options.queue_new_file));
    }
  }
}

}  // namespace

int main(int argc, char **argv) {
  try {
    Options options = parse_args(argc, argv);
    ensure_parent_dir(options.queue_new_file);
    if (options.trace_dir) {
      fs::create_directories(*options.trace_dir);
    }

    apply_environment(options.env_kv_pairs);

    std::vector<MutatorHooks> mutators;
    mutators.reserve(options.mutators.size());
    for (const auto &path : options.mutators) {
      mutators.push_back(load_mutator(path));
    }

    for (auto &hooks : mutators) {
      hooks.data = hooks.init(nullptr, 0);
      std::cout << "[init] " << hooks.path << " -> data=" << hooks.data
                << " | " << format_hook_presence(hooks) << "\n";
    }

    std::string input_blob;
    if (options.input_file) {
      input_blob = read_file(*options.input_file);
      std::cout << "[input] loaded " << input_blob.size() << " bytes from "
                << *options.input_file << "\n";
    }

    size_t step = 0;
    std::string fuzz_blob = input_blob;
    std::string post_blob = fuzz_blob;

    if (options.run_fuzz) {
      fuzz_blob = run_fuzz_stage(options, mutators, input_blob, options.trace_dir, step);
    }

    if (options.run_post_process) {
      post_blob = run_post_process_stage(mutators, fuzz_blob, options.trace_dir, step);
    }

    maybe_write_queue_source(options, input_blob, fuzz_blob, post_blob);

    if (options.run_queue_new_entry) {
      run_queue_new_entry_stage(mutators, options, options.trace_dir, step);
    }

    if (!options.skip_deinit) {
      for (auto it = mutators.rbegin(); it != mutators.rend(); ++it) {
        if (it->deinit) {
          it->deinit(it->data);
        }
        if (it->dl_handle) {
          dlclose(it->dl_handle);
        }
      }
      return 0;
    }

    fflush(stdout);
    fflush(stderr);
    _exit(0);
  } catch (const std::exception &e) {
    std::cerr << "custom_mutator_hook_replayer error: " << e.what() << '\n';
    return 1;
  }
}
