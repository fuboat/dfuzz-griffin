#ifndef CJDBC_CLIENT_HH
#define CJDBC_CLIENT_HH

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <assert.h>

#include <string>
#include <iostream>
#include <vector>

#include "jni.h"

struct cJDBC {
public:

    struct ResultSet {
        std::vector<std::string> result;
        int colCount;
        std::string errmsg;
    };

    cJDBC(std::string const &_jdbcJarPath, std::string const &_handlerClassName,
          std::string const &_jdbcClassName, std::string const &_databaseUri,
          std::string const &_username, std::string const &_password);

    ResultSet execute(std::string const & str);
    ResultSet getMetadataTuples();
    bool clearDatabase();
    bool setCatalog(std::string const & catalog);

    ~cJDBC() noexcept(false);

private:

    std::string jdbcJarPath;
    std::string handlerClassName;
    std::string jdbcClassName;
    std::string databaseUri;
    std::string username;
    std::string password;

    JavaVM *jvm = NULL;
    JNIEnv *env = NULL;
    jobject jdbcHandler;
    jmethodID connectMethod, executeMethod, closeMethod, getResultListMethod,
        getColCountMethod, executeMetaQueryMethod, setCatalogMethod,
        clearDatabaseMethod;

    ResultSet _extractResultSetFromJavaHandlerWithExceptionCheck();
    ResultSet _extractResultSetFromJavaHandlerNoExceptionCheck();
    std::string _printExceptionInfoOfJavaHandler();
};

#endif