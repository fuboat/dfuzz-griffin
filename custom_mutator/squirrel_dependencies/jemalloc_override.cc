#define JEMALLOC_NO_DEMANGLE

#include <cstddef>
#include <cstdlib>
#include <jemalloc/jemalloc.h>
#include <new>

namespace {

[[nodiscard]] void *jemalloc_alloc(std::size_t size) {
  if (void *ptr = je_malloc(size)) {
    return ptr;
  }
  throw std::bad_alloc{};
}

[[nodiscard]] void *jemalloc_aligned_alloc(std::size_t size,
                                           std::align_val_t align) {
  if (void *ptr = je_aligned_alloc(static_cast<std::size_t>(align), size)) {
    return ptr;
  }
  throw std::bad_alloc{};
}

}  // namespace

void *operator new(std::size_t size) { return jemalloc_alloc(size); }

void operator delete(void *ptr) noexcept { je_free(ptr); }

void operator delete(void *ptr, std::size_t) noexcept { je_free(ptr); }

void *operator new(std::size_t size, std::align_val_t align) {
  return jemalloc_aligned_alloc(size, align);
}

void operator delete(void *ptr, std::align_val_t) noexcept { je_free(ptr); }

void operator delete(void *ptr, std::size_t, std::align_val_t) noexcept {
  je_free(ptr);
}

void *operator new[](std::size_t size) { return jemalloc_alloc(size); }

void operator delete[](void *ptr) noexcept { je_free(ptr); }

void operator delete[](void *ptr, std::size_t) noexcept { je_free(ptr); }

void *operator new[](std::size_t size, std::align_val_t align) {
  return jemalloc_aligned_alloc(size, align);
}

void operator delete[](void *ptr, std::align_val_t) noexcept { je_free(ptr); }

void operator delete[](void *ptr, std::size_t, std::align_val_t) noexcept {
  je_free(ptr);
}
