#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <assert.h>

#include <string>
#include <iostream>
#include <vector>

#include "jni.h"
#include "client.hh"

#define CHECK_ENV_RET(v)                                  \
    if ((v) == NULL) {                                    \
        env->ExceptionDescribe();                         \
        env->ExceptionClear();                            \
        throw cJDBCException("JNIEnv Operation failed."); \
    }

#define CHECK_CALL_EXCEPTION()    \
    if (env->ExceptionCheck()) {  \
        env->ExceptionDescribe(); \
        env->ExceptionClear();    \
        throw cJDBCException("Call operation failed."); \
    }

using namespace std;

class cJDBCException : public std::exception {
   public:
    cJDBCException(const std::string &message) : m_message(message) {}
    virtual const char *what() const noexcept override {
        return m_message.c_str();
    }

   private:
    std::string m_message;
};

cJDBC::cJDBC(std::string const &_jdbcJarPath,
             std::string const &_handlerClassName,
             std::string const &_jdbcClassName, std::string const &_databaseUri,
             std::string const &_username, std::string const &_password)
    : jdbcJarPath(_jdbcJarPath),
      handlerClassName(_handlerClassName),
      jdbcClassName(_jdbcClassName),
      databaseUri(_databaseUri),
      username(_username),
      password(_password) {
    // Set up the classpath for the JDBC driver
    char classpath[1024];
    snprintf(classpath, sizeof(classpath), "-Djava.class.path=%s",
             jdbcJarPath.data());

    // Set up the JVM options
    JavaVMOption options[] = {
        {classpath, NULL},
    };
    JavaVMInitArgs vm_args = {
        .version = JNI_VERSION_1_8,
        .nOptions = sizeof(options) / sizeof(JavaVMOption),
        .options = options,
        .ignoreUnrecognized = JNI_TRUE,
    };

    // Create the JVM instance
    if (JNI_CreateJavaVM(&jvm, (void **)&env, &vm_args) != JNI_OK) {
        throw cJDBCException("CreateJavaVM Failed.");
    }

    jvm->AttachCurrentThread((void **)&env, NULL);

    jclass cls = env->FindClass(handlerClassName.data());
    CHECK_ENV_RET(cls);

    auto constructor = env->GetMethodID(cls, "<init>", "()V");
    CHECK_ENV_RET(constructor);
    jdbcHandler = env->NewObject(cls, constructor);
    CHECK_ENV_RET(jdbcHandler);

    auto connectsig =
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/"
        "String;Ljava/lang/String;)V";
    auto executesig = "(Ljava/lang/String;)V";
    auto getresultlistsig = "()[Ljava/lang/String;";
    auto getcolcountsig = "()I";
    auto executemetaquerysig = "()V";
    auto setcatalogsig = "(Ljava/lang/String;)V";
    auto cleardatabasesig = "()Z";

    connectMethod = env->GetMethodID(cls, "connect", connectsig);
    CHECK_ENV_RET(connectMethod);

    executeMethod = env->GetMethodID(cls, "executeSQL", executesig);
    CHECK_ENV_RET(executeMethod);

    closeMethod = env->GetMethodID(cls, "close", "()V");
    CHECK_ENV_RET(closeMethod);

    getResultListMethod =
        env->GetMethodID(cls, "getResultList", getresultlistsig);
    CHECK_ENV_RET(getResultListMethod);

    getColCountMethod = env->GetMethodID(cls, "getColCount", getcolcountsig);
    CHECK_ENV_RET(getColCountMethod);

    executeMetaQueryMethod = env->GetMethodID(cls, "executeMetaQuery", executemetaquerysig);
    CHECK_ENV_RET(executeMetaQueryMethod);

    setCatalogMethod = env->GetMethodID(cls, "setCatalog", setcatalogsig);
    CHECK_ENV_RET(setCatalogMethod);

    clearDatabaseMethod = env->GetMethodID(cls, "clearDatabase", cleardatabasesig);
    CHECK_ENV_RET(clearDatabaseMethod);

    std::cerr << "Prepare to connect." << std::endl;

    jstring jJdbcClassName = env->NewStringUTF(jdbcClassName.data());
    jstring jDatabaseUri = env->NewStringUTF(databaseUri.data());
    jstring jUsername = env->NewStringUTF(username.data());
    jstring jPassword = env->NewStringUTF(password.data());

    env->CallVoidMethod(jdbcHandler, connectMethod, jJdbcClassName,
                        jDatabaseUri, jUsername, jPassword);

    env->DeleteLocalRef(jJdbcClassName);
    env->DeleteLocalRef(jDatabaseUri);
    env->DeleteLocalRef(jUsername);
    env->DeleteLocalRef(jPassword);

    CHECK_CALL_EXCEPTION();
}

cJDBC::ResultSet cJDBC::getMetadataTuples() {
    jobjectArray stringArray = (jobjectArray)env->CallObjectMethod(
            jdbcHandler, getResultListMethod);
    env->CallVoidMethod(jdbcHandler, executeMetaQueryMethod);
    return _extractResultSetFromJavaHandlerWithExceptionCheck();
}

