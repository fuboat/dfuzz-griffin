include_directories(
    /usr/lib/jvm/java-8-openjdk-amd64/include/
    /usr/lib/jvm/java-8-openjdk-amd64/include/linux
)

set(CMAKE_C_COMPILER clang-12)
set(CMAKE_CXX_COMPILER clang++-12)

set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -g")

# set(MY_LDFLAGS "-Wl,-rpath=/usr/lib/jvm/java-8")
# set(CMAKE_EXE_LINKER_FLAGS ${MY_LDFLAGS})
# set(CMAKE_MODULE_LINKER_FLAGS ${MY_LDFLAGS})

add_library(jdbc_plugin MODULE jdbc_plugin.cpp client client.cpp)
add_executable(client client.cpp)
target_link_libraries(client /usr/lib/jvm/java-8-openjdk-amd64/jre/lib/amd64/server/libjvm.so)
target_link_libraries(jdbc_plugin /usr/lib/jvm/java-8-openjdk-amd64/jre/lib/amd64/server/libjvm.so)
target_link_libraries(jdbc_plugin sqlsim ${EXTRA_LIBS})

function(add_javaclass javaclassname)
    add_custom_command(
        OUTPUT ${CMAKE_CURRENT_BINARY_DIR}/com/griffin/${javaclassname}.class
        DEPENDS ${CMAKE_CURRENT_SOURCE_DIR}/java/com/griffin/${javaclassname}.java

        COMMAND /usr/lib/jvm/java-8-openjdk-amd64/bin/javac
        -d ${CMAKE_CURRENT_BINARY_DIR} 
        ${CMAKE_CURRENT_SOURCE_DIR}/java/com/griffin/${javaclassname}.java
    )
    add_custom_target(${javaclassname} DEPENDS ${CMAKE_CURRENT_BINARY_DIR}/com/griffin/${javaclassname}.class)
    add_dependencies(jdbc_plugin ${javaclassname})
endfunction()

add_javaclass(JdbcHandler)
add_javaclass(GriddbJdbcHandler)
add_dependencies(GriddbJdbcHandler JdbcHandler)