#ifndef __DEBUG_HELPER__
#define __DEBUG_HELPER__

#include <iostream>
#include <ostream>
#include <utility>
#include <vector>
#include <string>
#include <array>

template <typename T>
struct debug_for_container {

  const T & container;

  debug_for_container(const T & _v): container(_v) {}
};

template <typename T> 
debug_for_container<T>
get_debug_for_container(const T & container) {

  return debug_for_container<T>(container);

}

template <typename T1, typename T2>
std::ostream & operator<<(std::ostream & out, const std::pair<T1, T2> & v);

template <typename T>
std::ostream & operator<<(std::ostream & out, const std::vector<T> & v) {

    out << "{";
    size_t last = v.size() - 1;
    for(size_t i = 0; i < v.size(); ++i) {
        out << v[i];
        if (i != last) 
            out << ", ";
    }
    out << "}";
    return out;
}

template <typename T1, typename T2>
std::ostream & operator<<(std::ostream & out, const std::pair<T1, T2> & v) {
  out << "(" << v.first << ", " << v.second << ")";

  return out;
}

template <typename T>
std::ostream & operator<<(std::ostream & out, const debug_for_container<T> & v) {

  bool first = true;
  
  out << "{";

  for (auto it = std::cbegin(v.container); it != std::cend(v.container); ++ it) {

    if (first) {
      first = false;
    } else {
      out << ", ";
    }

    out << *it;
  }

  out << "}";

  return out;
}

#define SQLSIM_DEBUG_VAR(X)                                                 \
    if (1) {                                                                \
        if (getenv("SQLSIM_DEBUG") != NULL)                                 \
            std::cerr << std::endl                                          \
                      << std::endl                                          \
                      << __FILE__ << ":" << __LINE__ << "/" << __FUNCTION__ \
                      << std::endl                                          \
                      << "[" << #X << "]" << (X) << std::endl;              \
    }

#endif /* __DEBUG_HELPER */