cJDBC::ResultSet cJDBC::execute(std::string const &str) {
    jstring jStr = env->NewStringUTF(str.data());
    env->CallVoidMethod(jdbcHandler, executeMethod, jStr);
    env->DeleteLocalRef(jStr);
    return _extractResultSetFromJavaHandlerWithExceptionCheck();
}

bool cJDBC::clearDatabase() {
    jboolean jbool = env->CallBooleanMethod(jdbcHandler, clearDatabaseMethod);

    if (env->ExceptionCheck()) {
        env->ExceptionDescribe();
        env->ExceptionClear();
        return false;
    } else {
        return jbool;
    }
}

bool cJDBC::setCatalog(std::string const &catalog) {
    jstring jStr = env->NewStringUTF(catalog.data());
    env->CallVoidMethod(jdbcHandler, setCatalogMethod, jStr);
    env->DeleteLocalRef(jStr);

    if (env->ExceptionCheck()) {
        env->ExceptionDescribe();
        env->ExceptionClear();
        return false;
    } else {
        return true;
    }
}

cJDBC::ResultSet cJDBC::_extractResultSetFromJavaHandlerWithExceptionCheck() {
    if (!env->ExceptionCheck()) {
        // SQL execution success.
        return _extractResultSetFromJavaHandlerNoExceptionCheck();
    } else {
        // SQL execution failed.

        auto exception_message = _printExceptionInfoOfJavaHandler();

        return {.result = std::vector<std::string>(),
                .colCount = 0,
                .errmsg = std::move(exception_message)};
    }
}

cJDBC::ResultSet cJDBC::_extractResultSetFromJavaHandlerNoExceptionCheck() {
    jobjectArray stringArray =
        (jobjectArray)env->CallObjectMethod(jdbcHandler, getResultListMethod);

    CHECK_CALL_EXCEPTION();

    std::vector<std::string> vec;

    jsize len = env->GetArrayLength(stringArray);

    for (jsize i = 0; i < len; i++) {
        jstring str = (jstring)env->GetObjectArrayElement(stringArray, i);

        if (env->IsSameObject(str, nullptr)) {
            vec.push_back("");
        } else {
            const char *c_str = env->GetStringUTFChars(str, nullptr);
            std::string cpp_str(c_str);
            env->ReleaseStringUTFChars(str, c_str);
            vec.push_back(cpp_str);
            env->DeleteLocalRef(str);
        }
    }

    env->DeleteLocalRef(stringArray);

    jint colcount = env->CallIntMethod(jdbcHandler, getColCountMethod);

    return {.result = vec, .colCount = colcount, .errmsg = ""};
}

std::string cJDBC::_printExceptionInfoOfJavaHandler() {

    if (!env->ExceptionCheck()) {
        return "";
    }

    jthrowable j_exception = env->ExceptionOccurred();
    env->ExceptionClear();

    jmethodID j_get_message_method =
        env->GetMethodID(env->FindClass("java/lang/Throwable"), "getMessage",
                         "()Ljava/lang/String;");

    // Call getMessage() on the exception object to obtain the exception
    // message
    jstring j_exception_message =
        (jstring)env->CallObjectMethod(j_exception, j_get_message_method);

    // Convert the jstring to a C++ string
    const char *c_exception_message =
        env->GetStringUTFChars(j_exception_message, NULL);
    std::string exception_message(c_exception_message);
    env->ReleaseStringUTFChars(j_exception_message, c_exception_message);

    env->DeleteLocalRef(j_exception_message);
    env->DeleteLocalRef(j_exception);

    // Do something with the exception message
    // std::cout << "Exception message: " << exception_message << std::endl;

    return exception_message;
}

cJDBC::~cJDBC() noexcept(false) {
    env->CallVoidMethod(jdbcHandler, closeMethod);

    CHECK_CALL_EXCEPTION();

    jvm->DestroyJavaVM();
}

int main(int argc, char *argv[]) {
    if (argc != 7) {
        printf(
            "Usage: %s <jdbc_jar_path> <handler_class_name> <jdbc_class_name> <database_uri> "
            "<username> <password>\n",
            argv[0]);
        return 1;
    }

    cJDBC cjdbc(argv[1], argv[2], argv[3], argv[4], argv[5], argv[6]);

    std::cerr << "Connection build." << std::endl;

    // cjdbc.execute("create database ooo");

    cjdbc.setCatalog("public");

    std::string sql;

    while (std::getline(std::cin, sql)) {
        auto resultSet = cjdbc.execute(sql);

        std::cerr << "ResultSet size = " << resultSet.result.size()
                  << std::endl;

        for (int i = 0; i < (int)resultSet.result.size();
             i += resultSet.colCount) {
            std::cout << "(";
            for (int j = i; j < i + resultSet.colCount; ++j) {
                if (j != i) {
                    std::cout << ",";
                }
                std::cout << resultSet.result[j];
            }
            std::cout << ")";
            std::cout << std::endl;
        }

        std::cerr << "Execution finished." << std::endl;
    }

    // jstring jClassPath = env->NewStringUTF();

    return 0;
}
