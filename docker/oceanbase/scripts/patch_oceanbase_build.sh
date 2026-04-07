#!/bin/bash

set -euo pipefail

root_dir=${1:-/root/oceanbase}

perl -0pi -e '
  s#add_library\(ob_base INTERFACE\)#set(OB_LD_SCRIPT "${CMAKE_SOURCE_DIR}/rpm/ld.lds")\nset(OB_LD_SCRIPT_OPT "")\nif (EXISTS "${OB_LD_SCRIPT}")\n  file(SIZE "${OB_LD_SCRIPT}" OB_LD_SCRIPT_SIZE)\n  if (OB_LD_SCRIPT_SIZE GREATER 0)\n    set(OB_LD_SCRIPT_OPT "-Wl,-T,${OB_LD_SCRIPT}")\n  endif()\nendif()\n\nadd_library(ob_base INTERFACE)#s;
  s#-Wl,-znorelro -Wl,-T,\$\{CMAKE_SOURCE_DIR\}/rpm/ld\.lds#-Wl,-znorelro ${OB_LD_SCRIPT_OPT}#g;
' "${root_dir}/src/CMakeLists.txt"

perl -0pi -e '
  s#-Wl,-znorelro -Wl,-T,\$\{CMAKE_SOURCE_DIR\}/rpm/ld\.lds#-Wl,-znorelro ${OB_LD_SCRIPT_OPT}#g;
' "${root_dir}/src/logservice/libobcdc/src/CMakeLists.txt"

perl -0pi -e '
  s#\$\{DEP_DIR\}/lib/libssl\.a\n  \$\{DEP_DIR\}/lib/libcrypto\.a\n  \$\{DEP_DIR\}/lib/libs2\.a#\${DEP_DIR}/lib/libs2.a#s;
  s#\$\{DEP_DIR\}/lib/libicui18n\.a\n  \$\{DEP_DIR\}/lib/libicustubdata\.a\n  \$\{DEP_DIR\}/lib/libicuuc\.a#\${DEP_DIR}/lib/libicui18n.a\n  \${DEP_DIR}/lib/libicuuc.a\n  \${DEP_DIR}/lib/libicustubdata.a#s;
  s#-laio -lpthread -lcurl -ldl -lrt#-laio -lpthread -lcurl\n  \${DEP_DIR}/lib/libssl.a\n  \${DEP_DIR}/lib/libcrypto.a\n  -ldl -lrt#s;
' "${root_dir}/deps/oblib/src/CMakeLists.txt"

perl -0pi -e '
  s#  \} else if \(FALSE_IT\(\{NG_TRACE\(transmit\);\}\)\) \{\n  \} else if \(OB_FAIL\(sc_->wait\(req, wait_timeout\)\)\) \{\n    NG_TRACE\(receive\);\n    req_ = NULL; //wait fail, invalid req_\n    reuse\(\);\n    is_stream_end_ = true;\n    RPC_OBRPC_LOG\(WARN, "wait next packet fail, set req_ to null", K\(ret\), K\(wait_timeout\)\);\n  \} else if \(OB_ISNULL\(req\)\) \{\n    ret = OB_ERR_UNEXPECTED;\n    RPC_OBRPC_LOG\(ERROR, "Req should not be NULL", K\(ret\)\);\n  \} else \{\n    NG_TRACE\(receive\);\n    reuse\(\);\n    set_ob_request\(\*req\);\n    if \(!rpc_pkt_\) \{\n      RPC_REQ_OP.response_result\(req, NULL\);\n      req_ = NULL;\n      is_stream_end_ = true;\n      ret = OB_ERR_UNEXPECTED;\n      RPC_OBRPC_LOG\(ERROR, "rpc packet is NULL in stream", K\(ret\)\);\n    \} else if \(rpc_pkt_->is_stream_last\(\)\) \{\n      ret = OB_ITER_END;\n    \} else \{\n      //do nothing\n    \}\n  \}#  } else {\n    NG_TRACE(transmit);\n    if (OB_FAIL(sc_->wait(req, wait_timeout))) {\n      NG_TRACE(receive);\n      req_ = NULL; //wait fail, invalid req_\n      reuse();\n      is_stream_end_ = true;\n      RPC_OBRPC_LOG(WARN, "wait next packet fail, set req_ to null", K(ret), K(wait_timeout));\n    } else if (OB_ISNULL(req)) {\n      ret = OB_ERR_UNEXPECTED;\n      RPC_OBRPC_LOG(ERROR, "Req should not be NULL", K(ret));\n    } else {\n      NG_TRACE(receive);\n      reuse();\n      set_ob_request(*req);\n      if (!rpc_pkt_) {\n        RPC_REQ_OP.response_result(req, NULL);\n        req_ = NULL;\n        is_stream_end_ = true;\n        ret = OB_ERR_UNEXPECTED;\n        RPC_OBRPC_LOG(ERROR, "rpc packet is NULL in stream", K(ret));\n      } else if (rpc_pkt_->is_stream_last()) {\n        ret = OB_ITER_END;\n      } else {\n        //do nothing\n      }\n    }\n  }#s;
' "${root_dir}/deps/oblib/src/rpc/obrpc/ob_rpc_processor_base.cpp"

perl -0pi -e '
  s#add_library\(ob_main OBJECT main\.cpp\)\nconfig_ccls_flag\(ob_main\)\ntarget_link_libraries\(ob_main PUBLIC ob_base\)\nadd_executable\(observer\)#add_library(ob_main OBJECT main.cpp)\nconfig_ccls_flag(ob_main)\ntarget_link_libraries(ob_main PUBLIC ob_base)\n\nadd_library(ob_link_compat OBJECT ob_link_compat.cpp)\nconfig_ccls_flag(ob_link_compat)\n\nadd_executable(observer)\ntarget_sources(observer PRIVATE \$<TARGET_OBJECTS:ob_link_compat>)#s;
' "${root_dir}/src/observer/CMakeLists.txt"

cat >"${root_dir}/src/observer/ob_link_compat.cpp" <<'EOF'
#include <pthread.h>
#include <sched.h>
#include <signal.h>
#include <string.h>

extern "C" char *sys_siglist[NSIG];
char *sys_siglist[NSIG] = {};

__attribute__((constructor)) static void init_sys_siglist_compat() {
  for (int i = 0; i < NSIG; ++i) {
    const char *message = strsignal(i);
    sys_siglist[i] = const_cast<char *>(message != nullptr ? message : "Unknown signal");
  }
}

extern "C" int compat_pthread_yield(void) __asm__("pthread_yield");
int compat_pthread_yield(void) {
  return sched_yield();
}

extern "C" int compat_pthread_mutexattr_setrobust_np(
    pthread_mutexattr_t *attr, int robustness) __asm__("pthread_mutexattr_setrobust_np");
int compat_pthread_mutexattr_setrobust_np(pthread_mutexattr_t *attr, int robustness) {
  return pthread_mutexattr_setrobust(attr, robustness);
}

extern "C" int compat_pthread_mutex_consistent_np(
    pthread_mutex_t *mutex) __asm__("pthread_mutex_consistent_np");
int compat_pthread_mutex_consistent_np(pthread_mutex_t *mutex) {
  return pthread_mutex_consistent(mutex);
}
EOF
