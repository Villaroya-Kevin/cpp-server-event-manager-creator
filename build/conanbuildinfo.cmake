include(CMakeParseArguments)

macro(conan_find_apple_frameworks FRAMEWORKS_FOUND FRAMEWORKS SUFFIX BUILD_TYPE)
    if(APPLE)
        if(CMAKE_BUILD_TYPE)
            set(_BTYPE ${CMAKE_BUILD_TYPE})
        elseif(NOT BUILD_TYPE STREQUAL "")
            set(_BTYPE ${BUILD_TYPE})
        endif()
        if(_BTYPE)
            if(${_BTYPE} MATCHES "Debug|_DEBUG")
                set(CONAN_FRAMEWORKS${SUFFIX} ${CONAN_FRAMEWORKS${SUFFIX}_DEBUG} ${CONAN_FRAMEWORKS${SUFFIX}})
                set(CONAN_FRAMEWORK_DIRS${SUFFIX} ${CONAN_FRAMEWORK_DIRS${SUFFIX}_DEBUG} ${CONAN_FRAMEWORK_DIRS${SUFFIX}})
            elseif(${_BTYPE} MATCHES "Release|_RELEASE")
                set(CONAN_FRAMEWORKS${SUFFIX} ${CONAN_FRAMEWORKS${SUFFIX}_RELEASE} ${CONAN_FRAMEWORKS${SUFFIX}})
                set(CONAN_FRAMEWORK_DIRS${SUFFIX} ${CONAN_FRAMEWORK_DIRS${SUFFIX}_RELEASE} ${CONAN_FRAMEWORK_DIRS${SUFFIX}})
            elseif(${_BTYPE} MATCHES "RelWithDebInfo|_RELWITHDEBINFO")
                set(CONAN_FRAMEWORKS${SUFFIX} ${CONAN_FRAMEWORKS${SUFFIX}_RELWITHDEBINFO} ${CONAN_FRAMEWORKS${SUFFIX}})
                set(CONAN_FRAMEWORK_DIRS${SUFFIX} ${CONAN_FRAMEWORK_DIRS${SUFFIX}_RELWITHDEBINFO} ${CONAN_FRAMEWORK_DIRS${SUFFIX}})
            elseif(${_BTYPE} MATCHES "MinSizeRel|_MINSIZEREL")
                set(CONAN_FRAMEWORKS${SUFFIX} ${CONAN_FRAMEWORKS${SUFFIX}_MINSIZEREL} ${CONAN_FRAMEWORKS${SUFFIX}})
                set(CONAN_FRAMEWORK_DIRS${SUFFIX} ${CONAN_FRAMEWORK_DIRS${SUFFIX}_MINSIZEREL} ${CONAN_FRAMEWORK_DIRS${SUFFIX}})
            endif()
        endif()
        foreach(_FRAMEWORK ${FRAMEWORKS})
            # https://cmake.org/pipermail/cmake-developers/2017-August/030199.html
            find_library(CONAN_FRAMEWORK_${_FRAMEWORK}_FOUND NAMES ${_FRAMEWORK} PATHS ${CONAN_FRAMEWORK_DIRS${SUFFIX}} CMAKE_FIND_ROOT_PATH_BOTH)
            if(CONAN_FRAMEWORK_${_FRAMEWORK}_FOUND)
                list(APPEND ${FRAMEWORKS_FOUND} ${CONAN_FRAMEWORK_${_FRAMEWORK}_FOUND})
            else()
                message(FATAL_ERROR "Framework library ${_FRAMEWORK} not found in paths: ${CONAN_FRAMEWORK_DIRS${SUFFIX}}")
            endif()
        endforeach()
    endif()
endmacro()


#################
###  CMAKE-COMMON-OPTIONS
#################
set(CONAN_CMAKE-COMMON-OPTIONS_ROOT "/home/villaroya/.conan/data/cmake-common-options/1.0.99/_/_/package/e078469f3a1b85763a93ce71286696e6dfbaaadb")
set(CONAN_INCLUDE_DIRS_CMAKE-COMMON-OPTIONS )
set(CONAN_LIB_DIRS_CMAKE-COMMON-OPTIONS )
set(CONAN_BIN_DIRS_CMAKE-COMMON-OPTIONS )
set(CONAN_RES_DIRS_CMAKE-COMMON-OPTIONS )
set(CONAN_SRC_DIRS_CMAKE-COMMON-OPTIONS )
set(CONAN_BUILD_DIRS_CMAKE-COMMON-OPTIONS "/home/villaroya/.conan/data/cmake-common-options/1.0.99/_/_/package/e078469f3a1b85763a93ce71286696e6dfbaaadb/")
set(CONAN_FRAMEWORK_DIRS_CMAKE-COMMON-OPTIONS )
set(CONAN_LIBS_CMAKE-COMMON-OPTIONS )
set(CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS )
set(CONAN_SYSTEM_LIBS_CMAKE-COMMON-OPTIONS )
set(CONAN_FRAMEWORKS_CMAKE-COMMON-OPTIONS )
set(CONAN_FRAMEWORKS_FOUND_CMAKE-COMMON-OPTIONS "")  # Will be filled later
set(CONAN_DEFINES_CMAKE-COMMON-OPTIONS )
set(CONAN_BUILD_MODULES_PATHS_CMAKE-COMMON-OPTIONS )
# COMPILE_DEFINITIONS are equal to CONAN_DEFINES without -D, for targets
set(CONAN_COMPILE_DEFINITIONS_CMAKE-COMMON-OPTIONS )

set(CONAN_C_FLAGS_CMAKE-COMMON-OPTIONS "")
set(CONAN_CXX_FLAGS_CMAKE-COMMON-OPTIONS "")
set(CONAN_SHARED_LINKER_FLAGS_CMAKE-COMMON-OPTIONS "")
set(CONAN_EXE_LINKER_FLAGS_CMAKE-COMMON-OPTIONS "")

# For modern cmake targets we use the list variables (separated with ;)
set(CONAN_C_FLAGS_CMAKE-COMMON-OPTIONS_LIST "")
set(CONAN_CXX_FLAGS_CMAKE-COMMON-OPTIONS_LIST "")
set(CONAN_SHARED_LINKER_FLAGS_CMAKE-COMMON-OPTIONS_LIST "")
set(CONAN_EXE_LINKER_FLAGS_CMAKE-COMMON-OPTIONS_LIST "")

# Apple Frameworks
conan_find_apple_frameworks(CONAN_FRAMEWORKS_FOUND_CMAKE-COMMON-OPTIONS "${CONAN_FRAMEWORKS_CMAKE-COMMON-OPTIONS}" "_CMAKE-COMMON-OPTIONS" "")
# Append to aggregated values variable
set(CONAN_LIBS_CMAKE-COMMON-OPTIONS ${CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS} ${CONAN_SYSTEM_LIBS_CMAKE-COMMON-OPTIONS} ${CONAN_FRAMEWORKS_FOUND_CMAKE-COMMON-OPTIONS})


#################
###  BOOST-EXT-UT
#################
set(CONAN_BOOST-EXT-UT_ROOT "/home/villaroya/.conan/data/boost-ext-ut/1.1.9/obspher/third/package/5ab84d6acfe1f23c4fae0ab88f26e3a396351ac9")
set(CONAN_INCLUDE_DIRS_BOOST-EXT-UT "/home/villaroya/.conan/data/boost-ext-ut/1.1.9/obspher/third/package/5ab84d6acfe1f23c4fae0ab88f26e3a396351ac9/include/ut-1.1.9/include")
set(CONAN_LIB_DIRS_BOOST-EXT-UT )
set(CONAN_BIN_DIRS_BOOST-EXT-UT )
set(CONAN_RES_DIRS_BOOST-EXT-UT )
set(CONAN_SRC_DIRS_BOOST-EXT-UT )
set(CONAN_BUILD_DIRS_BOOST-EXT-UT )
set(CONAN_FRAMEWORK_DIRS_BOOST-EXT-UT )
set(CONAN_LIBS_BOOST-EXT-UT )
set(CONAN_PKG_LIBS_BOOST-EXT-UT )
set(CONAN_SYSTEM_LIBS_BOOST-EXT-UT )
set(CONAN_FRAMEWORKS_BOOST-EXT-UT )
set(CONAN_FRAMEWORKS_FOUND_BOOST-EXT-UT "")  # Will be filled later
set(CONAN_DEFINES_BOOST-EXT-UT )
set(CONAN_BUILD_MODULES_PATHS_BOOST-EXT-UT )
# COMPILE_DEFINITIONS are equal to CONAN_DEFINES without -D, for targets
set(CONAN_COMPILE_DEFINITIONS_BOOST-EXT-UT )

set(CONAN_C_FLAGS_BOOST-EXT-UT "")
set(CONAN_CXX_FLAGS_BOOST-EXT-UT "")
set(CONAN_SHARED_LINKER_FLAGS_BOOST-EXT-UT "")
set(CONAN_EXE_LINKER_FLAGS_BOOST-EXT-UT "")

# For modern cmake targets we use the list variables (separated with ;)
set(CONAN_C_FLAGS_BOOST-EXT-UT_LIST "")
set(CONAN_CXX_FLAGS_BOOST-EXT-UT_LIST "")
set(CONAN_SHARED_LINKER_FLAGS_BOOST-EXT-UT_LIST "")
set(CONAN_EXE_LINKER_FLAGS_BOOST-EXT-UT_LIST "")

# Apple Frameworks
conan_find_apple_frameworks(CONAN_FRAMEWORKS_FOUND_BOOST-EXT-UT "${CONAN_FRAMEWORKS_BOOST-EXT-UT}" "_BOOST-EXT-UT" "")
# Append to aggregated values variable
set(CONAN_LIBS_BOOST-EXT-UT ${CONAN_PKG_LIBS_BOOST-EXT-UT} ${CONAN_SYSTEM_LIBS_BOOST-EXT-UT} ${CONAN_FRAMEWORKS_FOUND_BOOST-EXT-UT})


#################
###  EVENT-MANAGER-MODELS
#################
set(CONAN_EVENT-MANAGER-MODELS_ROOT "/home/villaroya/.conan/data/event-manager-models/1.0.6/_/_/package/75da9636a24f4e50861115a135a41cd638b2736a")
set(CONAN_INCLUDE_DIRS_EVENT-MANAGER-MODELS "/home/villaroya/.conan/data/event-manager-models/1.0.6/_/_/package/75da9636a24f4e50861115a135a41cd638b2736a/include")
set(CONAN_LIB_DIRS_EVENT-MANAGER-MODELS )
set(CONAN_BIN_DIRS_EVENT-MANAGER-MODELS )
set(CONAN_RES_DIRS_EVENT-MANAGER-MODELS )
set(CONAN_SRC_DIRS_EVENT-MANAGER-MODELS )
set(CONAN_BUILD_DIRS_EVENT-MANAGER-MODELS "/home/villaroya/.conan/data/event-manager-models/1.0.6/_/_/package/75da9636a24f4e50861115a135a41cd638b2736a/")
set(CONAN_FRAMEWORK_DIRS_EVENT-MANAGER-MODELS )
set(CONAN_LIBS_EVENT-MANAGER-MODELS event-manager-models)
set(CONAN_PKG_LIBS_EVENT-MANAGER-MODELS event-manager-models)
set(CONAN_SYSTEM_LIBS_EVENT-MANAGER-MODELS )
set(CONAN_FRAMEWORKS_EVENT-MANAGER-MODELS )
set(CONAN_FRAMEWORKS_FOUND_EVENT-MANAGER-MODELS "")  # Will be filled later
set(CONAN_DEFINES_EVENT-MANAGER-MODELS )
set(CONAN_BUILD_MODULES_PATHS_EVENT-MANAGER-MODELS )
# COMPILE_DEFINITIONS are equal to CONAN_DEFINES without -D, for targets
set(CONAN_COMPILE_DEFINITIONS_EVENT-MANAGER-MODELS )

set(CONAN_C_FLAGS_EVENT-MANAGER-MODELS "")
set(CONAN_CXX_FLAGS_EVENT-MANAGER-MODELS "")
set(CONAN_SHARED_LINKER_FLAGS_EVENT-MANAGER-MODELS "")
set(CONAN_EXE_LINKER_FLAGS_EVENT-MANAGER-MODELS "-lresolv")

# For modern cmake targets we use the list variables (separated with ;)
set(CONAN_C_FLAGS_EVENT-MANAGER-MODELS_LIST "")
set(CONAN_CXX_FLAGS_EVENT-MANAGER-MODELS_LIST "")
set(CONAN_SHARED_LINKER_FLAGS_EVENT-MANAGER-MODELS_LIST "")
set(CONAN_EXE_LINKER_FLAGS_EVENT-MANAGER-MODELS_LIST "-lresolv")

# Apple Frameworks
conan_find_apple_frameworks(CONAN_FRAMEWORKS_FOUND_EVENT-MANAGER-MODELS "${CONAN_FRAMEWORKS_EVENT-MANAGER-MODELS}" "_EVENT-MANAGER-MODELS" "")
# Append to aggregated values variable
set(CONAN_LIBS_EVENT-MANAGER-MODELS ${CONAN_PKG_LIBS_EVENT-MANAGER-MODELS} ${CONAN_SYSTEM_LIBS_EVENT-MANAGER-MODELS} ${CONAN_FRAMEWORKS_FOUND_EVENT-MANAGER-MODELS})


#################
###  MONGODB-OBSPHER
#################
set(CONAN_MONGODB-OBSPHER_ROOT "/home/villaroya/.conan/data/mongodb-obspher/0.0.1/_/_/package/5ab84d6acfe1f23c4fae0ab88f26e3a396351ac9")
set(CONAN_INCLUDE_DIRS_MONGODB-OBSPHER "/home/villaroya/.conan/data/mongodb-obspher/0.0.1/_/_/package/5ab84d6acfe1f23c4fae0ab88f26e3a396351ac9/include")
set(CONAN_LIB_DIRS_MONGODB-OBSPHER )
set(CONAN_BIN_DIRS_MONGODB-OBSPHER )
set(CONAN_RES_DIRS_MONGODB-OBSPHER )
set(CONAN_SRC_DIRS_MONGODB-OBSPHER )
set(CONAN_BUILD_DIRS_MONGODB-OBSPHER "/home/villaroya/.conan/data/mongodb-obspher/0.0.1/_/_/package/5ab84d6acfe1f23c4fae0ab88f26e3a396351ac9/")
set(CONAN_FRAMEWORK_DIRS_MONGODB-OBSPHER )
set(CONAN_LIBS_MONGODB-OBSPHER )
set(CONAN_PKG_LIBS_MONGODB-OBSPHER )
set(CONAN_SYSTEM_LIBS_MONGODB-OBSPHER )
set(CONAN_FRAMEWORKS_MONGODB-OBSPHER )
set(CONAN_FRAMEWORKS_FOUND_MONGODB-OBSPHER "")  # Will be filled later
set(CONAN_DEFINES_MONGODB-OBSPHER )
set(CONAN_BUILD_MODULES_PATHS_MONGODB-OBSPHER )
# COMPILE_DEFINITIONS are equal to CONAN_DEFINES without -D, for targets
set(CONAN_COMPILE_DEFINITIONS_MONGODB-OBSPHER )

set(CONAN_C_FLAGS_MONGODB-OBSPHER "")
set(CONAN_CXX_FLAGS_MONGODB-OBSPHER "")
set(CONAN_SHARED_LINKER_FLAGS_MONGODB-OBSPHER "")
set(CONAN_EXE_LINKER_FLAGS_MONGODB-OBSPHER "")

# For modern cmake targets we use the list variables (separated with ;)
set(CONAN_C_FLAGS_MONGODB-OBSPHER_LIST "")
set(CONAN_CXX_FLAGS_MONGODB-OBSPHER_LIST "")
set(CONAN_SHARED_LINKER_FLAGS_MONGODB-OBSPHER_LIST "")
set(CONAN_EXE_LINKER_FLAGS_MONGODB-OBSPHER_LIST "")

# Apple Frameworks
conan_find_apple_frameworks(CONAN_FRAMEWORKS_FOUND_MONGODB-OBSPHER "${CONAN_FRAMEWORKS_MONGODB-OBSPHER}" "_MONGODB-OBSPHER" "")
# Append to aggregated values variable
set(CONAN_LIBS_MONGODB-OBSPHER ${CONAN_PKG_LIBS_MONGODB-OBSPHER} ${CONAN_SYSTEM_LIBS_MONGODB-OBSPHER} ${CONAN_FRAMEWORKS_FOUND_MONGODB-OBSPHER})


#################
###  MUTEX-MANAGER-MODULE
#################
set(CONAN_MUTEX-MANAGER-MODULE_ROOT "/home/villaroya/.conan/data/mutex-manager-module/1.1.5/_/_/package/c16638101c660be787c594fe75340985cd488c2a")
set(CONAN_INCLUDE_DIRS_MUTEX-MANAGER-MODULE "/home/villaroya/.conan/data/mutex-manager-module/1.1.5/_/_/package/c16638101c660be787c594fe75340985cd488c2a/include")
set(CONAN_LIB_DIRS_MUTEX-MANAGER-MODULE "/home/villaroya/.conan/data/mutex-manager-module/1.1.5/_/_/package/c16638101c660be787c594fe75340985cd488c2a/lib")
set(CONAN_BIN_DIRS_MUTEX-MANAGER-MODULE )
set(CONAN_RES_DIRS_MUTEX-MANAGER-MODULE )
set(CONAN_SRC_DIRS_MUTEX-MANAGER-MODULE )
set(CONAN_BUILD_DIRS_MUTEX-MANAGER-MODULE "/home/villaroya/.conan/data/mutex-manager-module/1.1.5/_/_/package/c16638101c660be787c594fe75340985cd488c2a/")
set(CONAN_FRAMEWORK_DIRS_MUTEX-MANAGER-MODULE )
set(CONAN_LIBS_MUTEX-MANAGER-MODULE mutex-manager-module)
set(CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE mutex-manager-module)
set(CONAN_SYSTEM_LIBS_MUTEX-MANAGER-MODULE )
set(CONAN_FRAMEWORKS_MUTEX-MANAGER-MODULE )
set(CONAN_FRAMEWORKS_FOUND_MUTEX-MANAGER-MODULE "")  # Will be filled later
set(CONAN_DEFINES_MUTEX-MANAGER-MODULE )
set(CONAN_BUILD_MODULES_PATHS_MUTEX-MANAGER-MODULE )
# COMPILE_DEFINITIONS are equal to CONAN_DEFINES without -D, for targets
set(CONAN_COMPILE_DEFINITIONS_MUTEX-MANAGER-MODULE )

set(CONAN_C_FLAGS_MUTEX-MANAGER-MODULE "")
set(CONAN_CXX_FLAGS_MUTEX-MANAGER-MODULE "")
set(CONAN_SHARED_LINKER_FLAGS_MUTEX-MANAGER-MODULE "")
set(CONAN_EXE_LINKER_FLAGS_MUTEX-MANAGER-MODULE "")

# For modern cmake targets we use the list variables (separated with ;)
set(CONAN_C_FLAGS_MUTEX-MANAGER-MODULE_LIST "")
set(CONAN_CXX_FLAGS_MUTEX-MANAGER-MODULE_LIST "")
set(CONAN_SHARED_LINKER_FLAGS_MUTEX-MANAGER-MODULE_LIST "")
set(CONAN_EXE_LINKER_FLAGS_MUTEX-MANAGER-MODULE_LIST "")

# Apple Frameworks
conan_find_apple_frameworks(CONAN_FRAMEWORKS_FOUND_MUTEX-MANAGER-MODULE "${CONAN_FRAMEWORKS_MUTEX-MANAGER-MODULE}" "_MUTEX-MANAGER-MODULE" "")
# Append to aggregated values variable
set(CONAN_LIBS_MUTEX-MANAGER-MODULE ${CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE} ${CONAN_SYSTEM_LIBS_MUTEX-MANAGER-MODULE} ${CONAN_FRAMEWORKS_FOUND_MUTEX-MANAGER-MODULE})


#################
###  API-CORE
#################
set(CONAN_API-CORE_ROOT "/home/villaroya/.conan/data/api-core/1.2.0/_/_/package/66a8b9f26d5912290c0b134a1b9421c9e23300a6")
set(CONAN_INCLUDE_DIRS_API-CORE "/home/villaroya/.conan/data/api-core/1.2.0/_/_/package/66a8b9f26d5912290c0b134a1b9421c9e23300a6/include")
set(CONAN_LIB_DIRS_API-CORE )
set(CONAN_BIN_DIRS_API-CORE )
set(CONAN_RES_DIRS_API-CORE )
set(CONAN_SRC_DIRS_API-CORE )
set(CONAN_BUILD_DIRS_API-CORE "/home/villaroya/.conan/data/api-core/1.2.0/_/_/package/66a8b9f26d5912290c0b134a1b9421c9e23300a6/")
set(CONAN_FRAMEWORK_DIRS_API-CORE )
set(CONAN_LIBS_API-CORE )
set(CONAN_PKG_LIBS_API-CORE )
set(CONAN_SYSTEM_LIBS_API-CORE )
set(CONAN_FRAMEWORKS_API-CORE )
set(CONAN_FRAMEWORKS_FOUND_API-CORE "")  # Will be filled later
set(CONAN_DEFINES_API-CORE )
set(CONAN_BUILD_MODULES_PATHS_API-CORE )
# COMPILE_DEFINITIONS are equal to CONAN_DEFINES without -D, for targets
set(CONAN_COMPILE_DEFINITIONS_API-CORE )

set(CONAN_C_FLAGS_API-CORE "")
set(CONAN_CXX_FLAGS_API-CORE "")
set(CONAN_SHARED_LINKER_FLAGS_API-CORE "")
set(CONAN_EXE_LINKER_FLAGS_API-CORE "")

# For modern cmake targets we use the list variables (separated with ;)
set(CONAN_C_FLAGS_API-CORE_LIST "")
set(CONAN_CXX_FLAGS_API-CORE_LIST "")
set(CONAN_SHARED_LINKER_FLAGS_API-CORE_LIST "")
set(CONAN_EXE_LINKER_FLAGS_API-CORE_LIST "")

# Apple Frameworks
conan_find_apple_frameworks(CONAN_FRAMEWORKS_FOUND_API-CORE "${CONAN_FRAMEWORKS_API-CORE}" "_API-CORE" "")
# Append to aggregated values variable
set(CONAN_LIBS_API-CORE ${CONAN_PKG_LIBS_API-CORE} ${CONAN_SYSTEM_LIBS_API-CORE} ${CONAN_FRAMEWORKS_FOUND_API-CORE})


#################
###  DATABASE-MONGODB
#################
set(CONAN_DATABASE-MONGODB_ROOT "/home/villaroya/.conan/data/database-mongodb/1.0.8/_/_/package/bbab96bff7d302b79278a6fd1cd830c0320e00a0")
set(CONAN_INCLUDE_DIRS_DATABASE-MONGODB "/home/villaroya/.conan/data/database-mongodb/1.0.8/_/_/package/bbab96bff7d302b79278a6fd1cd830c0320e00a0/include")
set(CONAN_LIB_DIRS_DATABASE-MONGODB "/home/villaroya/.conan/data/database-mongodb/1.0.8/_/_/package/bbab96bff7d302b79278a6fd1cd830c0320e00a0/lib")
set(CONAN_BIN_DIRS_DATABASE-MONGODB )
set(CONAN_RES_DIRS_DATABASE-MONGODB )
set(CONAN_SRC_DIRS_DATABASE-MONGODB )
set(CONAN_BUILD_DIRS_DATABASE-MONGODB "/home/villaroya/.conan/data/database-mongodb/1.0.8/_/_/package/bbab96bff7d302b79278a6fd1cd830c0320e00a0/")
set(CONAN_FRAMEWORK_DIRS_DATABASE-MONGODB )
set(CONAN_LIBS_DATABASE-MONGODB database-mongodb)
set(CONAN_PKG_LIBS_DATABASE-MONGODB database-mongodb)
set(CONAN_SYSTEM_LIBS_DATABASE-MONGODB )
set(CONAN_FRAMEWORKS_DATABASE-MONGODB )
set(CONAN_FRAMEWORKS_FOUND_DATABASE-MONGODB "")  # Will be filled later
set(CONAN_DEFINES_DATABASE-MONGODB )
set(CONAN_BUILD_MODULES_PATHS_DATABASE-MONGODB )
# COMPILE_DEFINITIONS are equal to CONAN_DEFINES without -D, for targets
set(CONAN_COMPILE_DEFINITIONS_DATABASE-MONGODB )

set(CONAN_C_FLAGS_DATABASE-MONGODB "")
set(CONAN_CXX_FLAGS_DATABASE-MONGODB "")
set(CONAN_SHARED_LINKER_FLAGS_DATABASE-MONGODB "")
set(CONAN_EXE_LINKER_FLAGS_DATABASE-MONGODB "")

# For modern cmake targets we use the list variables (separated with ;)
set(CONAN_C_FLAGS_DATABASE-MONGODB_LIST "")
set(CONAN_CXX_FLAGS_DATABASE-MONGODB_LIST "")
set(CONAN_SHARED_LINKER_FLAGS_DATABASE-MONGODB_LIST "")
set(CONAN_EXE_LINKER_FLAGS_DATABASE-MONGODB_LIST "")

# Apple Frameworks
conan_find_apple_frameworks(CONAN_FRAMEWORKS_FOUND_DATABASE-MONGODB "${CONAN_FRAMEWORKS_DATABASE-MONGODB}" "_DATABASE-MONGODB" "")
# Append to aggregated values variable
set(CONAN_LIBS_DATABASE-MONGODB ${CONAN_PKG_LIBS_DATABASE-MONGODB} ${CONAN_SYSTEM_LIBS_DATABASE-MONGODB} ${CONAN_FRAMEWORKS_FOUND_DATABASE-MONGODB})


#################
###  HOURS-MANAGER-MODULE
#################
set(CONAN_HOURS-MANAGER-MODULE_ROOT "/home/villaroya/.conan/data/hours-manager-module/1.0.24/_/_/package/6b4479c675d9e36c8d1b9b135ff39f0943b10dc4")
set(CONAN_INCLUDE_DIRS_HOURS-MANAGER-MODULE "/home/villaroya/.conan/data/hours-manager-module/1.0.24/_/_/package/6b4479c675d9e36c8d1b9b135ff39f0943b10dc4/include")
set(CONAN_LIB_DIRS_HOURS-MANAGER-MODULE "/home/villaroya/.conan/data/hours-manager-module/1.0.24/_/_/package/6b4479c675d9e36c8d1b9b135ff39f0943b10dc4/lib")
set(CONAN_BIN_DIRS_HOURS-MANAGER-MODULE )
set(CONAN_RES_DIRS_HOURS-MANAGER-MODULE )
set(CONAN_SRC_DIRS_HOURS-MANAGER-MODULE )
set(CONAN_BUILD_DIRS_HOURS-MANAGER-MODULE "/home/villaroya/.conan/data/hours-manager-module/1.0.24/_/_/package/6b4479c675d9e36c8d1b9b135ff39f0943b10dc4/")
set(CONAN_FRAMEWORK_DIRS_HOURS-MANAGER-MODULE )
set(CONAN_LIBS_HOURS-MANAGER-MODULE hours-manager-module)
set(CONAN_PKG_LIBS_HOURS-MANAGER-MODULE hours-manager-module)
set(CONAN_SYSTEM_LIBS_HOURS-MANAGER-MODULE )
set(CONAN_FRAMEWORKS_HOURS-MANAGER-MODULE )
set(CONAN_FRAMEWORKS_FOUND_HOURS-MANAGER-MODULE "")  # Will be filled later
set(CONAN_DEFINES_HOURS-MANAGER-MODULE )
set(CONAN_BUILD_MODULES_PATHS_HOURS-MANAGER-MODULE )
# COMPILE_DEFINITIONS are equal to CONAN_DEFINES without -D, for targets
set(CONAN_COMPILE_DEFINITIONS_HOURS-MANAGER-MODULE )

set(CONAN_C_FLAGS_HOURS-MANAGER-MODULE "")
set(CONAN_CXX_FLAGS_HOURS-MANAGER-MODULE "")
set(CONAN_SHARED_LINKER_FLAGS_HOURS-MANAGER-MODULE "")
set(CONAN_EXE_LINKER_FLAGS_HOURS-MANAGER-MODULE "-lresolv")

# For modern cmake targets we use the list variables (separated with ;)
set(CONAN_C_FLAGS_HOURS-MANAGER-MODULE_LIST "")
set(CONAN_CXX_FLAGS_HOURS-MANAGER-MODULE_LIST "")
set(CONAN_SHARED_LINKER_FLAGS_HOURS-MANAGER-MODULE_LIST "")
set(CONAN_EXE_LINKER_FLAGS_HOURS-MANAGER-MODULE_LIST "-lresolv")

# Apple Frameworks
conan_find_apple_frameworks(CONAN_FRAMEWORKS_FOUND_HOURS-MANAGER-MODULE "${CONAN_FRAMEWORKS_HOURS-MANAGER-MODULE}" "_HOURS-MANAGER-MODULE" "")
# Append to aggregated values variable
set(CONAN_LIBS_HOURS-MANAGER-MODULE ${CONAN_PKG_LIBS_HOURS-MANAGER-MODULE} ${CONAN_SYSTEM_LIBS_HOURS-MANAGER-MODULE} ${CONAN_FRAMEWORKS_FOUND_HOURS-MANAGER-MODULE})


#################
###  RAPIDJSON
#################
set(CONAN_RAPIDJSON_ROOT "/home/villaroya/.conan/data/rapidjson/cci.20220822/obspher/third/package/5ab84d6acfe1f23c4fae0ab88f26e3a396351ac9")
set(CONAN_INCLUDE_DIRS_RAPIDJSON "/home/villaroya/.conan/data/rapidjson/cci.20220822/obspher/third/package/5ab84d6acfe1f23c4fae0ab88f26e3a396351ac9/include")
set(CONAN_LIB_DIRS_RAPIDJSON )
set(CONAN_BIN_DIRS_RAPIDJSON )
set(CONAN_RES_DIRS_RAPIDJSON )
set(CONAN_SRC_DIRS_RAPIDJSON )
set(CONAN_BUILD_DIRS_RAPIDJSON "/home/villaroya/.conan/data/rapidjson/cci.20220822/obspher/third/package/5ab84d6acfe1f23c4fae0ab88f26e3a396351ac9/")
set(CONAN_FRAMEWORK_DIRS_RAPIDJSON )
set(CONAN_LIBS_RAPIDJSON )
set(CONAN_PKG_LIBS_RAPIDJSON )
set(CONAN_SYSTEM_LIBS_RAPIDJSON )
set(CONAN_FRAMEWORKS_RAPIDJSON )
set(CONAN_FRAMEWORKS_FOUND_RAPIDJSON "")  # Will be filled later
set(CONAN_DEFINES_RAPIDJSON )
set(CONAN_BUILD_MODULES_PATHS_RAPIDJSON )
# COMPILE_DEFINITIONS are equal to CONAN_DEFINES without -D, for targets
set(CONAN_COMPILE_DEFINITIONS_RAPIDJSON )

set(CONAN_C_FLAGS_RAPIDJSON "")
set(CONAN_CXX_FLAGS_RAPIDJSON "")
set(CONAN_SHARED_LINKER_FLAGS_RAPIDJSON "")
set(CONAN_EXE_LINKER_FLAGS_RAPIDJSON "")

# For modern cmake targets we use the list variables (separated with ;)
set(CONAN_C_FLAGS_RAPIDJSON_LIST "")
set(CONAN_CXX_FLAGS_RAPIDJSON_LIST "")
set(CONAN_SHARED_LINKER_FLAGS_RAPIDJSON_LIST "")
set(CONAN_EXE_LINKER_FLAGS_RAPIDJSON_LIST "")

# Apple Frameworks
conan_find_apple_frameworks(CONAN_FRAMEWORKS_FOUND_RAPIDJSON "${CONAN_FRAMEWORKS_RAPIDJSON}" "_RAPIDJSON" "")
# Append to aggregated values variable
set(CONAN_LIBS_RAPIDJSON ${CONAN_PKG_LIBS_RAPIDJSON} ${CONAN_SYSTEM_LIBS_RAPIDJSON} ${CONAN_FRAMEWORKS_FOUND_RAPIDJSON})


#################
###  MYSQL-OBSPHER
#################
set(CONAN_MYSQL-OBSPHER_ROOT "/home/villaroya/.conan/data/mysql-obspher/0.0.1/_/_/package/5ab84d6acfe1f23c4fae0ab88f26e3a396351ac9")
set(CONAN_INCLUDE_DIRS_MYSQL-OBSPHER "/home/villaroya/.conan/data/mysql-obspher/0.0.1/_/_/package/5ab84d6acfe1f23c4fae0ab88f26e3a396351ac9/include")
set(CONAN_LIB_DIRS_MYSQL-OBSPHER )
set(CONAN_BIN_DIRS_MYSQL-OBSPHER )
set(CONAN_RES_DIRS_MYSQL-OBSPHER )
set(CONAN_SRC_DIRS_MYSQL-OBSPHER )
set(CONAN_BUILD_DIRS_MYSQL-OBSPHER "/home/villaroya/.conan/data/mysql-obspher/0.0.1/_/_/package/5ab84d6acfe1f23c4fae0ab88f26e3a396351ac9/")
set(CONAN_FRAMEWORK_DIRS_MYSQL-OBSPHER )
set(CONAN_LIBS_MYSQL-OBSPHER )
set(CONAN_PKG_LIBS_MYSQL-OBSPHER )
set(CONAN_SYSTEM_LIBS_MYSQL-OBSPHER )
set(CONAN_FRAMEWORKS_MYSQL-OBSPHER )
set(CONAN_FRAMEWORKS_FOUND_MYSQL-OBSPHER "")  # Will be filled later
set(CONAN_DEFINES_MYSQL-OBSPHER )
set(CONAN_BUILD_MODULES_PATHS_MYSQL-OBSPHER )
# COMPILE_DEFINITIONS are equal to CONAN_DEFINES without -D, for targets
set(CONAN_COMPILE_DEFINITIONS_MYSQL-OBSPHER )

set(CONAN_C_FLAGS_MYSQL-OBSPHER "")
set(CONAN_CXX_FLAGS_MYSQL-OBSPHER "")
set(CONAN_SHARED_LINKER_FLAGS_MYSQL-OBSPHER "")
set(CONAN_EXE_LINKER_FLAGS_MYSQL-OBSPHER "")

# For modern cmake targets we use the list variables (separated with ;)
set(CONAN_C_FLAGS_MYSQL-OBSPHER_LIST "")
set(CONAN_CXX_FLAGS_MYSQL-OBSPHER_LIST "")
set(CONAN_SHARED_LINKER_FLAGS_MYSQL-OBSPHER_LIST "")
set(CONAN_EXE_LINKER_FLAGS_MYSQL-OBSPHER_LIST "")

# Apple Frameworks
conan_find_apple_frameworks(CONAN_FRAMEWORKS_FOUND_MYSQL-OBSPHER "${CONAN_FRAMEWORKS_MYSQL-OBSPHER}" "_MYSQL-OBSPHER" "")
# Append to aggregated values variable
set(CONAN_LIBS_MYSQL-OBSPHER ${CONAN_PKG_LIBS_MYSQL-OBSPHER} ${CONAN_SYSTEM_LIBS_MYSQL-OBSPHER} ${CONAN_FRAMEWORKS_FOUND_MYSQL-OBSPHER})


#################
###  MONGO-C-DRIVER
#################
set(CONAN_MONGO-C-DRIVER_ROOT "/home/villaroya/.conan/data/mongo-c-driver/1.22.0/obspher/third/package/41c46624c1c0f75dd9b19a3cc1dd54313cea2d84")
set(CONAN_INCLUDE_DIRS_MONGO-C-DRIVER "/home/villaroya/.conan/data/mongo-c-driver/1.22.0/obspher/third/package/41c46624c1c0f75dd9b19a3cc1dd54313cea2d84/include/libmongoc-1.0"
			"/home/villaroya/.conan/data/mongo-c-driver/1.22.0/obspher/third/package/41c46624c1c0f75dd9b19a3cc1dd54313cea2d84/include/libbson-1.0")
set(CONAN_LIB_DIRS_MONGO-C-DRIVER "/home/villaroya/.conan/data/mongo-c-driver/1.22.0/obspher/third/package/41c46624c1c0f75dd9b19a3cc1dd54313cea2d84/lib")
set(CONAN_BIN_DIRS_MONGO-C-DRIVER )
set(CONAN_RES_DIRS_MONGO-C-DRIVER )
set(CONAN_SRC_DIRS_MONGO-C-DRIVER )
set(CONAN_BUILD_DIRS_MONGO-C-DRIVER )
set(CONAN_FRAMEWORK_DIRS_MONGO-C-DRIVER )
set(CONAN_LIBS_MONGO-C-DRIVER mongoc-static-1.0 bson-static-1.0)
set(CONAN_PKG_LIBS_MONGO-C-DRIVER mongoc-static-1.0 bson-static-1.0)
set(CONAN_SYSTEM_LIBS_MONGO-C-DRIVER resolv m pthread rt)
set(CONAN_FRAMEWORKS_MONGO-C-DRIVER )
set(CONAN_FRAMEWORKS_FOUND_MONGO-C-DRIVER "")  # Will be filled later
set(CONAN_DEFINES_MONGO-C-DRIVER "-DMONGOC_STATIC"
			"-DBSON_STATIC")
set(CONAN_BUILD_MODULES_PATHS_MONGO-C-DRIVER )
# COMPILE_DEFINITIONS are equal to CONAN_DEFINES without -D, for targets
set(CONAN_COMPILE_DEFINITIONS_MONGO-C-DRIVER "MONGOC_STATIC"
			"BSON_STATIC")

set(CONAN_C_FLAGS_MONGO-C-DRIVER "")
set(CONAN_CXX_FLAGS_MONGO-C-DRIVER "")
set(CONAN_SHARED_LINKER_FLAGS_MONGO-C-DRIVER "")
set(CONAN_EXE_LINKER_FLAGS_MONGO-C-DRIVER "")

# For modern cmake targets we use the list variables (separated with ;)
set(CONAN_C_FLAGS_MONGO-C-DRIVER_LIST "")
set(CONAN_CXX_FLAGS_MONGO-C-DRIVER_LIST "")
set(CONAN_SHARED_LINKER_FLAGS_MONGO-C-DRIVER_LIST "")
set(CONAN_EXE_LINKER_FLAGS_MONGO-C-DRIVER_LIST "")

# Apple Frameworks
conan_find_apple_frameworks(CONAN_FRAMEWORKS_FOUND_MONGO-C-DRIVER "${CONAN_FRAMEWORKS_MONGO-C-DRIVER}" "_MONGO-C-DRIVER" "")
# Append to aggregated values variable
set(CONAN_LIBS_MONGO-C-DRIVER ${CONAN_PKG_LIBS_MONGO-C-DRIVER} ${CONAN_SYSTEM_LIBS_MONGO-C-DRIVER} ${CONAN_FRAMEWORKS_FOUND_MONGO-C-DRIVER})


#################
###  DATE
#################
set(CONAN_DATE_ROOT "/home/villaroya/.conan/data/date/3.0.0/obspher/third/package/6e44409975c76deb225c5124403309311d10ffd4")
set(CONAN_INCLUDE_DIRS_DATE "/home/villaroya/.conan/data/date/3.0.0/obspher/third/package/6e44409975c76deb225c5124403309311d10ffd4/include")
set(CONAN_LIB_DIRS_DATE "/home/villaroya/.conan/data/date/3.0.0/obspher/third/package/6e44409975c76deb225c5124403309311d10ffd4/lib")
set(CONAN_BIN_DIRS_DATE )
set(CONAN_RES_DIRS_DATE )
set(CONAN_SRC_DIRS_DATE )
set(CONAN_BUILD_DIRS_DATE )
set(CONAN_FRAMEWORK_DIRS_DATE )
set(CONAN_LIBS_DATE date-tz)
set(CONAN_PKG_LIBS_DATE date-tz)
set(CONAN_SYSTEM_LIBS_DATE pthread m)
set(CONAN_FRAMEWORKS_DATE )
set(CONAN_FRAMEWORKS_FOUND_DATE "")  # Will be filled later
set(CONAN_DEFINES_DATE "-DUSE_OS_TZDB=0")
set(CONAN_BUILD_MODULES_PATHS_DATE )
# COMPILE_DEFINITIONS are equal to CONAN_DEFINES without -D, for targets
set(CONAN_COMPILE_DEFINITIONS_DATE "USE_OS_TZDB=0")

set(CONAN_C_FLAGS_DATE "")
set(CONAN_CXX_FLAGS_DATE "")
set(CONAN_SHARED_LINKER_FLAGS_DATE "")
set(CONAN_EXE_LINKER_FLAGS_DATE "")

# For modern cmake targets we use the list variables (separated with ;)
set(CONAN_C_FLAGS_DATE_LIST "")
set(CONAN_CXX_FLAGS_DATE_LIST "")
set(CONAN_SHARED_LINKER_FLAGS_DATE_LIST "")
set(CONAN_EXE_LINKER_FLAGS_DATE_LIST "")

# Apple Frameworks
conan_find_apple_frameworks(CONAN_FRAMEWORKS_FOUND_DATE "${CONAN_FRAMEWORKS_DATE}" "_DATE" "")
# Append to aggregated values variable
set(CONAN_LIBS_DATE ${CONAN_PKG_LIBS_DATE} ${CONAN_SYSTEM_LIBS_DATE} ${CONAN_FRAMEWORKS_FOUND_DATE})


#################
###  DATABASE-SQL
#################
set(CONAN_DATABASE-SQL_ROOT "/home/villaroya/.conan/data/database-sql/1.0.66/_/_/package/8c14466a1f7330308e1100c8d5135db19a574c03")
set(CONAN_INCLUDE_DIRS_DATABASE-SQL "/home/villaroya/.conan/data/database-sql/1.0.66/_/_/package/8c14466a1f7330308e1100c8d5135db19a574c03/include")
set(CONAN_LIB_DIRS_DATABASE-SQL "/home/villaroya/.conan/data/database-sql/1.0.66/_/_/package/8c14466a1f7330308e1100c8d5135db19a574c03/lib")
set(CONAN_BIN_DIRS_DATABASE-SQL )
set(CONAN_RES_DIRS_DATABASE-SQL )
set(CONAN_SRC_DIRS_DATABASE-SQL )
set(CONAN_BUILD_DIRS_DATABASE-SQL "/home/villaroya/.conan/data/database-sql/1.0.66/_/_/package/8c14466a1f7330308e1100c8d5135db19a574c03/")
set(CONAN_FRAMEWORK_DIRS_DATABASE-SQL )
set(CONAN_LIBS_DATABASE-SQL database-sql)
set(CONAN_PKG_LIBS_DATABASE-SQL database-sql)
set(CONAN_SYSTEM_LIBS_DATABASE-SQL )
set(CONAN_FRAMEWORKS_DATABASE-SQL )
set(CONAN_FRAMEWORKS_FOUND_DATABASE-SQL "")  # Will be filled later
set(CONAN_DEFINES_DATABASE-SQL )
set(CONAN_BUILD_MODULES_PATHS_DATABASE-SQL )
# COMPILE_DEFINITIONS are equal to CONAN_DEFINES without -D, for targets
set(CONAN_COMPILE_DEFINITIONS_DATABASE-SQL )

set(CONAN_C_FLAGS_DATABASE-SQL "")
set(CONAN_CXX_FLAGS_DATABASE-SQL "")
set(CONAN_SHARED_LINKER_FLAGS_DATABASE-SQL "")
set(CONAN_EXE_LINKER_FLAGS_DATABASE-SQL "")

# For modern cmake targets we use the list variables (separated with ;)
set(CONAN_C_FLAGS_DATABASE-SQL_LIST "")
set(CONAN_CXX_FLAGS_DATABASE-SQL_LIST "")
set(CONAN_SHARED_LINKER_FLAGS_DATABASE-SQL_LIST "")
set(CONAN_EXE_LINKER_FLAGS_DATABASE-SQL_LIST "")

# Apple Frameworks
conan_find_apple_frameworks(CONAN_FRAMEWORKS_FOUND_DATABASE-SQL "${CONAN_FRAMEWORKS_DATABASE-SQL}" "_DATABASE-SQL" "")
# Append to aggregated values variable
set(CONAN_LIBS_DATABASE-SQL ${CONAN_PKG_LIBS_DATABASE-SQL} ${CONAN_SYSTEM_LIBS_DATABASE-SQL} ${CONAN_FRAMEWORKS_FOUND_DATABASE-SQL})


#################
###  SNAPPY
#################
set(CONAN_SNAPPY_ROOT "/home/villaroya/.conan/data/snappy/1.1.10/obspher/third/package/83a2fe06b469642054c3e7c50ceb5d568e7cf078")
set(CONAN_INCLUDE_DIRS_SNAPPY "/home/villaroya/.conan/data/snappy/1.1.10/obspher/third/package/83a2fe06b469642054c3e7c50ceb5d568e7cf078/include")
set(CONAN_LIB_DIRS_SNAPPY "/home/villaroya/.conan/data/snappy/1.1.10/obspher/third/package/83a2fe06b469642054c3e7c50ceb5d568e7cf078/lib")
set(CONAN_BIN_DIRS_SNAPPY )
set(CONAN_RES_DIRS_SNAPPY )
set(CONAN_SRC_DIRS_SNAPPY )
set(CONAN_BUILD_DIRS_SNAPPY )
set(CONAN_FRAMEWORK_DIRS_SNAPPY )
set(CONAN_LIBS_SNAPPY snappy)
set(CONAN_PKG_LIBS_SNAPPY snappy)
set(CONAN_SYSTEM_LIBS_SNAPPY m stdc++)
set(CONAN_FRAMEWORKS_SNAPPY )
set(CONAN_FRAMEWORKS_FOUND_SNAPPY "")  # Will be filled later
set(CONAN_DEFINES_SNAPPY )
set(CONAN_BUILD_MODULES_PATHS_SNAPPY )
# COMPILE_DEFINITIONS are equal to CONAN_DEFINES without -D, for targets
set(CONAN_COMPILE_DEFINITIONS_SNAPPY )

set(CONAN_C_FLAGS_SNAPPY "")
set(CONAN_CXX_FLAGS_SNAPPY "")
set(CONAN_SHARED_LINKER_FLAGS_SNAPPY "")
set(CONAN_EXE_LINKER_FLAGS_SNAPPY "")

# For modern cmake targets we use the list variables (separated with ;)
set(CONAN_C_FLAGS_SNAPPY_LIST "")
set(CONAN_CXX_FLAGS_SNAPPY_LIST "")
set(CONAN_SHARED_LINKER_FLAGS_SNAPPY_LIST "")
set(CONAN_EXE_LINKER_FLAGS_SNAPPY_LIST "")

# Apple Frameworks
conan_find_apple_frameworks(CONAN_FRAMEWORKS_FOUND_SNAPPY "${CONAN_FRAMEWORKS_SNAPPY}" "_SNAPPY" "")
# Append to aggregated values variable
set(CONAN_LIBS_SNAPPY ${CONAN_PKG_LIBS_SNAPPY} ${CONAN_SYSTEM_LIBS_SNAPPY} ${CONAN_FRAMEWORKS_FOUND_SNAPPY})


#################
###  ICU
#################
set(CONAN_ICU_ROOT "/home/villaroya/.conan/data/icu/72.1/obspher/third/package/f7fed258cff386ab73479fb769b114be8b58208b")
set(CONAN_INCLUDE_DIRS_ICU "/home/villaroya/.conan/data/icu/72.1/obspher/third/package/f7fed258cff386ab73479fb769b114be8b58208b/include")
set(CONAN_LIB_DIRS_ICU "/home/villaroya/.conan/data/icu/72.1/obspher/third/package/f7fed258cff386ab73479fb769b114be8b58208b/lib")
set(CONAN_BIN_DIRS_ICU "/home/villaroya/.conan/data/icu/72.1/obspher/third/package/f7fed258cff386ab73479fb769b114be8b58208b/bin")
set(CONAN_RES_DIRS_ICU "/home/villaroya/.conan/data/icu/72.1/obspher/third/package/f7fed258cff386ab73479fb769b114be8b58208b/res")
set(CONAN_SRC_DIRS_ICU )
set(CONAN_BUILD_DIRS_ICU )
set(CONAN_FRAMEWORK_DIRS_ICU )
set(CONAN_LIBS_ICU icuio icutest icutu icui18n icuuc icudata)
set(CONAN_PKG_LIBS_ICU icuio icutest icutu icui18n icuuc icudata)
set(CONAN_SYSTEM_LIBS_ICU pthread m dl stdc++)
set(CONAN_FRAMEWORKS_ICU )
set(CONAN_FRAMEWORKS_FOUND_ICU "")  # Will be filled later
set(CONAN_DEFINES_ICU "-DU_STATIC_IMPLEMENTATION")
set(CONAN_BUILD_MODULES_PATHS_ICU )
# COMPILE_DEFINITIONS are equal to CONAN_DEFINES without -D, for targets
set(CONAN_COMPILE_DEFINITIONS_ICU "U_STATIC_IMPLEMENTATION")

set(CONAN_C_FLAGS_ICU "")
set(CONAN_CXX_FLAGS_ICU "")
set(CONAN_SHARED_LINKER_FLAGS_ICU "")
set(CONAN_EXE_LINKER_FLAGS_ICU "")

# For modern cmake targets we use the list variables (separated with ;)
set(CONAN_C_FLAGS_ICU_LIST "")
set(CONAN_CXX_FLAGS_ICU_LIST "")
set(CONAN_SHARED_LINKER_FLAGS_ICU_LIST "")
set(CONAN_EXE_LINKER_FLAGS_ICU_LIST "")

# Apple Frameworks
conan_find_apple_frameworks(CONAN_FRAMEWORKS_FOUND_ICU "${CONAN_FRAMEWORKS_ICU}" "_ICU" "")
# Append to aggregated values variable
set(CONAN_LIBS_ICU ${CONAN_PKG_LIBS_ICU} ${CONAN_SYSTEM_LIBS_ICU} ${CONAN_FRAMEWORKS_FOUND_ICU})


#################
###  LIBCURL
#################
set(CONAN_LIBCURL_ROOT "/home/villaroya/.conan/data/libcurl/7.88.1/obspher/third/package/d259cb6b9cb08841a56738e83304dc249f94ebb2")
set(CONAN_INCLUDE_DIRS_LIBCURL "/home/villaroya/.conan/data/libcurl/7.88.1/obspher/third/package/d259cb6b9cb08841a56738e83304dc249f94ebb2/include")
set(CONAN_LIB_DIRS_LIBCURL "/home/villaroya/.conan/data/libcurl/7.88.1/obspher/third/package/d259cb6b9cb08841a56738e83304dc249f94ebb2/lib")
set(CONAN_BIN_DIRS_LIBCURL "/home/villaroya/.conan/data/libcurl/7.88.1/obspher/third/package/d259cb6b9cb08841a56738e83304dc249f94ebb2/bin")
set(CONAN_RES_DIRS_LIBCURL "/home/villaroya/.conan/data/libcurl/7.88.1/obspher/third/package/d259cb6b9cb08841a56738e83304dc249f94ebb2/res")
set(CONAN_SRC_DIRS_LIBCURL )
set(CONAN_BUILD_DIRS_LIBCURL )
set(CONAN_FRAMEWORK_DIRS_LIBCURL )
set(CONAN_LIBS_LIBCURL curl)
set(CONAN_PKG_LIBS_LIBCURL curl)
set(CONAN_SYSTEM_LIBS_LIBCURL rt pthread)
set(CONAN_FRAMEWORKS_LIBCURL )
set(CONAN_FRAMEWORKS_FOUND_LIBCURL "")  # Will be filled later
set(CONAN_DEFINES_LIBCURL "-DCURL_STATICLIB=1")
set(CONAN_BUILD_MODULES_PATHS_LIBCURL )
# COMPILE_DEFINITIONS are equal to CONAN_DEFINES without -D, for targets
set(CONAN_COMPILE_DEFINITIONS_LIBCURL "CURL_STATICLIB=1")

set(CONAN_C_FLAGS_LIBCURL "")
set(CONAN_CXX_FLAGS_LIBCURL "")
set(CONAN_SHARED_LINKER_FLAGS_LIBCURL "")
set(CONAN_EXE_LINKER_FLAGS_LIBCURL "")

# For modern cmake targets we use the list variables (separated with ;)
set(CONAN_C_FLAGS_LIBCURL_LIST "")
set(CONAN_CXX_FLAGS_LIBCURL_LIST "")
set(CONAN_SHARED_LINKER_FLAGS_LIBCURL_LIST "")
set(CONAN_EXE_LINKER_FLAGS_LIBCURL_LIST "")

# Apple Frameworks
conan_find_apple_frameworks(CONAN_FRAMEWORKS_FOUND_LIBCURL "${CONAN_FRAMEWORKS_LIBCURL}" "_LIBCURL" "")
# Append to aggregated values variable
set(CONAN_LIBS_LIBCURL ${CONAN_PKG_LIBS_LIBCURL} ${CONAN_SYSTEM_LIBS_LIBCURL} ${CONAN_FRAMEWORKS_FOUND_LIBCURL})


#################
###  BOOST
#################
set(CONAN_BOOST_ROOT "/home/villaroya/.conan/data/boost/1.79.0/obspher/third/package/046b9b54105d2c5749606e2948966717e945c6f4")
set(CONAN_INCLUDE_DIRS_BOOST "/home/villaroya/.conan/data/boost/1.79.0/obspher/third/package/046b9b54105d2c5749606e2948966717e945c6f4/include")
set(CONAN_LIB_DIRS_BOOST "/home/villaroya/.conan/data/boost/1.79.0/obspher/third/package/046b9b54105d2c5749606e2948966717e945c6f4/lib")
set(CONAN_BIN_DIRS_BOOST )
set(CONAN_RES_DIRS_BOOST )
set(CONAN_SRC_DIRS_BOOST )
set(CONAN_BUILD_DIRS_BOOST )
set(CONAN_FRAMEWORK_DIRS_BOOST )
set(CONAN_LIBS_BOOST boost_contract boost_coroutine boost_fiber_numa boost_fiber boost_context boost_graph boost_iostreams boost_json boost_locale boost_log_setup boost_log boost_math_c99 boost_math_c99f boost_math_c99l boost_math_tr1 boost_math_tr1f boost_math_tr1l boost_nowide boost_program_options boost_random boost_regex boost_stacktrace_addr2line boost_stacktrace_backtrace boost_stacktrace_basic boost_stacktrace_noop boost_timer boost_type_erasure boost_thread boost_chrono boost_container boost_date_time boost_unit_test_framework boost_prg_exec_monitor boost_test_exec_monitor boost_exception boost_wave boost_filesystem boost_atomic boost_wserialization boost_serialization)
set(CONAN_PKG_LIBS_BOOST boost_contract boost_coroutine boost_fiber_numa boost_fiber boost_context boost_graph boost_iostreams boost_json boost_locale boost_log_setup boost_log boost_math_c99 boost_math_c99f boost_math_c99l boost_math_tr1 boost_math_tr1f boost_math_tr1l boost_nowide boost_program_options boost_random boost_regex boost_stacktrace_addr2line boost_stacktrace_backtrace boost_stacktrace_basic boost_stacktrace_noop boost_timer boost_type_erasure boost_thread boost_chrono boost_container boost_date_time boost_unit_test_framework boost_prg_exec_monitor boost_test_exec_monitor boost_exception boost_wave boost_filesystem boost_atomic boost_wserialization boost_serialization)
set(CONAN_SYSTEM_LIBS_BOOST dl rt pthread)
set(CONAN_FRAMEWORKS_BOOST )
set(CONAN_FRAMEWORKS_FOUND_BOOST "")  # Will be filled later
set(CONAN_DEFINES_BOOST "-DBOOST_STACKTRACE_ADDR2LINE_LOCATION=\"/usr/bin/addr2line\""
			"-DBOOST_STACKTRACE_USE_ADDR2LINE"
			"-DBOOST_STACKTRACE_USE_BACKTRACE"
			"-DBOOST_STACKTRACE_USE_NOOP")
set(CONAN_BUILD_MODULES_PATHS_BOOST )
# COMPILE_DEFINITIONS are equal to CONAN_DEFINES without -D, for targets
set(CONAN_COMPILE_DEFINITIONS_BOOST "BOOST_STACKTRACE_ADDR2LINE_LOCATION=\"/usr/bin/addr2line\""
			"BOOST_STACKTRACE_USE_ADDR2LINE"
			"BOOST_STACKTRACE_USE_BACKTRACE"
			"BOOST_STACKTRACE_USE_NOOP")

set(CONAN_C_FLAGS_BOOST "")
set(CONAN_CXX_FLAGS_BOOST "")
set(CONAN_SHARED_LINKER_FLAGS_BOOST "")
set(CONAN_EXE_LINKER_FLAGS_BOOST "")

# For modern cmake targets we use the list variables (separated with ;)
set(CONAN_C_FLAGS_BOOST_LIST "")
set(CONAN_CXX_FLAGS_BOOST_LIST "")
set(CONAN_SHARED_LINKER_FLAGS_BOOST_LIST "")
set(CONAN_EXE_LINKER_FLAGS_BOOST_LIST "")

# Apple Frameworks
conan_find_apple_frameworks(CONAN_FRAMEWORKS_FOUND_BOOST "${CONAN_FRAMEWORKS_BOOST}" "_BOOST" "")
# Append to aggregated values variable
set(CONAN_LIBS_BOOST ${CONAN_PKG_LIBS_BOOST} ${CONAN_SYSTEM_LIBS_BOOST} ${CONAN_FRAMEWORKS_FOUND_BOOST})


#################
###  LIBMYSQLCLIENT
#################
set(CONAN_LIBMYSQLCLIENT_ROOT "/home/villaroya/.conan/data/libmysqlclient/8.0.29/obspher/third/package/9fed00451d157c2593a63ffdbfcf5fb499f7b55b")
set(CONAN_INCLUDE_DIRS_LIBMYSQLCLIENT "/home/villaroya/.conan/data/libmysqlclient/8.0.29/obspher/third/package/9fed00451d157c2593a63ffdbfcf5fb499f7b55b/include")
set(CONAN_LIB_DIRS_LIBMYSQLCLIENT "/home/villaroya/.conan/data/libmysqlclient/8.0.29/obspher/third/package/9fed00451d157c2593a63ffdbfcf5fb499f7b55b/lib")
set(CONAN_BIN_DIRS_LIBMYSQLCLIENT "/home/villaroya/.conan/data/libmysqlclient/8.0.29/obspher/third/package/9fed00451d157c2593a63ffdbfcf5fb499f7b55b/bin")
set(CONAN_RES_DIRS_LIBMYSQLCLIENT )
set(CONAN_SRC_DIRS_LIBMYSQLCLIENT )
set(CONAN_BUILD_DIRS_LIBMYSQLCLIENT "/home/villaroya/.conan/data/libmysqlclient/8.0.29/obspher/third/package/9fed00451d157c2593a63ffdbfcf5fb499f7b55b/")
set(CONAN_FRAMEWORK_DIRS_LIBMYSQLCLIENT )
set(CONAN_LIBS_LIBMYSQLCLIENT mysqlclient)
set(CONAN_PKG_LIBS_LIBMYSQLCLIENT mysqlclient)
set(CONAN_SYSTEM_LIBS_LIBMYSQLCLIENT stdc++ m resolv)
set(CONAN_FRAMEWORKS_LIBMYSQLCLIENT )
set(CONAN_FRAMEWORKS_FOUND_LIBMYSQLCLIENT "")  # Will be filled later
set(CONAN_DEFINES_LIBMYSQLCLIENT )
set(CONAN_BUILD_MODULES_PATHS_LIBMYSQLCLIENT )
# COMPILE_DEFINITIONS are equal to CONAN_DEFINES without -D, for targets
set(CONAN_COMPILE_DEFINITIONS_LIBMYSQLCLIENT )

set(CONAN_C_FLAGS_LIBMYSQLCLIENT "")
set(CONAN_CXX_FLAGS_LIBMYSQLCLIENT "")
set(CONAN_SHARED_LINKER_FLAGS_LIBMYSQLCLIENT "")
set(CONAN_EXE_LINKER_FLAGS_LIBMYSQLCLIENT "")

# For modern cmake targets we use the list variables (separated with ;)
set(CONAN_C_FLAGS_LIBMYSQLCLIENT_LIST "")
set(CONAN_CXX_FLAGS_LIBMYSQLCLIENT_LIST "")
set(CONAN_SHARED_LINKER_FLAGS_LIBMYSQLCLIENT_LIST "")
set(CONAN_EXE_LINKER_FLAGS_LIBMYSQLCLIENT_LIST "")

# Apple Frameworks
conan_find_apple_frameworks(CONAN_FRAMEWORKS_FOUND_LIBMYSQLCLIENT "${CONAN_FRAMEWORKS_LIBMYSQLCLIENT}" "_LIBMYSQLCLIENT" "")
# Append to aggregated values variable
set(CONAN_LIBS_LIBMYSQLCLIENT ${CONAN_PKG_LIBS_LIBMYSQLCLIENT} ${CONAN_SYSTEM_LIBS_LIBMYSQLCLIENT} ${CONAN_FRAMEWORKS_FOUND_LIBMYSQLCLIENT})


#################
###  ZLIB
#################
set(CONAN_ZLIB_ROOT "/home/villaroya/.conan/data/zlib/1.2.13/obspher/third/package/be27726f9885116da1158027505be62e913cd585")
set(CONAN_INCLUDE_DIRS_ZLIB "/home/villaroya/.conan/data/zlib/1.2.13/obspher/third/package/be27726f9885116da1158027505be62e913cd585/include")
set(CONAN_LIB_DIRS_ZLIB "/home/villaroya/.conan/data/zlib/1.2.13/obspher/third/package/be27726f9885116da1158027505be62e913cd585/lib")
set(CONAN_BIN_DIRS_ZLIB )
set(CONAN_RES_DIRS_ZLIB )
set(CONAN_SRC_DIRS_ZLIB )
set(CONAN_BUILD_DIRS_ZLIB "/home/villaroya/.conan/data/zlib/1.2.13/obspher/third/package/be27726f9885116da1158027505be62e913cd585/")
set(CONAN_FRAMEWORK_DIRS_ZLIB )
set(CONAN_LIBS_ZLIB z)
set(CONAN_PKG_LIBS_ZLIB z)
set(CONAN_SYSTEM_LIBS_ZLIB )
set(CONAN_FRAMEWORKS_ZLIB )
set(CONAN_FRAMEWORKS_FOUND_ZLIB "")  # Will be filled later
set(CONAN_DEFINES_ZLIB )
set(CONAN_BUILD_MODULES_PATHS_ZLIB )
# COMPILE_DEFINITIONS are equal to CONAN_DEFINES without -D, for targets
set(CONAN_COMPILE_DEFINITIONS_ZLIB )

set(CONAN_C_FLAGS_ZLIB "")
set(CONAN_CXX_FLAGS_ZLIB "")
set(CONAN_SHARED_LINKER_FLAGS_ZLIB "")
set(CONAN_EXE_LINKER_FLAGS_ZLIB "")

# For modern cmake targets we use the list variables (separated with ;)
set(CONAN_C_FLAGS_ZLIB_LIST "")
set(CONAN_CXX_FLAGS_ZLIB_LIST "")
set(CONAN_SHARED_LINKER_FLAGS_ZLIB_LIST "")
set(CONAN_EXE_LINKER_FLAGS_ZLIB_LIST "")

# Apple Frameworks
conan_find_apple_frameworks(CONAN_FRAMEWORKS_FOUND_ZLIB "${CONAN_FRAMEWORKS_ZLIB}" "_ZLIB" "")
# Append to aggregated values variable
set(CONAN_LIBS_ZLIB ${CONAN_PKG_LIBS_ZLIB} ${CONAN_SYSTEM_LIBS_ZLIB} ${CONAN_FRAMEWORKS_FOUND_ZLIB})


#################
###  BZIP2
#################
set(CONAN_BZIP2_ROOT "/home/villaroya/.conan/data/bzip2/1.0.8/_/_/package/76bd63d0cd275bc555bda09b7f93740254ba3515")
set(CONAN_INCLUDE_DIRS_BZIP2 "/home/villaroya/.conan/data/bzip2/1.0.8/_/_/package/76bd63d0cd275bc555bda09b7f93740254ba3515/include")
set(CONAN_LIB_DIRS_BZIP2 "/home/villaroya/.conan/data/bzip2/1.0.8/_/_/package/76bd63d0cd275bc555bda09b7f93740254ba3515/lib")
set(CONAN_BIN_DIRS_BZIP2 "/home/villaroya/.conan/data/bzip2/1.0.8/_/_/package/76bd63d0cd275bc555bda09b7f93740254ba3515/bin")
set(CONAN_RES_DIRS_BZIP2 )
set(CONAN_SRC_DIRS_BZIP2 )
set(CONAN_BUILD_DIRS_BZIP2 "/home/villaroya/.conan/data/bzip2/1.0.8/_/_/package/76bd63d0cd275bc555bda09b7f93740254ba3515/")
set(CONAN_FRAMEWORK_DIRS_BZIP2 )
set(CONAN_LIBS_BZIP2 bz2)
set(CONAN_PKG_LIBS_BZIP2 bz2)
set(CONAN_SYSTEM_LIBS_BZIP2 )
set(CONAN_FRAMEWORKS_BZIP2 )
set(CONAN_FRAMEWORKS_FOUND_BZIP2 "")  # Will be filled later
set(CONAN_DEFINES_BZIP2 )
set(CONAN_BUILD_MODULES_PATHS_BZIP2 )
# COMPILE_DEFINITIONS are equal to CONAN_DEFINES without -D, for targets
set(CONAN_COMPILE_DEFINITIONS_BZIP2 )

set(CONAN_C_FLAGS_BZIP2 "")
set(CONAN_CXX_FLAGS_BZIP2 "")
set(CONAN_SHARED_LINKER_FLAGS_BZIP2 "")
set(CONAN_EXE_LINKER_FLAGS_BZIP2 "")

# For modern cmake targets we use the list variables (separated with ;)
set(CONAN_C_FLAGS_BZIP2_LIST "")
set(CONAN_CXX_FLAGS_BZIP2_LIST "")
set(CONAN_SHARED_LINKER_FLAGS_BZIP2_LIST "")
set(CONAN_EXE_LINKER_FLAGS_BZIP2_LIST "")

# Apple Frameworks
conan_find_apple_frameworks(CONAN_FRAMEWORKS_FOUND_BZIP2 "${CONAN_FRAMEWORKS_BZIP2}" "_BZIP2" "")
# Append to aggregated values variable
set(CONAN_LIBS_BZIP2 ${CONAN_PKG_LIBS_BZIP2} ${CONAN_SYSTEM_LIBS_BZIP2} ${CONAN_FRAMEWORKS_FOUND_BZIP2})


#################
###  LIBBACKTRACE
#################
set(CONAN_LIBBACKTRACE_ROOT "/home/villaroya/.conan/data/libbacktrace/cci.20210118/_/_/package/be27726f9885116da1158027505be62e913cd585")
set(CONAN_INCLUDE_DIRS_LIBBACKTRACE "/home/villaroya/.conan/data/libbacktrace/cci.20210118/_/_/package/be27726f9885116da1158027505be62e913cd585/include")
set(CONAN_LIB_DIRS_LIBBACKTRACE "/home/villaroya/.conan/data/libbacktrace/cci.20210118/_/_/package/be27726f9885116da1158027505be62e913cd585/lib")
set(CONAN_BIN_DIRS_LIBBACKTRACE )
set(CONAN_RES_DIRS_LIBBACKTRACE )
set(CONAN_SRC_DIRS_LIBBACKTRACE )
set(CONAN_BUILD_DIRS_LIBBACKTRACE "/home/villaroya/.conan/data/libbacktrace/cci.20210118/_/_/package/be27726f9885116da1158027505be62e913cd585/")
set(CONAN_FRAMEWORK_DIRS_LIBBACKTRACE )
set(CONAN_LIBS_LIBBACKTRACE backtrace)
set(CONAN_PKG_LIBS_LIBBACKTRACE backtrace)
set(CONAN_SYSTEM_LIBS_LIBBACKTRACE )
set(CONAN_FRAMEWORKS_LIBBACKTRACE )
set(CONAN_FRAMEWORKS_FOUND_LIBBACKTRACE "")  # Will be filled later
set(CONAN_DEFINES_LIBBACKTRACE )
set(CONAN_BUILD_MODULES_PATHS_LIBBACKTRACE )
# COMPILE_DEFINITIONS are equal to CONAN_DEFINES without -D, for targets
set(CONAN_COMPILE_DEFINITIONS_LIBBACKTRACE )

set(CONAN_C_FLAGS_LIBBACKTRACE "")
set(CONAN_CXX_FLAGS_LIBBACKTRACE "")
set(CONAN_SHARED_LINKER_FLAGS_LIBBACKTRACE "")
set(CONAN_EXE_LINKER_FLAGS_LIBBACKTRACE "")

# For modern cmake targets we use the list variables (separated with ;)
set(CONAN_C_FLAGS_LIBBACKTRACE_LIST "")
set(CONAN_CXX_FLAGS_LIBBACKTRACE_LIST "")
set(CONAN_SHARED_LINKER_FLAGS_LIBBACKTRACE_LIST "")
set(CONAN_EXE_LINKER_FLAGS_LIBBACKTRACE_LIST "")

# Apple Frameworks
conan_find_apple_frameworks(CONAN_FRAMEWORKS_FOUND_LIBBACKTRACE "${CONAN_FRAMEWORKS_LIBBACKTRACE}" "_LIBBACKTRACE" "")
# Append to aggregated values variable
set(CONAN_LIBS_LIBBACKTRACE ${CONAN_PKG_LIBS_LIBBACKTRACE} ${CONAN_SYSTEM_LIBS_LIBBACKTRACE} ${CONAN_FRAMEWORKS_FOUND_LIBBACKTRACE})


#################
###  OPENSSL
#################
set(CONAN_OPENSSL_ROOT "/home/villaroya/.conan/data/openssl/1.1.1q/obspher/third/package/be27726f9885116da1158027505be62e913cd585")
set(CONAN_INCLUDE_DIRS_OPENSSL "/home/villaroya/.conan/data/openssl/1.1.1q/obspher/third/package/be27726f9885116da1158027505be62e913cd585/include")
set(CONAN_LIB_DIRS_OPENSSL "/home/villaroya/.conan/data/openssl/1.1.1q/obspher/third/package/be27726f9885116da1158027505be62e913cd585/lib")
set(CONAN_BIN_DIRS_OPENSSL "/home/villaroya/.conan/data/openssl/1.1.1q/obspher/third/package/be27726f9885116da1158027505be62e913cd585/bin")
set(CONAN_RES_DIRS_OPENSSL )
set(CONAN_SRC_DIRS_OPENSSL )
set(CONAN_BUILD_DIRS_OPENSSL )
set(CONAN_FRAMEWORK_DIRS_OPENSSL )
set(CONAN_LIBS_OPENSSL ssl crypto)
set(CONAN_PKG_LIBS_OPENSSL ssl crypto)
set(CONAN_SYSTEM_LIBS_OPENSSL dl pthread rt)
set(CONAN_FRAMEWORKS_OPENSSL )
set(CONAN_FRAMEWORKS_FOUND_OPENSSL "")  # Will be filled later
set(CONAN_DEFINES_OPENSSL )
set(CONAN_BUILD_MODULES_PATHS_OPENSSL )
# COMPILE_DEFINITIONS are equal to CONAN_DEFINES without -D, for targets
set(CONAN_COMPILE_DEFINITIONS_OPENSSL )

set(CONAN_C_FLAGS_OPENSSL "")
set(CONAN_CXX_FLAGS_OPENSSL "")
set(CONAN_SHARED_LINKER_FLAGS_OPENSSL "")
set(CONAN_EXE_LINKER_FLAGS_OPENSSL "")

# For modern cmake targets we use the list variables (separated with ;)
set(CONAN_C_FLAGS_OPENSSL_LIST "")
set(CONAN_CXX_FLAGS_OPENSSL_LIST "")
set(CONAN_SHARED_LINKER_FLAGS_OPENSSL_LIST "")
set(CONAN_EXE_LINKER_FLAGS_OPENSSL_LIST "")

# Apple Frameworks
conan_find_apple_frameworks(CONAN_FRAMEWORKS_FOUND_OPENSSL "${CONAN_FRAMEWORKS_OPENSSL}" "_OPENSSL" "")
# Append to aggregated values variable
set(CONAN_LIBS_OPENSSL ${CONAN_PKG_LIBS_OPENSSL} ${CONAN_SYSTEM_LIBS_OPENSSL} ${CONAN_FRAMEWORKS_FOUND_OPENSSL})


#################
###  ZSTD
#################
set(CONAN_ZSTD_ROOT "/home/villaroya/.conan/data/zstd/1.5.5/obspher/third/package/2177ebad8f53eadc62cd13ac2535f24587cb3ca5")
set(CONAN_INCLUDE_DIRS_ZSTD "/home/villaroya/.conan/data/zstd/1.5.5/obspher/third/package/2177ebad8f53eadc62cd13ac2535f24587cb3ca5/include")
set(CONAN_LIB_DIRS_ZSTD "/home/villaroya/.conan/data/zstd/1.5.5/obspher/third/package/2177ebad8f53eadc62cd13ac2535f24587cb3ca5/lib")
set(CONAN_BIN_DIRS_ZSTD "/home/villaroya/.conan/data/zstd/1.5.5/obspher/third/package/2177ebad8f53eadc62cd13ac2535f24587cb3ca5/bin")
set(CONAN_RES_DIRS_ZSTD )
set(CONAN_SRC_DIRS_ZSTD )
set(CONAN_BUILD_DIRS_ZSTD )
set(CONAN_FRAMEWORK_DIRS_ZSTD )
set(CONAN_LIBS_ZSTD zstd)
set(CONAN_PKG_LIBS_ZSTD zstd)
set(CONAN_SYSTEM_LIBS_ZSTD pthread)
set(CONAN_FRAMEWORKS_ZSTD )
set(CONAN_FRAMEWORKS_FOUND_ZSTD "")  # Will be filled later
set(CONAN_DEFINES_ZSTD )
set(CONAN_BUILD_MODULES_PATHS_ZSTD )
# COMPILE_DEFINITIONS are equal to CONAN_DEFINES without -D, for targets
set(CONAN_COMPILE_DEFINITIONS_ZSTD )

set(CONAN_C_FLAGS_ZSTD "")
set(CONAN_CXX_FLAGS_ZSTD "")
set(CONAN_SHARED_LINKER_FLAGS_ZSTD "")
set(CONAN_EXE_LINKER_FLAGS_ZSTD "")

# For modern cmake targets we use the list variables (separated with ;)
set(CONAN_C_FLAGS_ZSTD_LIST "")
set(CONAN_CXX_FLAGS_ZSTD_LIST "")
set(CONAN_SHARED_LINKER_FLAGS_ZSTD_LIST "")
set(CONAN_EXE_LINKER_FLAGS_ZSTD_LIST "")

# Apple Frameworks
conan_find_apple_frameworks(CONAN_FRAMEWORKS_FOUND_ZSTD "${CONAN_FRAMEWORKS_ZSTD}" "_ZSTD" "")
# Append to aggregated values variable
set(CONAN_LIBS_ZSTD ${CONAN_PKG_LIBS_ZSTD} ${CONAN_SYSTEM_LIBS_ZSTD} ${CONAN_FRAMEWORKS_FOUND_ZSTD})


#################
###  LZ4
#################
set(CONAN_LZ4_ROOT "/home/villaroya/.conan/data/lz4/1.9.4/_/_/package/be27726f9885116da1158027505be62e913cd585")
set(CONAN_INCLUDE_DIRS_LZ4 "/home/villaroya/.conan/data/lz4/1.9.4/_/_/package/be27726f9885116da1158027505be62e913cd585/include")
set(CONAN_LIB_DIRS_LZ4 "/home/villaroya/.conan/data/lz4/1.9.4/_/_/package/be27726f9885116da1158027505be62e913cd585/lib")
set(CONAN_BIN_DIRS_LZ4 )
set(CONAN_RES_DIRS_LZ4 )
set(CONAN_SRC_DIRS_LZ4 )
set(CONAN_BUILD_DIRS_LZ4 "/home/villaroya/.conan/data/lz4/1.9.4/_/_/package/be27726f9885116da1158027505be62e913cd585/")
set(CONAN_FRAMEWORK_DIRS_LZ4 )
set(CONAN_LIBS_LZ4 lz4)
set(CONAN_PKG_LIBS_LZ4 lz4)
set(CONAN_SYSTEM_LIBS_LZ4 )
set(CONAN_FRAMEWORKS_LZ4 )
set(CONAN_FRAMEWORKS_FOUND_LZ4 "")  # Will be filled later
set(CONAN_DEFINES_LZ4 )
set(CONAN_BUILD_MODULES_PATHS_LZ4 )
# COMPILE_DEFINITIONS are equal to CONAN_DEFINES without -D, for targets
set(CONAN_COMPILE_DEFINITIONS_LZ4 )

set(CONAN_C_FLAGS_LZ4 "")
set(CONAN_CXX_FLAGS_LZ4 "")
set(CONAN_SHARED_LINKER_FLAGS_LZ4 "")
set(CONAN_EXE_LINKER_FLAGS_LZ4 "")

# For modern cmake targets we use the list variables (separated with ;)
set(CONAN_C_FLAGS_LZ4_LIST "")
set(CONAN_CXX_FLAGS_LZ4_LIST "")
set(CONAN_SHARED_LINKER_FLAGS_LZ4_LIST "")
set(CONAN_EXE_LINKER_FLAGS_LZ4_LIST "")

# Apple Frameworks
conan_find_apple_frameworks(CONAN_FRAMEWORKS_FOUND_LZ4 "${CONAN_FRAMEWORKS_LZ4}" "_LZ4" "")
# Append to aggregated values variable
set(CONAN_LIBS_LZ4 ${CONAN_PKG_LIBS_LZ4} ${CONAN_SYSTEM_LIBS_LZ4} ${CONAN_FRAMEWORKS_FOUND_LZ4})


### Definition of global aggregated variables ###

set(CONAN_PACKAGE_NAME event-manager-creator)
set(CONAN_PACKAGE_VERSION 1.0.6)

set(CONAN_SETTINGS_ARCH "x86_64")
set(CONAN_SETTINGS_BUILD_TYPE "Debug")
set(CONAN_SETTINGS_COMPILER "gcc")
set(CONAN_SETTINGS_COMPILER_CPPSTD "20")
set(CONAN_SETTINGS_COMPILER_LIBCXX "libstdc++11")
set(CONAN_SETTINGS_COMPILER_VERSION "11")
set(CONAN_SETTINGS_OS "Linux")

set(CONAN_DEPENDENCIES cmake-common-options boost-ext-ut event-manager-models mongodb-obspher mutex-manager-module api-core database-mongodb hours-manager-module rapidjson mysql-obspher mongo-c-driver date database-sql snappy icu libcurl boost libmysqlclient zlib bzip2 libbacktrace openssl zstd lz4)
# Storing original command line args (CMake helper) flags
set(CONAN_CMD_CXX_FLAGS ${CONAN_CXX_FLAGS})

set(CONAN_CMD_SHARED_LINKER_FLAGS ${CONAN_SHARED_LINKER_FLAGS})
set(CONAN_CMD_C_FLAGS ${CONAN_C_FLAGS})
# Defining accumulated conan variables for all deps

set(CONAN_INCLUDE_DIRS "/home/villaroya/.conan/data/boost-ext-ut/1.1.9/obspher/third/package/5ab84d6acfe1f23c4fae0ab88f26e3a396351ac9/include/ut-1.1.9/include"
			"/home/villaroya/.conan/data/event-manager-models/1.0.6/_/_/package/75da9636a24f4e50861115a135a41cd638b2736a/include"
			"/home/villaroya/.conan/data/mongodb-obspher/0.0.1/_/_/package/5ab84d6acfe1f23c4fae0ab88f26e3a396351ac9/include"
			"/home/villaroya/.conan/data/mutex-manager-module/1.1.5/_/_/package/c16638101c660be787c594fe75340985cd488c2a/include"
			"/home/villaroya/.conan/data/api-core/1.2.0/_/_/package/66a8b9f26d5912290c0b134a1b9421c9e23300a6/include"
			"/home/villaroya/.conan/data/database-mongodb/1.0.8/_/_/package/bbab96bff7d302b79278a6fd1cd830c0320e00a0/include"
			"/home/villaroya/.conan/data/hours-manager-module/1.0.24/_/_/package/6b4479c675d9e36c8d1b9b135ff39f0943b10dc4/include"
			"/home/villaroya/.conan/data/rapidjson/cci.20220822/obspher/third/package/5ab84d6acfe1f23c4fae0ab88f26e3a396351ac9/include"
			"/home/villaroya/.conan/data/mysql-obspher/0.0.1/_/_/package/5ab84d6acfe1f23c4fae0ab88f26e3a396351ac9/include"
			"/home/villaroya/.conan/data/mongo-c-driver/1.22.0/obspher/third/package/41c46624c1c0f75dd9b19a3cc1dd54313cea2d84/include/libmongoc-1.0"
			"/home/villaroya/.conan/data/mongo-c-driver/1.22.0/obspher/third/package/41c46624c1c0f75dd9b19a3cc1dd54313cea2d84/include/libbson-1.0"
			"/home/villaroya/.conan/data/date/3.0.0/obspher/third/package/6e44409975c76deb225c5124403309311d10ffd4/include"
			"/home/villaroya/.conan/data/database-sql/1.0.66/_/_/package/8c14466a1f7330308e1100c8d5135db19a574c03/include"
			"/home/villaroya/.conan/data/snappy/1.1.10/obspher/third/package/83a2fe06b469642054c3e7c50ceb5d568e7cf078/include"
			"/home/villaroya/.conan/data/icu/72.1/obspher/third/package/f7fed258cff386ab73479fb769b114be8b58208b/include"
			"/home/villaroya/.conan/data/libcurl/7.88.1/obspher/third/package/d259cb6b9cb08841a56738e83304dc249f94ebb2/include"
			"/home/villaroya/.conan/data/boost/1.79.0/obspher/third/package/046b9b54105d2c5749606e2948966717e945c6f4/include"
			"/home/villaroya/.conan/data/libmysqlclient/8.0.29/obspher/third/package/9fed00451d157c2593a63ffdbfcf5fb499f7b55b/include"
			"/home/villaroya/.conan/data/zlib/1.2.13/obspher/third/package/be27726f9885116da1158027505be62e913cd585/include"
			"/home/villaroya/.conan/data/bzip2/1.0.8/_/_/package/76bd63d0cd275bc555bda09b7f93740254ba3515/include"
			"/home/villaroya/.conan/data/libbacktrace/cci.20210118/_/_/package/be27726f9885116da1158027505be62e913cd585/include"
			"/home/villaroya/.conan/data/openssl/1.1.1q/obspher/third/package/be27726f9885116da1158027505be62e913cd585/include"
			"/home/villaroya/.conan/data/zstd/1.5.5/obspher/third/package/2177ebad8f53eadc62cd13ac2535f24587cb3ca5/include"
			"/home/villaroya/.conan/data/lz4/1.9.4/_/_/package/be27726f9885116da1158027505be62e913cd585/include" ${CONAN_INCLUDE_DIRS})
set(CONAN_LIB_DIRS "/home/villaroya/.conan/data/mutex-manager-module/1.1.5/_/_/package/c16638101c660be787c594fe75340985cd488c2a/lib"
			"/home/villaroya/.conan/data/database-mongodb/1.0.8/_/_/package/bbab96bff7d302b79278a6fd1cd830c0320e00a0/lib"
			"/home/villaroya/.conan/data/hours-manager-module/1.0.24/_/_/package/6b4479c675d9e36c8d1b9b135ff39f0943b10dc4/lib"
			"/home/villaroya/.conan/data/mongo-c-driver/1.22.0/obspher/third/package/41c46624c1c0f75dd9b19a3cc1dd54313cea2d84/lib"
			"/home/villaroya/.conan/data/date/3.0.0/obspher/third/package/6e44409975c76deb225c5124403309311d10ffd4/lib"
			"/home/villaroya/.conan/data/database-sql/1.0.66/_/_/package/8c14466a1f7330308e1100c8d5135db19a574c03/lib"
			"/home/villaroya/.conan/data/snappy/1.1.10/obspher/third/package/83a2fe06b469642054c3e7c50ceb5d568e7cf078/lib"
			"/home/villaroya/.conan/data/icu/72.1/obspher/third/package/f7fed258cff386ab73479fb769b114be8b58208b/lib"
			"/home/villaroya/.conan/data/libcurl/7.88.1/obspher/third/package/d259cb6b9cb08841a56738e83304dc249f94ebb2/lib"
			"/home/villaroya/.conan/data/boost/1.79.0/obspher/third/package/046b9b54105d2c5749606e2948966717e945c6f4/lib"
			"/home/villaroya/.conan/data/libmysqlclient/8.0.29/obspher/third/package/9fed00451d157c2593a63ffdbfcf5fb499f7b55b/lib"
			"/home/villaroya/.conan/data/zlib/1.2.13/obspher/third/package/be27726f9885116da1158027505be62e913cd585/lib"
			"/home/villaroya/.conan/data/bzip2/1.0.8/_/_/package/76bd63d0cd275bc555bda09b7f93740254ba3515/lib"
			"/home/villaroya/.conan/data/libbacktrace/cci.20210118/_/_/package/be27726f9885116da1158027505be62e913cd585/lib"
			"/home/villaroya/.conan/data/openssl/1.1.1q/obspher/third/package/be27726f9885116da1158027505be62e913cd585/lib"
			"/home/villaroya/.conan/data/zstd/1.5.5/obspher/third/package/2177ebad8f53eadc62cd13ac2535f24587cb3ca5/lib"
			"/home/villaroya/.conan/data/lz4/1.9.4/_/_/package/be27726f9885116da1158027505be62e913cd585/lib" ${CONAN_LIB_DIRS})
set(CONAN_BIN_DIRS "/home/villaroya/.conan/data/icu/72.1/obspher/third/package/f7fed258cff386ab73479fb769b114be8b58208b/bin"
			"/home/villaroya/.conan/data/libcurl/7.88.1/obspher/third/package/d259cb6b9cb08841a56738e83304dc249f94ebb2/bin"
			"/home/villaroya/.conan/data/libmysqlclient/8.0.29/obspher/third/package/9fed00451d157c2593a63ffdbfcf5fb499f7b55b/bin"
			"/home/villaroya/.conan/data/bzip2/1.0.8/_/_/package/76bd63d0cd275bc555bda09b7f93740254ba3515/bin"
			"/home/villaroya/.conan/data/openssl/1.1.1q/obspher/third/package/be27726f9885116da1158027505be62e913cd585/bin"
			"/home/villaroya/.conan/data/zstd/1.5.5/obspher/third/package/2177ebad8f53eadc62cd13ac2535f24587cb3ca5/bin" ${CONAN_BIN_DIRS})
set(CONAN_RES_DIRS "/home/villaroya/.conan/data/icu/72.1/obspher/third/package/f7fed258cff386ab73479fb769b114be8b58208b/res"
			"/home/villaroya/.conan/data/libcurl/7.88.1/obspher/third/package/d259cb6b9cb08841a56738e83304dc249f94ebb2/res" ${CONAN_RES_DIRS})
set(CONAN_FRAMEWORK_DIRS  ${CONAN_FRAMEWORK_DIRS})
set(CONAN_LIBS event-manager-models mutex-manager-module database-mongodb hours-manager-module mongoc-static-1.0 bson-static-1.0 date-tz database-sql snappy icuio icutest icutu icui18n icuuc icudata curl boost_contract boost_coroutine boost_fiber_numa boost_fiber boost_context boost_graph boost_iostreams boost_json boost_locale boost_log_setup boost_log boost_math_c99 boost_math_c99f boost_math_c99l boost_math_tr1 boost_math_tr1f boost_math_tr1l boost_nowide boost_program_options boost_random boost_regex boost_stacktrace_addr2line boost_stacktrace_backtrace boost_stacktrace_basic boost_stacktrace_noop boost_timer boost_type_erasure boost_thread boost_chrono boost_container boost_date_time boost_unit_test_framework boost_prg_exec_monitor boost_test_exec_monitor boost_exception boost_wave boost_filesystem boost_atomic boost_wserialization boost_serialization mysqlclient z bz2 backtrace ssl crypto zstd lz4 ${CONAN_LIBS})
set(CONAN_PKG_LIBS event-manager-models mutex-manager-module database-mongodb hours-manager-module mongoc-static-1.0 bson-static-1.0 date-tz database-sql snappy icuio icutest icutu icui18n icuuc icudata curl boost_contract boost_coroutine boost_fiber_numa boost_fiber boost_context boost_graph boost_iostreams boost_json boost_locale boost_log_setup boost_log boost_math_c99 boost_math_c99f boost_math_c99l boost_math_tr1 boost_math_tr1f boost_math_tr1l boost_nowide boost_program_options boost_random boost_regex boost_stacktrace_addr2line boost_stacktrace_backtrace boost_stacktrace_basic boost_stacktrace_noop boost_timer boost_type_erasure boost_thread boost_chrono boost_container boost_date_time boost_unit_test_framework boost_prg_exec_monitor boost_test_exec_monitor boost_exception boost_wave boost_filesystem boost_atomic boost_wserialization boost_serialization mysqlclient z bz2 backtrace ssl crypto zstd lz4 ${CONAN_PKG_LIBS})
set(CONAN_SYSTEM_LIBS stdc++ m resolv dl rt pthread ${CONAN_SYSTEM_LIBS})
set(CONAN_FRAMEWORKS  ${CONAN_FRAMEWORKS})
set(CONAN_FRAMEWORKS_FOUND "")  # Will be filled later
set(CONAN_DEFINES "-DBOOST_STACKTRACE_ADDR2LINE_LOCATION=\"/usr/bin/addr2line\""
			"-DBOOST_STACKTRACE_USE_ADDR2LINE"
			"-DBOOST_STACKTRACE_USE_BACKTRACE"
			"-DBOOST_STACKTRACE_USE_NOOP"
			"-DCURL_STATICLIB=1"
			"-DU_STATIC_IMPLEMENTATION"
			"-DUSE_OS_TZDB=0"
			"-DMONGOC_STATIC"
			"-DBSON_STATIC" ${CONAN_DEFINES})
set(CONAN_BUILD_MODULES_PATHS  ${CONAN_BUILD_MODULES_PATHS})
set(CONAN_CMAKE_MODULE_PATH "/home/villaroya/.conan/data/cmake-common-options/1.0.99/_/_/package/e078469f3a1b85763a93ce71286696e6dfbaaadb/"
			"/home/villaroya/.conan/data/event-manager-models/1.0.6/_/_/package/75da9636a24f4e50861115a135a41cd638b2736a/"
			"/home/villaroya/.conan/data/mongodb-obspher/0.0.1/_/_/package/5ab84d6acfe1f23c4fae0ab88f26e3a396351ac9/"
			"/home/villaroya/.conan/data/mutex-manager-module/1.1.5/_/_/package/c16638101c660be787c594fe75340985cd488c2a/"
			"/home/villaroya/.conan/data/api-core/1.2.0/_/_/package/66a8b9f26d5912290c0b134a1b9421c9e23300a6/"
			"/home/villaroya/.conan/data/database-mongodb/1.0.8/_/_/package/bbab96bff7d302b79278a6fd1cd830c0320e00a0/"
			"/home/villaroya/.conan/data/hours-manager-module/1.0.24/_/_/package/6b4479c675d9e36c8d1b9b135ff39f0943b10dc4/"
			"/home/villaroya/.conan/data/rapidjson/cci.20220822/obspher/third/package/5ab84d6acfe1f23c4fae0ab88f26e3a396351ac9/"
			"/home/villaroya/.conan/data/mysql-obspher/0.0.1/_/_/package/5ab84d6acfe1f23c4fae0ab88f26e3a396351ac9/"
			"/home/villaroya/.conan/data/database-sql/1.0.66/_/_/package/8c14466a1f7330308e1100c8d5135db19a574c03/"
			"/home/villaroya/.conan/data/libmysqlclient/8.0.29/obspher/third/package/9fed00451d157c2593a63ffdbfcf5fb499f7b55b/"
			"/home/villaroya/.conan/data/zlib/1.2.13/obspher/third/package/be27726f9885116da1158027505be62e913cd585/"
			"/home/villaroya/.conan/data/bzip2/1.0.8/_/_/package/76bd63d0cd275bc555bda09b7f93740254ba3515/"
			"/home/villaroya/.conan/data/libbacktrace/cci.20210118/_/_/package/be27726f9885116da1158027505be62e913cd585/"
			"/home/villaroya/.conan/data/lz4/1.9.4/_/_/package/be27726f9885116da1158027505be62e913cd585/" ${CONAN_CMAKE_MODULE_PATH})

set(CONAN_CXX_FLAGS " ${CONAN_CXX_FLAGS}")
set(CONAN_SHARED_LINKER_FLAGS " ${CONAN_SHARED_LINKER_FLAGS}")
set(CONAN_EXE_LINKER_FLAGS "-lresolv ${CONAN_EXE_LINKER_FLAGS}")
set(CONAN_C_FLAGS " ${CONAN_C_FLAGS}")

# Apple Frameworks
conan_find_apple_frameworks(CONAN_FRAMEWORKS_FOUND "${CONAN_FRAMEWORKS}" "" "")
# Append to aggregated values variable: Use CONAN_LIBS instead of CONAN_PKG_LIBS to include user appended vars
set(CONAN_LIBS ${CONAN_LIBS} ${CONAN_SYSTEM_LIBS} ${CONAN_FRAMEWORKS_FOUND})


###  Definition of macros and functions ###

macro(conan_define_targets)
    if(${CMAKE_VERSION} VERSION_LESS "3.1.2")
        message(FATAL_ERROR "TARGETS not supported by your CMake version!")
    endif()  # CMAKE > 3.x
    set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} ${CONAN_CMD_CXX_FLAGS}")
    set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} ${CONAN_CMD_C_FLAGS}")
    set(CMAKE_SHARED_LINKER_FLAGS "${CMAKE_SHARED_LINKER_FLAGS} ${CONAN_CMD_SHARED_LINKER_FLAGS}")


    set(_CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS_DEPENDENCIES "${CONAN_SYSTEM_LIBS_CMAKE-COMMON-OPTIONS} ${CONAN_FRAMEWORKS_FOUND_CMAKE-COMMON-OPTIONS} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS_DEPENDENCIES "${_CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS_DEPENDENCIES}")
    conan_package_library_targets("${CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS}" "${CONAN_LIB_DIRS_CMAKE-COMMON-OPTIONS}"
                                  CONAN_PACKAGE_TARGETS_CMAKE-COMMON-OPTIONS "${_CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS_DEPENDENCIES}"
                                  "" cmake-common-options)
    set(_CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS_DEPENDENCIES_DEBUG "${CONAN_SYSTEM_LIBS_CMAKE-COMMON-OPTIONS_DEBUG} ${CONAN_FRAMEWORKS_FOUND_CMAKE-COMMON-OPTIONS_DEBUG} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS_DEPENDENCIES_DEBUG "${_CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS_DEPENDENCIES_DEBUG}")
    conan_package_library_targets("${CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS_DEBUG}" "${CONAN_LIB_DIRS_CMAKE-COMMON-OPTIONS_DEBUG}"
                                  CONAN_PACKAGE_TARGETS_CMAKE-COMMON-OPTIONS_DEBUG "${_CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS_DEPENDENCIES_DEBUG}"
                                  "debug" cmake-common-options)
    set(_CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS_DEPENDENCIES_RELEASE "${CONAN_SYSTEM_LIBS_CMAKE-COMMON-OPTIONS_RELEASE} ${CONAN_FRAMEWORKS_FOUND_CMAKE-COMMON-OPTIONS_RELEASE} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS_DEPENDENCIES_RELEASE "${_CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS_DEPENDENCIES_RELEASE}")
    conan_package_library_targets("${CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS_RELEASE}" "${CONAN_LIB_DIRS_CMAKE-COMMON-OPTIONS_RELEASE}"
                                  CONAN_PACKAGE_TARGETS_CMAKE-COMMON-OPTIONS_RELEASE "${_CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS_DEPENDENCIES_RELEASE}"
                                  "release" cmake-common-options)
    set(_CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS_DEPENDENCIES_RELWITHDEBINFO "${CONAN_SYSTEM_LIBS_CMAKE-COMMON-OPTIONS_RELWITHDEBINFO} ${CONAN_FRAMEWORKS_FOUND_CMAKE-COMMON-OPTIONS_RELWITHDEBINFO} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS_DEPENDENCIES_RELWITHDEBINFO "${_CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS_DEPENDENCIES_RELWITHDEBINFO}")
    conan_package_library_targets("${CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS_RELWITHDEBINFO}" "${CONAN_LIB_DIRS_CMAKE-COMMON-OPTIONS_RELWITHDEBINFO}"
                                  CONAN_PACKAGE_TARGETS_CMAKE-COMMON-OPTIONS_RELWITHDEBINFO "${_CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS_DEPENDENCIES_RELWITHDEBINFO}"
                                  "relwithdebinfo" cmake-common-options)
    set(_CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS_DEPENDENCIES_MINSIZEREL "${CONAN_SYSTEM_LIBS_CMAKE-COMMON-OPTIONS_MINSIZEREL} ${CONAN_FRAMEWORKS_FOUND_CMAKE-COMMON-OPTIONS_MINSIZEREL} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS_DEPENDENCIES_MINSIZEREL "${_CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS_DEPENDENCIES_MINSIZEREL}")
    conan_package_library_targets("${CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS_MINSIZEREL}" "${CONAN_LIB_DIRS_CMAKE-COMMON-OPTIONS_MINSIZEREL}"
                                  CONAN_PACKAGE_TARGETS_CMAKE-COMMON-OPTIONS_MINSIZEREL "${_CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS_DEPENDENCIES_MINSIZEREL}"
                                  "minsizerel" cmake-common-options)

    add_library(CONAN_PKG::cmake-common-options INTERFACE IMPORTED)

    # Property INTERFACE_LINK_FLAGS do not work, necessary to add to INTERFACE_LINK_LIBRARIES
    set_property(TARGET CONAN_PKG::cmake-common-options PROPERTY INTERFACE_LINK_LIBRARIES ${CONAN_PACKAGE_TARGETS_CMAKE-COMMON-OPTIONS} ${_CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS_DEPENDENCIES}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_CMAKE-COMMON-OPTIONS_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_CMAKE-COMMON-OPTIONS_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_CMAKE-COMMON-OPTIONS_LIST}>

                                                                 $<$<CONFIG:Release>:${CONAN_PACKAGE_TARGETS_CMAKE-COMMON-OPTIONS_RELEASE} ${_CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS_DEPENDENCIES_RELEASE}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_CMAKE-COMMON-OPTIONS_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_CMAKE-COMMON-OPTIONS_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_CMAKE-COMMON-OPTIONS_RELEASE_LIST}>>

                                                                 $<$<CONFIG:RelWithDebInfo>:${CONAN_PACKAGE_TARGETS_CMAKE-COMMON-OPTIONS_RELWITHDEBINFO} ${_CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS_DEPENDENCIES_RELWITHDEBINFO}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_CMAKE-COMMON-OPTIONS_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_CMAKE-COMMON-OPTIONS_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_CMAKE-COMMON-OPTIONS_RELWITHDEBINFO_LIST}>>

                                                                 $<$<CONFIG:MinSizeRel>:${CONAN_PACKAGE_TARGETS_CMAKE-COMMON-OPTIONS_MINSIZEREL} ${_CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS_DEPENDENCIES_MINSIZEREL}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_CMAKE-COMMON-OPTIONS_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_CMAKE-COMMON-OPTIONS_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_CMAKE-COMMON-OPTIONS_MINSIZEREL_LIST}>>

                                                                 $<$<CONFIG:Debug>:${CONAN_PACKAGE_TARGETS_CMAKE-COMMON-OPTIONS_DEBUG} ${_CONAN_PKG_LIBS_CMAKE-COMMON-OPTIONS_DEPENDENCIES_DEBUG}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_CMAKE-COMMON-OPTIONS_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_CMAKE-COMMON-OPTIONS_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_CMAKE-COMMON-OPTIONS_DEBUG_LIST}>>)
    set_property(TARGET CONAN_PKG::cmake-common-options PROPERTY INTERFACE_INCLUDE_DIRECTORIES ${CONAN_INCLUDE_DIRS_CMAKE-COMMON-OPTIONS}
                                                                      $<$<CONFIG:Release>:${CONAN_INCLUDE_DIRS_CMAKE-COMMON-OPTIONS_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_INCLUDE_DIRS_CMAKE-COMMON-OPTIONS_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_INCLUDE_DIRS_CMAKE-COMMON-OPTIONS_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_INCLUDE_DIRS_CMAKE-COMMON-OPTIONS_DEBUG}>)
    set_property(TARGET CONAN_PKG::cmake-common-options PROPERTY INTERFACE_COMPILE_DEFINITIONS ${CONAN_COMPILE_DEFINITIONS_CMAKE-COMMON-OPTIONS}
                                                                      $<$<CONFIG:Release>:${CONAN_COMPILE_DEFINITIONS_CMAKE-COMMON-OPTIONS_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_COMPILE_DEFINITIONS_CMAKE-COMMON-OPTIONS_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_COMPILE_DEFINITIONS_CMAKE-COMMON-OPTIONS_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_COMPILE_DEFINITIONS_CMAKE-COMMON-OPTIONS_DEBUG}>)
    set_property(TARGET CONAN_PKG::cmake-common-options PROPERTY INTERFACE_COMPILE_OPTIONS ${CONAN_C_FLAGS_CMAKE-COMMON-OPTIONS_LIST} ${CONAN_CXX_FLAGS_CMAKE-COMMON-OPTIONS_LIST}
                                                                  $<$<CONFIG:Release>:${CONAN_C_FLAGS_CMAKE-COMMON-OPTIONS_RELEASE_LIST} ${CONAN_CXX_FLAGS_CMAKE-COMMON-OPTIONS_RELEASE_LIST}>
                                                                  $<$<CONFIG:RelWithDebInfo>:${CONAN_C_FLAGS_CMAKE-COMMON-OPTIONS_RELWITHDEBINFO_LIST} ${CONAN_CXX_FLAGS_CMAKE-COMMON-OPTIONS_RELWITHDEBINFO_LIST}>
                                                                  $<$<CONFIG:MinSizeRel>:${CONAN_C_FLAGS_CMAKE-COMMON-OPTIONS_MINSIZEREL_LIST} ${CONAN_CXX_FLAGS_CMAKE-COMMON-OPTIONS_MINSIZEREL_LIST}>
                                                                  $<$<CONFIG:Debug>:${CONAN_C_FLAGS_CMAKE-COMMON-OPTIONS_DEBUG_LIST}  ${CONAN_CXX_FLAGS_CMAKE-COMMON-OPTIONS_DEBUG_LIST}>)


    set(_CONAN_PKG_LIBS_BOOST-EXT-UT_DEPENDENCIES "${CONAN_SYSTEM_LIBS_BOOST-EXT-UT} ${CONAN_FRAMEWORKS_FOUND_BOOST-EXT-UT} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_BOOST-EXT-UT_DEPENDENCIES "${_CONAN_PKG_LIBS_BOOST-EXT-UT_DEPENDENCIES}")
    conan_package_library_targets("${CONAN_PKG_LIBS_BOOST-EXT-UT}" "${CONAN_LIB_DIRS_BOOST-EXT-UT}"
                                  CONAN_PACKAGE_TARGETS_BOOST-EXT-UT "${_CONAN_PKG_LIBS_BOOST-EXT-UT_DEPENDENCIES}"
                                  "" boost-ext-ut)
    set(_CONAN_PKG_LIBS_BOOST-EXT-UT_DEPENDENCIES_DEBUG "${CONAN_SYSTEM_LIBS_BOOST-EXT-UT_DEBUG} ${CONAN_FRAMEWORKS_FOUND_BOOST-EXT-UT_DEBUG} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_BOOST-EXT-UT_DEPENDENCIES_DEBUG "${_CONAN_PKG_LIBS_BOOST-EXT-UT_DEPENDENCIES_DEBUG}")
    conan_package_library_targets("${CONAN_PKG_LIBS_BOOST-EXT-UT_DEBUG}" "${CONAN_LIB_DIRS_BOOST-EXT-UT_DEBUG}"
                                  CONAN_PACKAGE_TARGETS_BOOST-EXT-UT_DEBUG "${_CONAN_PKG_LIBS_BOOST-EXT-UT_DEPENDENCIES_DEBUG}"
                                  "debug" boost-ext-ut)
    set(_CONAN_PKG_LIBS_BOOST-EXT-UT_DEPENDENCIES_RELEASE "${CONAN_SYSTEM_LIBS_BOOST-EXT-UT_RELEASE} ${CONAN_FRAMEWORKS_FOUND_BOOST-EXT-UT_RELEASE} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_BOOST-EXT-UT_DEPENDENCIES_RELEASE "${_CONAN_PKG_LIBS_BOOST-EXT-UT_DEPENDENCIES_RELEASE}")
    conan_package_library_targets("${CONAN_PKG_LIBS_BOOST-EXT-UT_RELEASE}" "${CONAN_LIB_DIRS_BOOST-EXT-UT_RELEASE}"
                                  CONAN_PACKAGE_TARGETS_BOOST-EXT-UT_RELEASE "${_CONAN_PKG_LIBS_BOOST-EXT-UT_DEPENDENCIES_RELEASE}"
                                  "release" boost-ext-ut)
    set(_CONAN_PKG_LIBS_BOOST-EXT-UT_DEPENDENCIES_RELWITHDEBINFO "${CONAN_SYSTEM_LIBS_BOOST-EXT-UT_RELWITHDEBINFO} ${CONAN_FRAMEWORKS_FOUND_BOOST-EXT-UT_RELWITHDEBINFO} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_BOOST-EXT-UT_DEPENDENCIES_RELWITHDEBINFO "${_CONAN_PKG_LIBS_BOOST-EXT-UT_DEPENDENCIES_RELWITHDEBINFO}")
    conan_package_library_targets("${CONAN_PKG_LIBS_BOOST-EXT-UT_RELWITHDEBINFO}" "${CONAN_LIB_DIRS_BOOST-EXT-UT_RELWITHDEBINFO}"
                                  CONAN_PACKAGE_TARGETS_BOOST-EXT-UT_RELWITHDEBINFO "${_CONAN_PKG_LIBS_BOOST-EXT-UT_DEPENDENCIES_RELWITHDEBINFO}"
                                  "relwithdebinfo" boost-ext-ut)
    set(_CONAN_PKG_LIBS_BOOST-EXT-UT_DEPENDENCIES_MINSIZEREL "${CONAN_SYSTEM_LIBS_BOOST-EXT-UT_MINSIZEREL} ${CONAN_FRAMEWORKS_FOUND_BOOST-EXT-UT_MINSIZEREL} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_BOOST-EXT-UT_DEPENDENCIES_MINSIZEREL "${_CONAN_PKG_LIBS_BOOST-EXT-UT_DEPENDENCIES_MINSIZEREL}")
    conan_package_library_targets("${CONAN_PKG_LIBS_BOOST-EXT-UT_MINSIZEREL}" "${CONAN_LIB_DIRS_BOOST-EXT-UT_MINSIZEREL}"
                                  CONAN_PACKAGE_TARGETS_BOOST-EXT-UT_MINSIZEREL "${_CONAN_PKG_LIBS_BOOST-EXT-UT_DEPENDENCIES_MINSIZEREL}"
                                  "minsizerel" boost-ext-ut)

    add_library(CONAN_PKG::boost-ext-ut INTERFACE IMPORTED)

    # Property INTERFACE_LINK_FLAGS do not work, necessary to add to INTERFACE_LINK_LIBRARIES
    set_property(TARGET CONAN_PKG::boost-ext-ut PROPERTY INTERFACE_LINK_LIBRARIES ${CONAN_PACKAGE_TARGETS_BOOST-EXT-UT} ${_CONAN_PKG_LIBS_BOOST-EXT-UT_DEPENDENCIES}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_BOOST-EXT-UT_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_BOOST-EXT-UT_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_BOOST-EXT-UT_LIST}>

                                                                 $<$<CONFIG:Release>:${CONAN_PACKAGE_TARGETS_BOOST-EXT-UT_RELEASE} ${_CONAN_PKG_LIBS_BOOST-EXT-UT_DEPENDENCIES_RELEASE}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_BOOST-EXT-UT_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_BOOST-EXT-UT_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_BOOST-EXT-UT_RELEASE_LIST}>>

                                                                 $<$<CONFIG:RelWithDebInfo>:${CONAN_PACKAGE_TARGETS_BOOST-EXT-UT_RELWITHDEBINFO} ${_CONAN_PKG_LIBS_BOOST-EXT-UT_DEPENDENCIES_RELWITHDEBINFO}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_BOOST-EXT-UT_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_BOOST-EXT-UT_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_BOOST-EXT-UT_RELWITHDEBINFO_LIST}>>

                                                                 $<$<CONFIG:MinSizeRel>:${CONAN_PACKAGE_TARGETS_BOOST-EXT-UT_MINSIZEREL} ${_CONAN_PKG_LIBS_BOOST-EXT-UT_DEPENDENCIES_MINSIZEREL}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_BOOST-EXT-UT_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_BOOST-EXT-UT_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_BOOST-EXT-UT_MINSIZEREL_LIST}>>

                                                                 $<$<CONFIG:Debug>:${CONAN_PACKAGE_TARGETS_BOOST-EXT-UT_DEBUG} ${_CONAN_PKG_LIBS_BOOST-EXT-UT_DEPENDENCIES_DEBUG}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_BOOST-EXT-UT_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_BOOST-EXT-UT_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_BOOST-EXT-UT_DEBUG_LIST}>>)
    set_property(TARGET CONAN_PKG::boost-ext-ut PROPERTY INTERFACE_INCLUDE_DIRECTORIES ${CONAN_INCLUDE_DIRS_BOOST-EXT-UT}
                                                                      $<$<CONFIG:Release>:${CONAN_INCLUDE_DIRS_BOOST-EXT-UT_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_INCLUDE_DIRS_BOOST-EXT-UT_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_INCLUDE_DIRS_BOOST-EXT-UT_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_INCLUDE_DIRS_BOOST-EXT-UT_DEBUG}>)
    set_property(TARGET CONAN_PKG::boost-ext-ut PROPERTY INTERFACE_COMPILE_DEFINITIONS ${CONAN_COMPILE_DEFINITIONS_BOOST-EXT-UT}
                                                                      $<$<CONFIG:Release>:${CONAN_COMPILE_DEFINITIONS_BOOST-EXT-UT_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_COMPILE_DEFINITIONS_BOOST-EXT-UT_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_COMPILE_DEFINITIONS_BOOST-EXT-UT_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_COMPILE_DEFINITIONS_BOOST-EXT-UT_DEBUG}>)
    set_property(TARGET CONAN_PKG::boost-ext-ut PROPERTY INTERFACE_COMPILE_OPTIONS ${CONAN_C_FLAGS_BOOST-EXT-UT_LIST} ${CONAN_CXX_FLAGS_BOOST-EXT-UT_LIST}
                                                                  $<$<CONFIG:Release>:${CONAN_C_FLAGS_BOOST-EXT-UT_RELEASE_LIST} ${CONAN_CXX_FLAGS_BOOST-EXT-UT_RELEASE_LIST}>
                                                                  $<$<CONFIG:RelWithDebInfo>:${CONAN_C_FLAGS_BOOST-EXT-UT_RELWITHDEBINFO_LIST} ${CONAN_CXX_FLAGS_BOOST-EXT-UT_RELWITHDEBINFO_LIST}>
                                                                  $<$<CONFIG:MinSizeRel>:${CONAN_C_FLAGS_BOOST-EXT-UT_MINSIZEREL_LIST} ${CONAN_CXX_FLAGS_BOOST-EXT-UT_MINSIZEREL_LIST}>
                                                                  $<$<CONFIG:Debug>:${CONAN_C_FLAGS_BOOST-EXT-UT_DEBUG_LIST}  ${CONAN_CXX_FLAGS_BOOST-EXT-UT_DEBUG_LIST}>)


    set(_CONAN_PKG_LIBS_EVENT-MANAGER-MODELS_DEPENDENCIES "${CONAN_SYSTEM_LIBS_EVENT-MANAGER-MODELS} ${CONAN_FRAMEWORKS_FOUND_EVENT-MANAGER-MODELS} CONAN_PKG::api-core")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_EVENT-MANAGER-MODELS_DEPENDENCIES "${_CONAN_PKG_LIBS_EVENT-MANAGER-MODELS_DEPENDENCIES}")
    conan_package_library_targets("${CONAN_PKG_LIBS_EVENT-MANAGER-MODELS}" "${CONAN_LIB_DIRS_EVENT-MANAGER-MODELS}"
                                  CONAN_PACKAGE_TARGETS_EVENT-MANAGER-MODELS "${_CONAN_PKG_LIBS_EVENT-MANAGER-MODELS_DEPENDENCIES}"
                                  "" event-manager-models)
    set(_CONAN_PKG_LIBS_EVENT-MANAGER-MODELS_DEPENDENCIES_DEBUG "${CONAN_SYSTEM_LIBS_EVENT-MANAGER-MODELS_DEBUG} ${CONAN_FRAMEWORKS_FOUND_EVENT-MANAGER-MODELS_DEBUG} CONAN_PKG::api-core")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_EVENT-MANAGER-MODELS_DEPENDENCIES_DEBUG "${_CONAN_PKG_LIBS_EVENT-MANAGER-MODELS_DEPENDENCIES_DEBUG}")
    conan_package_library_targets("${CONAN_PKG_LIBS_EVENT-MANAGER-MODELS_DEBUG}" "${CONAN_LIB_DIRS_EVENT-MANAGER-MODELS_DEBUG}"
                                  CONAN_PACKAGE_TARGETS_EVENT-MANAGER-MODELS_DEBUG "${_CONAN_PKG_LIBS_EVENT-MANAGER-MODELS_DEPENDENCIES_DEBUG}"
                                  "debug" event-manager-models)
    set(_CONAN_PKG_LIBS_EVENT-MANAGER-MODELS_DEPENDENCIES_RELEASE "${CONAN_SYSTEM_LIBS_EVENT-MANAGER-MODELS_RELEASE} ${CONAN_FRAMEWORKS_FOUND_EVENT-MANAGER-MODELS_RELEASE} CONAN_PKG::api-core")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_EVENT-MANAGER-MODELS_DEPENDENCIES_RELEASE "${_CONAN_PKG_LIBS_EVENT-MANAGER-MODELS_DEPENDENCIES_RELEASE}")
    conan_package_library_targets("${CONAN_PKG_LIBS_EVENT-MANAGER-MODELS_RELEASE}" "${CONAN_LIB_DIRS_EVENT-MANAGER-MODELS_RELEASE}"
                                  CONAN_PACKAGE_TARGETS_EVENT-MANAGER-MODELS_RELEASE "${_CONAN_PKG_LIBS_EVENT-MANAGER-MODELS_DEPENDENCIES_RELEASE}"
                                  "release" event-manager-models)
    set(_CONAN_PKG_LIBS_EVENT-MANAGER-MODELS_DEPENDENCIES_RELWITHDEBINFO "${CONAN_SYSTEM_LIBS_EVENT-MANAGER-MODELS_RELWITHDEBINFO} ${CONAN_FRAMEWORKS_FOUND_EVENT-MANAGER-MODELS_RELWITHDEBINFO} CONAN_PKG::api-core")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_EVENT-MANAGER-MODELS_DEPENDENCIES_RELWITHDEBINFO "${_CONAN_PKG_LIBS_EVENT-MANAGER-MODELS_DEPENDENCIES_RELWITHDEBINFO}")
    conan_package_library_targets("${CONAN_PKG_LIBS_EVENT-MANAGER-MODELS_RELWITHDEBINFO}" "${CONAN_LIB_DIRS_EVENT-MANAGER-MODELS_RELWITHDEBINFO}"
                                  CONAN_PACKAGE_TARGETS_EVENT-MANAGER-MODELS_RELWITHDEBINFO "${_CONAN_PKG_LIBS_EVENT-MANAGER-MODELS_DEPENDENCIES_RELWITHDEBINFO}"
                                  "relwithdebinfo" event-manager-models)
    set(_CONAN_PKG_LIBS_EVENT-MANAGER-MODELS_DEPENDENCIES_MINSIZEREL "${CONAN_SYSTEM_LIBS_EVENT-MANAGER-MODELS_MINSIZEREL} ${CONAN_FRAMEWORKS_FOUND_EVENT-MANAGER-MODELS_MINSIZEREL} CONAN_PKG::api-core")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_EVENT-MANAGER-MODELS_DEPENDENCIES_MINSIZEREL "${_CONAN_PKG_LIBS_EVENT-MANAGER-MODELS_DEPENDENCIES_MINSIZEREL}")
    conan_package_library_targets("${CONAN_PKG_LIBS_EVENT-MANAGER-MODELS_MINSIZEREL}" "${CONAN_LIB_DIRS_EVENT-MANAGER-MODELS_MINSIZEREL}"
                                  CONAN_PACKAGE_TARGETS_EVENT-MANAGER-MODELS_MINSIZEREL "${_CONAN_PKG_LIBS_EVENT-MANAGER-MODELS_DEPENDENCIES_MINSIZEREL}"
                                  "minsizerel" event-manager-models)

    add_library(CONAN_PKG::event-manager-models INTERFACE IMPORTED)

    # Property INTERFACE_LINK_FLAGS do not work, necessary to add to INTERFACE_LINK_LIBRARIES
    set_property(TARGET CONAN_PKG::event-manager-models PROPERTY INTERFACE_LINK_LIBRARIES ${CONAN_PACKAGE_TARGETS_EVENT-MANAGER-MODELS} ${_CONAN_PKG_LIBS_EVENT-MANAGER-MODELS_DEPENDENCIES}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_EVENT-MANAGER-MODELS_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_EVENT-MANAGER-MODELS_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_EVENT-MANAGER-MODELS_LIST}>

                                                                 $<$<CONFIG:Release>:${CONAN_PACKAGE_TARGETS_EVENT-MANAGER-MODELS_RELEASE} ${_CONAN_PKG_LIBS_EVENT-MANAGER-MODELS_DEPENDENCIES_RELEASE}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_EVENT-MANAGER-MODELS_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_EVENT-MANAGER-MODELS_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_EVENT-MANAGER-MODELS_RELEASE_LIST}>>

                                                                 $<$<CONFIG:RelWithDebInfo>:${CONAN_PACKAGE_TARGETS_EVENT-MANAGER-MODELS_RELWITHDEBINFO} ${_CONAN_PKG_LIBS_EVENT-MANAGER-MODELS_DEPENDENCIES_RELWITHDEBINFO}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_EVENT-MANAGER-MODELS_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_EVENT-MANAGER-MODELS_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_EVENT-MANAGER-MODELS_RELWITHDEBINFO_LIST}>>

                                                                 $<$<CONFIG:MinSizeRel>:${CONAN_PACKAGE_TARGETS_EVENT-MANAGER-MODELS_MINSIZEREL} ${_CONAN_PKG_LIBS_EVENT-MANAGER-MODELS_DEPENDENCIES_MINSIZEREL}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_EVENT-MANAGER-MODELS_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_EVENT-MANAGER-MODELS_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_EVENT-MANAGER-MODELS_MINSIZEREL_LIST}>>

                                                                 $<$<CONFIG:Debug>:${CONAN_PACKAGE_TARGETS_EVENT-MANAGER-MODELS_DEBUG} ${_CONAN_PKG_LIBS_EVENT-MANAGER-MODELS_DEPENDENCIES_DEBUG}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_EVENT-MANAGER-MODELS_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_EVENT-MANAGER-MODELS_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_EVENT-MANAGER-MODELS_DEBUG_LIST}>>)
    set_property(TARGET CONAN_PKG::event-manager-models PROPERTY INTERFACE_INCLUDE_DIRECTORIES ${CONAN_INCLUDE_DIRS_EVENT-MANAGER-MODELS}
                                                                      $<$<CONFIG:Release>:${CONAN_INCLUDE_DIRS_EVENT-MANAGER-MODELS_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_INCLUDE_DIRS_EVENT-MANAGER-MODELS_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_INCLUDE_DIRS_EVENT-MANAGER-MODELS_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_INCLUDE_DIRS_EVENT-MANAGER-MODELS_DEBUG}>)
    set_property(TARGET CONAN_PKG::event-manager-models PROPERTY INTERFACE_COMPILE_DEFINITIONS ${CONAN_COMPILE_DEFINITIONS_EVENT-MANAGER-MODELS}
                                                                      $<$<CONFIG:Release>:${CONAN_COMPILE_DEFINITIONS_EVENT-MANAGER-MODELS_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_COMPILE_DEFINITIONS_EVENT-MANAGER-MODELS_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_COMPILE_DEFINITIONS_EVENT-MANAGER-MODELS_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_COMPILE_DEFINITIONS_EVENT-MANAGER-MODELS_DEBUG}>)
    set_property(TARGET CONAN_PKG::event-manager-models PROPERTY INTERFACE_COMPILE_OPTIONS ${CONAN_C_FLAGS_EVENT-MANAGER-MODELS_LIST} ${CONAN_CXX_FLAGS_EVENT-MANAGER-MODELS_LIST}
                                                                  $<$<CONFIG:Release>:${CONAN_C_FLAGS_EVENT-MANAGER-MODELS_RELEASE_LIST} ${CONAN_CXX_FLAGS_EVENT-MANAGER-MODELS_RELEASE_LIST}>
                                                                  $<$<CONFIG:RelWithDebInfo>:${CONAN_C_FLAGS_EVENT-MANAGER-MODELS_RELWITHDEBINFO_LIST} ${CONAN_CXX_FLAGS_EVENT-MANAGER-MODELS_RELWITHDEBINFO_LIST}>
                                                                  $<$<CONFIG:MinSizeRel>:${CONAN_C_FLAGS_EVENT-MANAGER-MODELS_MINSIZEREL_LIST} ${CONAN_CXX_FLAGS_EVENT-MANAGER-MODELS_MINSIZEREL_LIST}>
                                                                  $<$<CONFIG:Debug>:${CONAN_C_FLAGS_EVENT-MANAGER-MODELS_DEBUG_LIST}  ${CONAN_CXX_FLAGS_EVENT-MANAGER-MODELS_DEBUG_LIST}>)


    set(_CONAN_PKG_LIBS_MONGODB-OBSPHER_DEPENDENCIES "${CONAN_SYSTEM_LIBS_MONGODB-OBSPHER} ${CONAN_FRAMEWORKS_FOUND_MONGODB-OBSPHER} CONAN_PKG::database-mongodb")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_MONGODB-OBSPHER_DEPENDENCIES "${_CONAN_PKG_LIBS_MONGODB-OBSPHER_DEPENDENCIES}")
    conan_package_library_targets("${CONAN_PKG_LIBS_MONGODB-OBSPHER}" "${CONAN_LIB_DIRS_MONGODB-OBSPHER}"
                                  CONAN_PACKAGE_TARGETS_MONGODB-OBSPHER "${_CONAN_PKG_LIBS_MONGODB-OBSPHER_DEPENDENCIES}"
                                  "" mongodb-obspher)
    set(_CONAN_PKG_LIBS_MONGODB-OBSPHER_DEPENDENCIES_DEBUG "${CONAN_SYSTEM_LIBS_MONGODB-OBSPHER_DEBUG} ${CONAN_FRAMEWORKS_FOUND_MONGODB-OBSPHER_DEBUG} CONAN_PKG::database-mongodb")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_MONGODB-OBSPHER_DEPENDENCIES_DEBUG "${_CONAN_PKG_LIBS_MONGODB-OBSPHER_DEPENDENCIES_DEBUG}")
    conan_package_library_targets("${CONAN_PKG_LIBS_MONGODB-OBSPHER_DEBUG}" "${CONAN_LIB_DIRS_MONGODB-OBSPHER_DEBUG}"
                                  CONAN_PACKAGE_TARGETS_MONGODB-OBSPHER_DEBUG "${_CONAN_PKG_LIBS_MONGODB-OBSPHER_DEPENDENCIES_DEBUG}"
                                  "debug" mongodb-obspher)
    set(_CONAN_PKG_LIBS_MONGODB-OBSPHER_DEPENDENCIES_RELEASE "${CONAN_SYSTEM_LIBS_MONGODB-OBSPHER_RELEASE} ${CONAN_FRAMEWORKS_FOUND_MONGODB-OBSPHER_RELEASE} CONAN_PKG::database-mongodb")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_MONGODB-OBSPHER_DEPENDENCIES_RELEASE "${_CONAN_PKG_LIBS_MONGODB-OBSPHER_DEPENDENCIES_RELEASE}")
    conan_package_library_targets("${CONAN_PKG_LIBS_MONGODB-OBSPHER_RELEASE}" "${CONAN_LIB_DIRS_MONGODB-OBSPHER_RELEASE}"
                                  CONAN_PACKAGE_TARGETS_MONGODB-OBSPHER_RELEASE "${_CONAN_PKG_LIBS_MONGODB-OBSPHER_DEPENDENCIES_RELEASE}"
                                  "release" mongodb-obspher)
    set(_CONAN_PKG_LIBS_MONGODB-OBSPHER_DEPENDENCIES_RELWITHDEBINFO "${CONAN_SYSTEM_LIBS_MONGODB-OBSPHER_RELWITHDEBINFO} ${CONAN_FRAMEWORKS_FOUND_MONGODB-OBSPHER_RELWITHDEBINFO} CONAN_PKG::database-mongodb")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_MONGODB-OBSPHER_DEPENDENCIES_RELWITHDEBINFO "${_CONAN_PKG_LIBS_MONGODB-OBSPHER_DEPENDENCIES_RELWITHDEBINFO}")
    conan_package_library_targets("${CONAN_PKG_LIBS_MONGODB-OBSPHER_RELWITHDEBINFO}" "${CONAN_LIB_DIRS_MONGODB-OBSPHER_RELWITHDEBINFO}"
                                  CONAN_PACKAGE_TARGETS_MONGODB-OBSPHER_RELWITHDEBINFO "${_CONAN_PKG_LIBS_MONGODB-OBSPHER_DEPENDENCIES_RELWITHDEBINFO}"
                                  "relwithdebinfo" mongodb-obspher)
    set(_CONAN_PKG_LIBS_MONGODB-OBSPHER_DEPENDENCIES_MINSIZEREL "${CONAN_SYSTEM_LIBS_MONGODB-OBSPHER_MINSIZEREL} ${CONAN_FRAMEWORKS_FOUND_MONGODB-OBSPHER_MINSIZEREL} CONAN_PKG::database-mongodb")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_MONGODB-OBSPHER_DEPENDENCIES_MINSIZEREL "${_CONAN_PKG_LIBS_MONGODB-OBSPHER_DEPENDENCIES_MINSIZEREL}")
    conan_package_library_targets("${CONAN_PKG_LIBS_MONGODB-OBSPHER_MINSIZEREL}" "${CONAN_LIB_DIRS_MONGODB-OBSPHER_MINSIZEREL}"
                                  CONAN_PACKAGE_TARGETS_MONGODB-OBSPHER_MINSIZEREL "${_CONAN_PKG_LIBS_MONGODB-OBSPHER_DEPENDENCIES_MINSIZEREL}"
                                  "minsizerel" mongodb-obspher)

    add_library(CONAN_PKG::mongodb-obspher INTERFACE IMPORTED)

    # Property INTERFACE_LINK_FLAGS do not work, necessary to add to INTERFACE_LINK_LIBRARIES
    set_property(TARGET CONAN_PKG::mongodb-obspher PROPERTY INTERFACE_LINK_LIBRARIES ${CONAN_PACKAGE_TARGETS_MONGODB-OBSPHER} ${_CONAN_PKG_LIBS_MONGODB-OBSPHER_DEPENDENCIES}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MONGODB-OBSPHER_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MONGODB-OBSPHER_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_MONGODB-OBSPHER_LIST}>

                                                                 $<$<CONFIG:Release>:${CONAN_PACKAGE_TARGETS_MONGODB-OBSPHER_RELEASE} ${_CONAN_PKG_LIBS_MONGODB-OBSPHER_DEPENDENCIES_RELEASE}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MONGODB-OBSPHER_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MONGODB-OBSPHER_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_MONGODB-OBSPHER_RELEASE_LIST}>>

                                                                 $<$<CONFIG:RelWithDebInfo>:${CONAN_PACKAGE_TARGETS_MONGODB-OBSPHER_RELWITHDEBINFO} ${_CONAN_PKG_LIBS_MONGODB-OBSPHER_DEPENDENCIES_RELWITHDEBINFO}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MONGODB-OBSPHER_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MONGODB-OBSPHER_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_MONGODB-OBSPHER_RELWITHDEBINFO_LIST}>>

                                                                 $<$<CONFIG:MinSizeRel>:${CONAN_PACKAGE_TARGETS_MONGODB-OBSPHER_MINSIZEREL} ${_CONAN_PKG_LIBS_MONGODB-OBSPHER_DEPENDENCIES_MINSIZEREL}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MONGODB-OBSPHER_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MONGODB-OBSPHER_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_MONGODB-OBSPHER_MINSIZEREL_LIST}>>

                                                                 $<$<CONFIG:Debug>:${CONAN_PACKAGE_TARGETS_MONGODB-OBSPHER_DEBUG} ${_CONAN_PKG_LIBS_MONGODB-OBSPHER_DEPENDENCIES_DEBUG}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MONGODB-OBSPHER_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MONGODB-OBSPHER_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_MONGODB-OBSPHER_DEBUG_LIST}>>)
    set_property(TARGET CONAN_PKG::mongodb-obspher PROPERTY INTERFACE_INCLUDE_DIRECTORIES ${CONAN_INCLUDE_DIRS_MONGODB-OBSPHER}
                                                                      $<$<CONFIG:Release>:${CONAN_INCLUDE_DIRS_MONGODB-OBSPHER_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_INCLUDE_DIRS_MONGODB-OBSPHER_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_INCLUDE_DIRS_MONGODB-OBSPHER_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_INCLUDE_DIRS_MONGODB-OBSPHER_DEBUG}>)
    set_property(TARGET CONAN_PKG::mongodb-obspher PROPERTY INTERFACE_COMPILE_DEFINITIONS ${CONAN_COMPILE_DEFINITIONS_MONGODB-OBSPHER}
                                                                      $<$<CONFIG:Release>:${CONAN_COMPILE_DEFINITIONS_MONGODB-OBSPHER_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_COMPILE_DEFINITIONS_MONGODB-OBSPHER_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_COMPILE_DEFINITIONS_MONGODB-OBSPHER_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_COMPILE_DEFINITIONS_MONGODB-OBSPHER_DEBUG}>)
    set_property(TARGET CONAN_PKG::mongodb-obspher PROPERTY INTERFACE_COMPILE_OPTIONS ${CONAN_C_FLAGS_MONGODB-OBSPHER_LIST} ${CONAN_CXX_FLAGS_MONGODB-OBSPHER_LIST}
                                                                  $<$<CONFIG:Release>:${CONAN_C_FLAGS_MONGODB-OBSPHER_RELEASE_LIST} ${CONAN_CXX_FLAGS_MONGODB-OBSPHER_RELEASE_LIST}>
                                                                  $<$<CONFIG:RelWithDebInfo>:${CONAN_C_FLAGS_MONGODB-OBSPHER_RELWITHDEBINFO_LIST} ${CONAN_CXX_FLAGS_MONGODB-OBSPHER_RELWITHDEBINFO_LIST}>
                                                                  $<$<CONFIG:MinSizeRel>:${CONAN_C_FLAGS_MONGODB-OBSPHER_MINSIZEREL_LIST} ${CONAN_CXX_FLAGS_MONGODB-OBSPHER_MINSIZEREL_LIST}>
                                                                  $<$<CONFIG:Debug>:${CONAN_C_FLAGS_MONGODB-OBSPHER_DEBUG_LIST}  ${CONAN_CXX_FLAGS_MONGODB-OBSPHER_DEBUG_LIST}>)


    set(_CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE_DEPENDENCIES "${CONAN_SYSTEM_LIBS_MUTEX-MANAGER-MODULE} ${CONAN_FRAMEWORKS_FOUND_MUTEX-MANAGER-MODULE} CONAN_PKG::mysql-obspher CONAN_PKG::database-sql CONAN_PKG::hours-manager-module")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE_DEPENDENCIES "${_CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE_DEPENDENCIES}")
    conan_package_library_targets("${CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE}" "${CONAN_LIB_DIRS_MUTEX-MANAGER-MODULE}"
                                  CONAN_PACKAGE_TARGETS_MUTEX-MANAGER-MODULE "${_CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE_DEPENDENCIES}"
                                  "" mutex-manager-module)
    set(_CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE_DEPENDENCIES_DEBUG "${CONAN_SYSTEM_LIBS_MUTEX-MANAGER-MODULE_DEBUG} ${CONAN_FRAMEWORKS_FOUND_MUTEX-MANAGER-MODULE_DEBUG} CONAN_PKG::mysql-obspher CONAN_PKG::database-sql CONAN_PKG::hours-manager-module")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE_DEPENDENCIES_DEBUG "${_CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE_DEPENDENCIES_DEBUG}")
    conan_package_library_targets("${CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE_DEBUG}" "${CONAN_LIB_DIRS_MUTEX-MANAGER-MODULE_DEBUG}"
                                  CONAN_PACKAGE_TARGETS_MUTEX-MANAGER-MODULE_DEBUG "${_CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE_DEPENDENCIES_DEBUG}"
                                  "debug" mutex-manager-module)
    set(_CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE_DEPENDENCIES_RELEASE "${CONAN_SYSTEM_LIBS_MUTEX-MANAGER-MODULE_RELEASE} ${CONAN_FRAMEWORKS_FOUND_MUTEX-MANAGER-MODULE_RELEASE} CONAN_PKG::mysql-obspher CONAN_PKG::database-sql CONAN_PKG::hours-manager-module")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE_DEPENDENCIES_RELEASE "${_CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE_DEPENDENCIES_RELEASE}")
    conan_package_library_targets("${CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE_RELEASE}" "${CONAN_LIB_DIRS_MUTEX-MANAGER-MODULE_RELEASE}"
                                  CONAN_PACKAGE_TARGETS_MUTEX-MANAGER-MODULE_RELEASE "${_CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE_DEPENDENCIES_RELEASE}"
                                  "release" mutex-manager-module)
    set(_CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE_DEPENDENCIES_RELWITHDEBINFO "${CONAN_SYSTEM_LIBS_MUTEX-MANAGER-MODULE_RELWITHDEBINFO} ${CONAN_FRAMEWORKS_FOUND_MUTEX-MANAGER-MODULE_RELWITHDEBINFO} CONAN_PKG::mysql-obspher CONAN_PKG::database-sql CONAN_PKG::hours-manager-module")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE_DEPENDENCIES_RELWITHDEBINFO "${_CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE_DEPENDENCIES_RELWITHDEBINFO}")
    conan_package_library_targets("${CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE_RELWITHDEBINFO}" "${CONAN_LIB_DIRS_MUTEX-MANAGER-MODULE_RELWITHDEBINFO}"
                                  CONAN_PACKAGE_TARGETS_MUTEX-MANAGER-MODULE_RELWITHDEBINFO "${_CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE_DEPENDENCIES_RELWITHDEBINFO}"
                                  "relwithdebinfo" mutex-manager-module)
    set(_CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE_DEPENDENCIES_MINSIZEREL "${CONAN_SYSTEM_LIBS_MUTEX-MANAGER-MODULE_MINSIZEREL} ${CONAN_FRAMEWORKS_FOUND_MUTEX-MANAGER-MODULE_MINSIZEREL} CONAN_PKG::mysql-obspher CONAN_PKG::database-sql CONAN_PKG::hours-manager-module")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE_DEPENDENCIES_MINSIZEREL "${_CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE_DEPENDENCIES_MINSIZEREL}")
    conan_package_library_targets("${CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE_MINSIZEREL}" "${CONAN_LIB_DIRS_MUTEX-MANAGER-MODULE_MINSIZEREL}"
                                  CONAN_PACKAGE_TARGETS_MUTEX-MANAGER-MODULE_MINSIZEREL "${_CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE_DEPENDENCIES_MINSIZEREL}"
                                  "minsizerel" mutex-manager-module)

    add_library(CONAN_PKG::mutex-manager-module INTERFACE IMPORTED)

    # Property INTERFACE_LINK_FLAGS do not work, necessary to add to INTERFACE_LINK_LIBRARIES
    set_property(TARGET CONAN_PKG::mutex-manager-module PROPERTY INTERFACE_LINK_LIBRARIES ${CONAN_PACKAGE_TARGETS_MUTEX-MANAGER-MODULE} ${_CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE_DEPENDENCIES}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MUTEX-MANAGER-MODULE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MUTEX-MANAGER-MODULE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_MUTEX-MANAGER-MODULE_LIST}>

                                                                 $<$<CONFIG:Release>:${CONAN_PACKAGE_TARGETS_MUTEX-MANAGER-MODULE_RELEASE} ${_CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE_DEPENDENCIES_RELEASE}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MUTEX-MANAGER-MODULE_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MUTEX-MANAGER-MODULE_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_MUTEX-MANAGER-MODULE_RELEASE_LIST}>>

                                                                 $<$<CONFIG:RelWithDebInfo>:${CONAN_PACKAGE_TARGETS_MUTEX-MANAGER-MODULE_RELWITHDEBINFO} ${_CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE_DEPENDENCIES_RELWITHDEBINFO}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MUTEX-MANAGER-MODULE_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MUTEX-MANAGER-MODULE_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_MUTEX-MANAGER-MODULE_RELWITHDEBINFO_LIST}>>

                                                                 $<$<CONFIG:MinSizeRel>:${CONAN_PACKAGE_TARGETS_MUTEX-MANAGER-MODULE_MINSIZEREL} ${_CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE_DEPENDENCIES_MINSIZEREL}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MUTEX-MANAGER-MODULE_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MUTEX-MANAGER-MODULE_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_MUTEX-MANAGER-MODULE_MINSIZEREL_LIST}>>

                                                                 $<$<CONFIG:Debug>:${CONAN_PACKAGE_TARGETS_MUTEX-MANAGER-MODULE_DEBUG} ${_CONAN_PKG_LIBS_MUTEX-MANAGER-MODULE_DEPENDENCIES_DEBUG}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MUTEX-MANAGER-MODULE_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MUTEX-MANAGER-MODULE_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_MUTEX-MANAGER-MODULE_DEBUG_LIST}>>)
    set_property(TARGET CONAN_PKG::mutex-manager-module PROPERTY INTERFACE_INCLUDE_DIRECTORIES ${CONAN_INCLUDE_DIRS_MUTEX-MANAGER-MODULE}
                                                                      $<$<CONFIG:Release>:${CONAN_INCLUDE_DIRS_MUTEX-MANAGER-MODULE_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_INCLUDE_DIRS_MUTEX-MANAGER-MODULE_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_INCLUDE_DIRS_MUTEX-MANAGER-MODULE_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_INCLUDE_DIRS_MUTEX-MANAGER-MODULE_DEBUG}>)
    set_property(TARGET CONAN_PKG::mutex-manager-module PROPERTY INTERFACE_COMPILE_DEFINITIONS ${CONAN_COMPILE_DEFINITIONS_MUTEX-MANAGER-MODULE}
                                                                      $<$<CONFIG:Release>:${CONAN_COMPILE_DEFINITIONS_MUTEX-MANAGER-MODULE_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_COMPILE_DEFINITIONS_MUTEX-MANAGER-MODULE_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_COMPILE_DEFINITIONS_MUTEX-MANAGER-MODULE_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_COMPILE_DEFINITIONS_MUTEX-MANAGER-MODULE_DEBUG}>)
    set_property(TARGET CONAN_PKG::mutex-manager-module PROPERTY INTERFACE_COMPILE_OPTIONS ${CONAN_C_FLAGS_MUTEX-MANAGER-MODULE_LIST} ${CONAN_CXX_FLAGS_MUTEX-MANAGER-MODULE_LIST}
                                                                  $<$<CONFIG:Release>:${CONAN_C_FLAGS_MUTEX-MANAGER-MODULE_RELEASE_LIST} ${CONAN_CXX_FLAGS_MUTEX-MANAGER-MODULE_RELEASE_LIST}>
                                                                  $<$<CONFIG:RelWithDebInfo>:${CONAN_C_FLAGS_MUTEX-MANAGER-MODULE_RELWITHDEBINFO_LIST} ${CONAN_CXX_FLAGS_MUTEX-MANAGER-MODULE_RELWITHDEBINFO_LIST}>
                                                                  $<$<CONFIG:MinSizeRel>:${CONAN_C_FLAGS_MUTEX-MANAGER-MODULE_MINSIZEREL_LIST} ${CONAN_CXX_FLAGS_MUTEX-MANAGER-MODULE_MINSIZEREL_LIST}>
                                                                  $<$<CONFIG:Debug>:${CONAN_C_FLAGS_MUTEX-MANAGER-MODULE_DEBUG_LIST}  ${CONAN_CXX_FLAGS_MUTEX-MANAGER-MODULE_DEBUG_LIST}>)


    set(_CONAN_PKG_LIBS_API-CORE_DEPENDENCIES "${CONAN_SYSTEM_LIBS_API-CORE} ${CONAN_FRAMEWORKS_FOUND_API-CORE} CONAN_PKG::rapidjson CONAN_PKG::boost")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_API-CORE_DEPENDENCIES "${_CONAN_PKG_LIBS_API-CORE_DEPENDENCIES}")
    conan_package_library_targets("${CONAN_PKG_LIBS_API-CORE}" "${CONAN_LIB_DIRS_API-CORE}"
                                  CONAN_PACKAGE_TARGETS_API-CORE "${_CONAN_PKG_LIBS_API-CORE_DEPENDENCIES}"
                                  "" api-core)
    set(_CONAN_PKG_LIBS_API-CORE_DEPENDENCIES_DEBUG "${CONAN_SYSTEM_LIBS_API-CORE_DEBUG} ${CONAN_FRAMEWORKS_FOUND_API-CORE_DEBUG} CONAN_PKG::rapidjson CONAN_PKG::boost")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_API-CORE_DEPENDENCIES_DEBUG "${_CONAN_PKG_LIBS_API-CORE_DEPENDENCIES_DEBUG}")
    conan_package_library_targets("${CONAN_PKG_LIBS_API-CORE_DEBUG}" "${CONAN_LIB_DIRS_API-CORE_DEBUG}"
                                  CONAN_PACKAGE_TARGETS_API-CORE_DEBUG "${_CONAN_PKG_LIBS_API-CORE_DEPENDENCIES_DEBUG}"
                                  "debug" api-core)
    set(_CONAN_PKG_LIBS_API-CORE_DEPENDENCIES_RELEASE "${CONAN_SYSTEM_LIBS_API-CORE_RELEASE} ${CONAN_FRAMEWORKS_FOUND_API-CORE_RELEASE} CONAN_PKG::rapidjson CONAN_PKG::boost")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_API-CORE_DEPENDENCIES_RELEASE "${_CONAN_PKG_LIBS_API-CORE_DEPENDENCIES_RELEASE}")
    conan_package_library_targets("${CONAN_PKG_LIBS_API-CORE_RELEASE}" "${CONAN_LIB_DIRS_API-CORE_RELEASE}"
                                  CONAN_PACKAGE_TARGETS_API-CORE_RELEASE "${_CONAN_PKG_LIBS_API-CORE_DEPENDENCIES_RELEASE}"
                                  "release" api-core)
    set(_CONAN_PKG_LIBS_API-CORE_DEPENDENCIES_RELWITHDEBINFO "${CONAN_SYSTEM_LIBS_API-CORE_RELWITHDEBINFO} ${CONAN_FRAMEWORKS_FOUND_API-CORE_RELWITHDEBINFO} CONAN_PKG::rapidjson CONAN_PKG::boost")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_API-CORE_DEPENDENCIES_RELWITHDEBINFO "${_CONAN_PKG_LIBS_API-CORE_DEPENDENCIES_RELWITHDEBINFO}")
    conan_package_library_targets("${CONAN_PKG_LIBS_API-CORE_RELWITHDEBINFO}" "${CONAN_LIB_DIRS_API-CORE_RELWITHDEBINFO}"
                                  CONAN_PACKAGE_TARGETS_API-CORE_RELWITHDEBINFO "${_CONAN_PKG_LIBS_API-CORE_DEPENDENCIES_RELWITHDEBINFO}"
                                  "relwithdebinfo" api-core)
    set(_CONAN_PKG_LIBS_API-CORE_DEPENDENCIES_MINSIZEREL "${CONAN_SYSTEM_LIBS_API-CORE_MINSIZEREL} ${CONAN_FRAMEWORKS_FOUND_API-CORE_MINSIZEREL} CONAN_PKG::rapidjson CONAN_PKG::boost")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_API-CORE_DEPENDENCIES_MINSIZEREL "${_CONAN_PKG_LIBS_API-CORE_DEPENDENCIES_MINSIZEREL}")
    conan_package_library_targets("${CONAN_PKG_LIBS_API-CORE_MINSIZEREL}" "${CONAN_LIB_DIRS_API-CORE_MINSIZEREL}"
                                  CONAN_PACKAGE_TARGETS_API-CORE_MINSIZEREL "${_CONAN_PKG_LIBS_API-CORE_DEPENDENCIES_MINSIZEREL}"
                                  "minsizerel" api-core)

    add_library(CONAN_PKG::api-core INTERFACE IMPORTED)

    # Property INTERFACE_LINK_FLAGS do not work, necessary to add to INTERFACE_LINK_LIBRARIES
    set_property(TARGET CONAN_PKG::api-core PROPERTY INTERFACE_LINK_LIBRARIES ${CONAN_PACKAGE_TARGETS_API-CORE} ${_CONAN_PKG_LIBS_API-CORE_DEPENDENCIES}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_API-CORE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_API-CORE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_API-CORE_LIST}>

                                                                 $<$<CONFIG:Release>:${CONAN_PACKAGE_TARGETS_API-CORE_RELEASE} ${_CONAN_PKG_LIBS_API-CORE_DEPENDENCIES_RELEASE}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_API-CORE_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_API-CORE_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_API-CORE_RELEASE_LIST}>>

                                                                 $<$<CONFIG:RelWithDebInfo>:${CONAN_PACKAGE_TARGETS_API-CORE_RELWITHDEBINFO} ${_CONAN_PKG_LIBS_API-CORE_DEPENDENCIES_RELWITHDEBINFO}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_API-CORE_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_API-CORE_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_API-CORE_RELWITHDEBINFO_LIST}>>

                                                                 $<$<CONFIG:MinSizeRel>:${CONAN_PACKAGE_TARGETS_API-CORE_MINSIZEREL} ${_CONAN_PKG_LIBS_API-CORE_DEPENDENCIES_MINSIZEREL}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_API-CORE_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_API-CORE_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_API-CORE_MINSIZEREL_LIST}>>

                                                                 $<$<CONFIG:Debug>:${CONAN_PACKAGE_TARGETS_API-CORE_DEBUG} ${_CONAN_PKG_LIBS_API-CORE_DEPENDENCIES_DEBUG}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_API-CORE_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_API-CORE_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_API-CORE_DEBUG_LIST}>>)
    set_property(TARGET CONAN_PKG::api-core PROPERTY INTERFACE_INCLUDE_DIRECTORIES ${CONAN_INCLUDE_DIRS_API-CORE}
                                                                      $<$<CONFIG:Release>:${CONAN_INCLUDE_DIRS_API-CORE_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_INCLUDE_DIRS_API-CORE_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_INCLUDE_DIRS_API-CORE_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_INCLUDE_DIRS_API-CORE_DEBUG}>)
    set_property(TARGET CONAN_PKG::api-core PROPERTY INTERFACE_COMPILE_DEFINITIONS ${CONAN_COMPILE_DEFINITIONS_API-CORE}
                                                                      $<$<CONFIG:Release>:${CONAN_COMPILE_DEFINITIONS_API-CORE_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_COMPILE_DEFINITIONS_API-CORE_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_COMPILE_DEFINITIONS_API-CORE_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_COMPILE_DEFINITIONS_API-CORE_DEBUG}>)
    set_property(TARGET CONAN_PKG::api-core PROPERTY INTERFACE_COMPILE_OPTIONS ${CONAN_C_FLAGS_API-CORE_LIST} ${CONAN_CXX_FLAGS_API-CORE_LIST}
                                                                  $<$<CONFIG:Release>:${CONAN_C_FLAGS_API-CORE_RELEASE_LIST} ${CONAN_CXX_FLAGS_API-CORE_RELEASE_LIST}>
                                                                  $<$<CONFIG:RelWithDebInfo>:${CONAN_C_FLAGS_API-CORE_RELWITHDEBINFO_LIST} ${CONAN_CXX_FLAGS_API-CORE_RELWITHDEBINFO_LIST}>
                                                                  $<$<CONFIG:MinSizeRel>:${CONAN_C_FLAGS_API-CORE_MINSIZEREL_LIST} ${CONAN_CXX_FLAGS_API-CORE_MINSIZEREL_LIST}>
                                                                  $<$<CONFIG:Debug>:${CONAN_C_FLAGS_API-CORE_DEBUG_LIST}  ${CONAN_CXX_FLAGS_API-CORE_DEBUG_LIST}>)


    set(_CONAN_PKG_LIBS_DATABASE-MONGODB_DEPENDENCIES "${CONAN_SYSTEM_LIBS_DATABASE-MONGODB} ${CONAN_FRAMEWORKS_FOUND_DATABASE-MONGODB} CONAN_PKG::mongo-c-driver CONAN_PKG::boost CONAN_PKG::date CONAN_PKG::icu CONAN_PKG::snappy")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_DATABASE-MONGODB_DEPENDENCIES "${_CONAN_PKG_LIBS_DATABASE-MONGODB_DEPENDENCIES}")
    conan_package_library_targets("${CONAN_PKG_LIBS_DATABASE-MONGODB}" "${CONAN_LIB_DIRS_DATABASE-MONGODB}"
                                  CONAN_PACKAGE_TARGETS_DATABASE-MONGODB "${_CONAN_PKG_LIBS_DATABASE-MONGODB_DEPENDENCIES}"
                                  "" database-mongodb)
    set(_CONAN_PKG_LIBS_DATABASE-MONGODB_DEPENDENCIES_DEBUG "${CONAN_SYSTEM_LIBS_DATABASE-MONGODB_DEBUG} ${CONAN_FRAMEWORKS_FOUND_DATABASE-MONGODB_DEBUG} CONAN_PKG::mongo-c-driver CONAN_PKG::boost CONAN_PKG::date CONAN_PKG::icu CONAN_PKG::snappy")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_DATABASE-MONGODB_DEPENDENCIES_DEBUG "${_CONAN_PKG_LIBS_DATABASE-MONGODB_DEPENDENCIES_DEBUG}")
    conan_package_library_targets("${CONAN_PKG_LIBS_DATABASE-MONGODB_DEBUG}" "${CONAN_LIB_DIRS_DATABASE-MONGODB_DEBUG}"
                                  CONAN_PACKAGE_TARGETS_DATABASE-MONGODB_DEBUG "${_CONAN_PKG_LIBS_DATABASE-MONGODB_DEPENDENCIES_DEBUG}"
                                  "debug" database-mongodb)
    set(_CONAN_PKG_LIBS_DATABASE-MONGODB_DEPENDENCIES_RELEASE "${CONAN_SYSTEM_LIBS_DATABASE-MONGODB_RELEASE} ${CONAN_FRAMEWORKS_FOUND_DATABASE-MONGODB_RELEASE} CONAN_PKG::mongo-c-driver CONAN_PKG::boost CONAN_PKG::date CONAN_PKG::icu CONAN_PKG::snappy")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_DATABASE-MONGODB_DEPENDENCIES_RELEASE "${_CONAN_PKG_LIBS_DATABASE-MONGODB_DEPENDENCIES_RELEASE}")
    conan_package_library_targets("${CONAN_PKG_LIBS_DATABASE-MONGODB_RELEASE}" "${CONAN_LIB_DIRS_DATABASE-MONGODB_RELEASE}"
                                  CONAN_PACKAGE_TARGETS_DATABASE-MONGODB_RELEASE "${_CONAN_PKG_LIBS_DATABASE-MONGODB_DEPENDENCIES_RELEASE}"
                                  "release" database-mongodb)
    set(_CONAN_PKG_LIBS_DATABASE-MONGODB_DEPENDENCIES_RELWITHDEBINFO "${CONAN_SYSTEM_LIBS_DATABASE-MONGODB_RELWITHDEBINFO} ${CONAN_FRAMEWORKS_FOUND_DATABASE-MONGODB_RELWITHDEBINFO} CONAN_PKG::mongo-c-driver CONAN_PKG::boost CONAN_PKG::date CONAN_PKG::icu CONAN_PKG::snappy")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_DATABASE-MONGODB_DEPENDENCIES_RELWITHDEBINFO "${_CONAN_PKG_LIBS_DATABASE-MONGODB_DEPENDENCIES_RELWITHDEBINFO}")
    conan_package_library_targets("${CONAN_PKG_LIBS_DATABASE-MONGODB_RELWITHDEBINFO}" "${CONAN_LIB_DIRS_DATABASE-MONGODB_RELWITHDEBINFO}"
                                  CONAN_PACKAGE_TARGETS_DATABASE-MONGODB_RELWITHDEBINFO "${_CONAN_PKG_LIBS_DATABASE-MONGODB_DEPENDENCIES_RELWITHDEBINFO}"
                                  "relwithdebinfo" database-mongodb)
    set(_CONAN_PKG_LIBS_DATABASE-MONGODB_DEPENDENCIES_MINSIZEREL "${CONAN_SYSTEM_LIBS_DATABASE-MONGODB_MINSIZEREL} ${CONAN_FRAMEWORKS_FOUND_DATABASE-MONGODB_MINSIZEREL} CONAN_PKG::mongo-c-driver CONAN_PKG::boost CONAN_PKG::date CONAN_PKG::icu CONAN_PKG::snappy")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_DATABASE-MONGODB_DEPENDENCIES_MINSIZEREL "${_CONAN_PKG_LIBS_DATABASE-MONGODB_DEPENDENCIES_MINSIZEREL}")
    conan_package_library_targets("${CONAN_PKG_LIBS_DATABASE-MONGODB_MINSIZEREL}" "${CONAN_LIB_DIRS_DATABASE-MONGODB_MINSIZEREL}"
                                  CONAN_PACKAGE_TARGETS_DATABASE-MONGODB_MINSIZEREL "${_CONAN_PKG_LIBS_DATABASE-MONGODB_DEPENDENCIES_MINSIZEREL}"
                                  "minsizerel" database-mongodb)

    add_library(CONAN_PKG::database-mongodb INTERFACE IMPORTED)

    # Property INTERFACE_LINK_FLAGS do not work, necessary to add to INTERFACE_LINK_LIBRARIES
    set_property(TARGET CONAN_PKG::database-mongodb PROPERTY INTERFACE_LINK_LIBRARIES ${CONAN_PACKAGE_TARGETS_DATABASE-MONGODB} ${_CONAN_PKG_LIBS_DATABASE-MONGODB_DEPENDENCIES}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_DATABASE-MONGODB_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_DATABASE-MONGODB_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_DATABASE-MONGODB_LIST}>

                                                                 $<$<CONFIG:Release>:${CONAN_PACKAGE_TARGETS_DATABASE-MONGODB_RELEASE} ${_CONAN_PKG_LIBS_DATABASE-MONGODB_DEPENDENCIES_RELEASE}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_DATABASE-MONGODB_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_DATABASE-MONGODB_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_DATABASE-MONGODB_RELEASE_LIST}>>

                                                                 $<$<CONFIG:RelWithDebInfo>:${CONAN_PACKAGE_TARGETS_DATABASE-MONGODB_RELWITHDEBINFO} ${_CONAN_PKG_LIBS_DATABASE-MONGODB_DEPENDENCIES_RELWITHDEBINFO}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_DATABASE-MONGODB_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_DATABASE-MONGODB_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_DATABASE-MONGODB_RELWITHDEBINFO_LIST}>>

                                                                 $<$<CONFIG:MinSizeRel>:${CONAN_PACKAGE_TARGETS_DATABASE-MONGODB_MINSIZEREL} ${_CONAN_PKG_LIBS_DATABASE-MONGODB_DEPENDENCIES_MINSIZEREL}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_DATABASE-MONGODB_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_DATABASE-MONGODB_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_DATABASE-MONGODB_MINSIZEREL_LIST}>>

                                                                 $<$<CONFIG:Debug>:${CONAN_PACKAGE_TARGETS_DATABASE-MONGODB_DEBUG} ${_CONAN_PKG_LIBS_DATABASE-MONGODB_DEPENDENCIES_DEBUG}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_DATABASE-MONGODB_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_DATABASE-MONGODB_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_DATABASE-MONGODB_DEBUG_LIST}>>)
    set_property(TARGET CONAN_PKG::database-mongodb PROPERTY INTERFACE_INCLUDE_DIRECTORIES ${CONAN_INCLUDE_DIRS_DATABASE-MONGODB}
                                                                      $<$<CONFIG:Release>:${CONAN_INCLUDE_DIRS_DATABASE-MONGODB_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_INCLUDE_DIRS_DATABASE-MONGODB_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_INCLUDE_DIRS_DATABASE-MONGODB_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_INCLUDE_DIRS_DATABASE-MONGODB_DEBUG}>)
    set_property(TARGET CONAN_PKG::database-mongodb PROPERTY INTERFACE_COMPILE_DEFINITIONS ${CONAN_COMPILE_DEFINITIONS_DATABASE-MONGODB}
                                                                      $<$<CONFIG:Release>:${CONAN_COMPILE_DEFINITIONS_DATABASE-MONGODB_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_COMPILE_DEFINITIONS_DATABASE-MONGODB_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_COMPILE_DEFINITIONS_DATABASE-MONGODB_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_COMPILE_DEFINITIONS_DATABASE-MONGODB_DEBUG}>)
    set_property(TARGET CONAN_PKG::database-mongodb PROPERTY INTERFACE_COMPILE_OPTIONS ${CONAN_C_FLAGS_DATABASE-MONGODB_LIST} ${CONAN_CXX_FLAGS_DATABASE-MONGODB_LIST}
                                                                  $<$<CONFIG:Release>:${CONAN_C_FLAGS_DATABASE-MONGODB_RELEASE_LIST} ${CONAN_CXX_FLAGS_DATABASE-MONGODB_RELEASE_LIST}>
                                                                  $<$<CONFIG:RelWithDebInfo>:${CONAN_C_FLAGS_DATABASE-MONGODB_RELWITHDEBINFO_LIST} ${CONAN_CXX_FLAGS_DATABASE-MONGODB_RELWITHDEBINFO_LIST}>
                                                                  $<$<CONFIG:MinSizeRel>:${CONAN_C_FLAGS_DATABASE-MONGODB_MINSIZEREL_LIST} ${CONAN_CXX_FLAGS_DATABASE-MONGODB_MINSIZEREL_LIST}>
                                                                  $<$<CONFIG:Debug>:${CONAN_C_FLAGS_DATABASE-MONGODB_DEBUG_LIST}  ${CONAN_CXX_FLAGS_DATABASE-MONGODB_DEBUG_LIST}>)


    set(_CONAN_PKG_LIBS_HOURS-MANAGER-MODULE_DEPENDENCIES "${CONAN_SYSTEM_LIBS_HOURS-MANAGER-MODULE} ${CONAN_FRAMEWORKS_FOUND_HOURS-MANAGER-MODULE} CONAN_PKG::mysql-obspher CONAN_PKG::database-sql CONAN_PKG::date")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_HOURS-MANAGER-MODULE_DEPENDENCIES "${_CONAN_PKG_LIBS_HOURS-MANAGER-MODULE_DEPENDENCIES}")
    conan_package_library_targets("${CONAN_PKG_LIBS_HOURS-MANAGER-MODULE}" "${CONAN_LIB_DIRS_HOURS-MANAGER-MODULE}"
                                  CONAN_PACKAGE_TARGETS_HOURS-MANAGER-MODULE "${_CONAN_PKG_LIBS_HOURS-MANAGER-MODULE_DEPENDENCIES}"
                                  "" hours-manager-module)
    set(_CONAN_PKG_LIBS_HOURS-MANAGER-MODULE_DEPENDENCIES_DEBUG "${CONAN_SYSTEM_LIBS_HOURS-MANAGER-MODULE_DEBUG} ${CONAN_FRAMEWORKS_FOUND_HOURS-MANAGER-MODULE_DEBUG} CONAN_PKG::mysql-obspher CONAN_PKG::database-sql CONAN_PKG::date")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_HOURS-MANAGER-MODULE_DEPENDENCIES_DEBUG "${_CONAN_PKG_LIBS_HOURS-MANAGER-MODULE_DEPENDENCIES_DEBUG}")
    conan_package_library_targets("${CONAN_PKG_LIBS_HOURS-MANAGER-MODULE_DEBUG}" "${CONAN_LIB_DIRS_HOURS-MANAGER-MODULE_DEBUG}"
                                  CONAN_PACKAGE_TARGETS_HOURS-MANAGER-MODULE_DEBUG "${_CONAN_PKG_LIBS_HOURS-MANAGER-MODULE_DEPENDENCIES_DEBUG}"
                                  "debug" hours-manager-module)
    set(_CONAN_PKG_LIBS_HOURS-MANAGER-MODULE_DEPENDENCIES_RELEASE "${CONAN_SYSTEM_LIBS_HOURS-MANAGER-MODULE_RELEASE} ${CONAN_FRAMEWORKS_FOUND_HOURS-MANAGER-MODULE_RELEASE} CONAN_PKG::mysql-obspher CONAN_PKG::database-sql CONAN_PKG::date")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_HOURS-MANAGER-MODULE_DEPENDENCIES_RELEASE "${_CONAN_PKG_LIBS_HOURS-MANAGER-MODULE_DEPENDENCIES_RELEASE}")
    conan_package_library_targets("${CONAN_PKG_LIBS_HOURS-MANAGER-MODULE_RELEASE}" "${CONAN_LIB_DIRS_HOURS-MANAGER-MODULE_RELEASE}"
                                  CONAN_PACKAGE_TARGETS_HOURS-MANAGER-MODULE_RELEASE "${_CONAN_PKG_LIBS_HOURS-MANAGER-MODULE_DEPENDENCIES_RELEASE}"
                                  "release" hours-manager-module)
    set(_CONAN_PKG_LIBS_HOURS-MANAGER-MODULE_DEPENDENCIES_RELWITHDEBINFO "${CONAN_SYSTEM_LIBS_HOURS-MANAGER-MODULE_RELWITHDEBINFO} ${CONAN_FRAMEWORKS_FOUND_HOURS-MANAGER-MODULE_RELWITHDEBINFO} CONAN_PKG::mysql-obspher CONAN_PKG::database-sql CONAN_PKG::date")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_HOURS-MANAGER-MODULE_DEPENDENCIES_RELWITHDEBINFO "${_CONAN_PKG_LIBS_HOURS-MANAGER-MODULE_DEPENDENCIES_RELWITHDEBINFO}")
    conan_package_library_targets("${CONAN_PKG_LIBS_HOURS-MANAGER-MODULE_RELWITHDEBINFO}" "${CONAN_LIB_DIRS_HOURS-MANAGER-MODULE_RELWITHDEBINFO}"
                                  CONAN_PACKAGE_TARGETS_HOURS-MANAGER-MODULE_RELWITHDEBINFO "${_CONAN_PKG_LIBS_HOURS-MANAGER-MODULE_DEPENDENCIES_RELWITHDEBINFO}"
                                  "relwithdebinfo" hours-manager-module)
    set(_CONAN_PKG_LIBS_HOURS-MANAGER-MODULE_DEPENDENCIES_MINSIZEREL "${CONAN_SYSTEM_LIBS_HOURS-MANAGER-MODULE_MINSIZEREL} ${CONAN_FRAMEWORKS_FOUND_HOURS-MANAGER-MODULE_MINSIZEREL} CONAN_PKG::mysql-obspher CONAN_PKG::database-sql CONAN_PKG::date")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_HOURS-MANAGER-MODULE_DEPENDENCIES_MINSIZEREL "${_CONAN_PKG_LIBS_HOURS-MANAGER-MODULE_DEPENDENCIES_MINSIZEREL}")
    conan_package_library_targets("${CONAN_PKG_LIBS_HOURS-MANAGER-MODULE_MINSIZEREL}" "${CONAN_LIB_DIRS_HOURS-MANAGER-MODULE_MINSIZEREL}"
                                  CONAN_PACKAGE_TARGETS_HOURS-MANAGER-MODULE_MINSIZEREL "${_CONAN_PKG_LIBS_HOURS-MANAGER-MODULE_DEPENDENCIES_MINSIZEREL}"
                                  "minsizerel" hours-manager-module)

    add_library(CONAN_PKG::hours-manager-module INTERFACE IMPORTED)

    # Property INTERFACE_LINK_FLAGS do not work, necessary to add to INTERFACE_LINK_LIBRARIES
    set_property(TARGET CONAN_PKG::hours-manager-module PROPERTY INTERFACE_LINK_LIBRARIES ${CONAN_PACKAGE_TARGETS_HOURS-MANAGER-MODULE} ${_CONAN_PKG_LIBS_HOURS-MANAGER-MODULE_DEPENDENCIES}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_HOURS-MANAGER-MODULE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_HOURS-MANAGER-MODULE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_HOURS-MANAGER-MODULE_LIST}>

                                                                 $<$<CONFIG:Release>:${CONAN_PACKAGE_TARGETS_HOURS-MANAGER-MODULE_RELEASE} ${_CONAN_PKG_LIBS_HOURS-MANAGER-MODULE_DEPENDENCIES_RELEASE}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_HOURS-MANAGER-MODULE_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_HOURS-MANAGER-MODULE_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_HOURS-MANAGER-MODULE_RELEASE_LIST}>>

                                                                 $<$<CONFIG:RelWithDebInfo>:${CONAN_PACKAGE_TARGETS_HOURS-MANAGER-MODULE_RELWITHDEBINFO} ${_CONAN_PKG_LIBS_HOURS-MANAGER-MODULE_DEPENDENCIES_RELWITHDEBINFO}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_HOURS-MANAGER-MODULE_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_HOURS-MANAGER-MODULE_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_HOURS-MANAGER-MODULE_RELWITHDEBINFO_LIST}>>

                                                                 $<$<CONFIG:MinSizeRel>:${CONAN_PACKAGE_TARGETS_HOURS-MANAGER-MODULE_MINSIZEREL} ${_CONAN_PKG_LIBS_HOURS-MANAGER-MODULE_DEPENDENCIES_MINSIZEREL}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_HOURS-MANAGER-MODULE_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_HOURS-MANAGER-MODULE_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_HOURS-MANAGER-MODULE_MINSIZEREL_LIST}>>

                                                                 $<$<CONFIG:Debug>:${CONAN_PACKAGE_TARGETS_HOURS-MANAGER-MODULE_DEBUG} ${_CONAN_PKG_LIBS_HOURS-MANAGER-MODULE_DEPENDENCIES_DEBUG}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_HOURS-MANAGER-MODULE_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_HOURS-MANAGER-MODULE_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_HOURS-MANAGER-MODULE_DEBUG_LIST}>>)
    set_property(TARGET CONAN_PKG::hours-manager-module PROPERTY INTERFACE_INCLUDE_DIRECTORIES ${CONAN_INCLUDE_DIRS_HOURS-MANAGER-MODULE}
                                                                      $<$<CONFIG:Release>:${CONAN_INCLUDE_DIRS_HOURS-MANAGER-MODULE_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_INCLUDE_DIRS_HOURS-MANAGER-MODULE_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_INCLUDE_DIRS_HOURS-MANAGER-MODULE_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_INCLUDE_DIRS_HOURS-MANAGER-MODULE_DEBUG}>)
    set_property(TARGET CONAN_PKG::hours-manager-module PROPERTY INTERFACE_COMPILE_DEFINITIONS ${CONAN_COMPILE_DEFINITIONS_HOURS-MANAGER-MODULE}
                                                                      $<$<CONFIG:Release>:${CONAN_COMPILE_DEFINITIONS_HOURS-MANAGER-MODULE_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_COMPILE_DEFINITIONS_HOURS-MANAGER-MODULE_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_COMPILE_DEFINITIONS_HOURS-MANAGER-MODULE_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_COMPILE_DEFINITIONS_HOURS-MANAGER-MODULE_DEBUG}>)
    set_property(TARGET CONAN_PKG::hours-manager-module PROPERTY INTERFACE_COMPILE_OPTIONS ${CONAN_C_FLAGS_HOURS-MANAGER-MODULE_LIST} ${CONAN_CXX_FLAGS_HOURS-MANAGER-MODULE_LIST}
                                                                  $<$<CONFIG:Release>:${CONAN_C_FLAGS_HOURS-MANAGER-MODULE_RELEASE_LIST} ${CONAN_CXX_FLAGS_HOURS-MANAGER-MODULE_RELEASE_LIST}>
                                                                  $<$<CONFIG:RelWithDebInfo>:${CONAN_C_FLAGS_HOURS-MANAGER-MODULE_RELWITHDEBINFO_LIST} ${CONAN_CXX_FLAGS_HOURS-MANAGER-MODULE_RELWITHDEBINFO_LIST}>
                                                                  $<$<CONFIG:MinSizeRel>:${CONAN_C_FLAGS_HOURS-MANAGER-MODULE_MINSIZEREL_LIST} ${CONAN_CXX_FLAGS_HOURS-MANAGER-MODULE_MINSIZEREL_LIST}>
                                                                  $<$<CONFIG:Debug>:${CONAN_C_FLAGS_HOURS-MANAGER-MODULE_DEBUG_LIST}  ${CONAN_CXX_FLAGS_HOURS-MANAGER-MODULE_DEBUG_LIST}>)


    set(_CONAN_PKG_LIBS_RAPIDJSON_DEPENDENCIES "${CONAN_SYSTEM_LIBS_RAPIDJSON} ${CONAN_FRAMEWORKS_FOUND_RAPIDJSON} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_RAPIDJSON_DEPENDENCIES "${_CONAN_PKG_LIBS_RAPIDJSON_DEPENDENCIES}")
    conan_package_library_targets("${CONAN_PKG_LIBS_RAPIDJSON}" "${CONAN_LIB_DIRS_RAPIDJSON}"
                                  CONAN_PACKAGE_TARGETS_RAPIDJSON "${_CONAN_PKG_LIBS_RAPIDJSON_DEPENDENCIES}"
                                  "" rapidjson)
    set(_CONAN_PKG_LIBS_RAPIDJSON_DEPENDENCIES_DEBUG "${CONAN_SYSTEM_LIBS_RAPIDJSON_DEBUG} ${CONAN_FRAMEWORKS_FOUND_RAPIDJSON_DEBUG} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_RAPIDJSON_DEPENDENCIES_DEBUG "${_CONAN_PKG_LIBS_RAPIDJSON_DEPENDENCIES_DEBUG}")
    conan_package_library_targets("${CONAN_PKG_LIBS_RAPIDJSON_DEBUG}" "${CONAN_LIB_DIRS_RAPIDJSON_DEBUG}"
                                  CONAN_PACKAGE_TARGETS_RAPIDJSON_DEBUG "${_CONAN_PKG_LIBS_RAPIDJSON_DEPENDENCIES_DEBUG}"
                                  "debug" rapidjson)
    set(_CONAN_PKG_LIBS_RAPIDJSON_DEPENDENCIES_RELEASE "${CONAN_SYSTEM_LIBS_RAPIDJSON_RELEASE} ${CONAN_FRAMEWORKS_FOUND_RAPIDJSON_RELEASE} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_RAPIDJSON_DEPENDENCIES_RELEASE "${_CONAN_PKG_LIBS_RAPIDJSON_DEPENDENCIES_RELEASE}")
    conan_package_library_targets("${CONAN_PKG_LIBS_RAPIDJSON_RELEASE}" "${CONAN_LIB_DIRS_RAPIDJSON_RELEASE}"
                                  CONAN_PACKAGE_TARGETS_RAPIDJSON_RELEASE "${_CONAN_PKG_LIBS_RAPIDJSON_DEPENDENCIES_RELEASE}"
                                  "release" rapidjson)
    set(_CONAN_PKG_LIBS_RAPIDJSON_DEPENDENCIES_RELWITHDEBINFO "${CONAN_SYSTEM_LIBS_RAPIDJSON_RELWITHDEBINFO} ${CONAN_FRAMEWORKS_FOUND_RAPIDJSON_RELWITHDEBINFO} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_RAPIDJSON_DEPENDENCIES_RELWITHDEBINFO "${_CONAN_PKG_LIBS_RAPIDJSON_DEPENDENCIES_RELWITHDEBINFO}")
    conan_package_library_targets("${CONAN_PKG_LIBS_RAPIDJSON_RELWITHDEBINFO}" "${CONAN_LIB_DIRS_RAPIDJSON_RELWITHDEBINFO}"
                                  CONAN_PACKAGE_TARGETS_RAPIDJSON_RELWITHDEBINFO "${_CONAN_PKG_LIBS_RAPIDJSON_DEPENDENCIES_RELWITHDEBINFO}"
                                  "relwithdebinfo" rapidjson)
    set(_CONAN_PKG_LIBS_RAPIDJSON_DEPENDENCIES_MINSIZEREL "${CONAN_SYSTEM_LIBS_RAPIDJSON_MINSIZEREL} ${CONAN_FRAMEWORKS_FOUND_RAPIDJSON_MINSIZEREL} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_RAPIDJSON_DEPENDENCIES_MINSIZEREL "${_CONAN_PKG_LIBS_RAPIDJSON_DEPENDENCIES_MINSIZEREL}")
    conan_package_library_targets("${CONAN_PKG_LIBS_RAPIDJSON_MINSIZEREL}" "${CONAN_LIB_DIRS_RAPIDJSON_MINSIZEREL}"
                                  CONAN_PACKAGE_TARGETS_RAPIDJSON_MINSIZEREL "${_CONAN_PKG_LIBS_RAPIDJSON_DEPENDENCIES_MINSIZEREL}"
                                  "minsizerel" rapidjson)

    add_library(CONAN_PKG::rapidjson INTERFACE IMPORTED)

    # Property INTERFACE_LINK_FLAGS do not work, necessary to add to INTERFACE_LINK_LIBRARIES
    set_property(TARGET CONAN_PKG::rapidjson PROPERTY INTERFACE_LINK_LIBRARIES ${CONAN_PACKAGE_TARGETS_RAPIDJSON} ${_CONAN_PKG_LIBS_RAPIDJSON_DEPENDENCIES}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_RAPIDJSON_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_RAPIDJSON_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_RAPIDJSON_LIST}>

                                                                 $<$<CONFIG:Release>:${CONAN_PACKAGE_TARGETS_RAPIDJSON_RELEASE} ${_CONAN_PKG_LIBS_RAPIDJSON_DEPENDENCIES_RELEASE}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_RAPIDJSON_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_RAPIDJSON_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_RAPIDJSON_RELEASE_LIST}>>

                                                                 $<$<CONFIG:RelWithDebInfo>:${CONAN_PACKAGE_TARGETS_RAPIDJSON_RELWITHDEBINFO} ${_CONAN_PKG_LIBS_RAPIDJSON_DEPENDENCIES_RELWITHDEBINFO}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_RAPIDJSON_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_RAPIDJSON_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_RAPIDJSON_RELWITHDEBINFO_LIST}>>

                                                                 $<$<CONFIG:MinSizeRel>:${CONAN_PACKAGE_TARGETS_RAPIDJSON_MINSIZEREL} ${_CONAN_PKG_LIBS_RAPIDJSON_DEPENDENCIES_MINSIZEREL}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_RAPIDJSON_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_RAPIDJSON_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_RAPIDJSON_MINSIZEREL_LIST}>>

                                                                 $<$<CONFIG:Debug>:${CONAN_PACKAGE_TARGETS_RAPIDJSON_DEBUG} ${_CONAN_PKG_LIBS_RAPIDJSON_DEPENDENCIES_DEBUG}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_RAPIDJSON_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_RAPIDJSON_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_RAPIDJSON_DEBUG_LIST}>>)
    set_property(TARGET CONAN_PKG::rapidjson PROPERTY INTERFACE_INCLUDE_DIRECTORIES ${CONAN_INCLUDE_DIRS_RAPIDJSON}
                                                                      $<$<CONFIG:Release>:${CONAN_INCLUDE_DIRS_RAPIDJSON_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_INCLUDE_DIRS_RAPIDJSON_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_INCLUDE_DIRS_RAPIDJSON_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_INCLUDE_DIRS_RAPIDJSON_DEBUG}>)
    set_property(TARGET CONAN_PKG::rapidjson PROPERTY INTERFACE_COMPILE_DEFINITIONS ${CONAN_COMPILE_DEFINITIONS_RAPIDJSON}
                                                                      $<$<CONFIG:Release>:${CONAN_COMPILE_DEFINITIONS_RAPIDJSON_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_COMPILE_DEFINITIONS_RAPIDJSON_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_COMPILE_DEFINITIONS_RAPIDJSON_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_COMPILE_DEFINITIONS_RAPIDJSON_DEBUG}>)
    set_property(TARGET CONAN_PKG::rapidjson PROPERTY INTERFACE_COMPILE_OPTIONS ${CONAN_C_FLAGS_RAPIDJSON_LIST} ${CONAN_CXX_FLAGS_RAPIDJSON_LIST}
                                                                  $<$<CONFIG:Release>:${CONAN_C_FLAGS_RAPIDJSON_RELEASE_LIST} ${CONAN_CXX_FLAGS_RAPIDJSON_RELEASE_LIST}>
                                                                  $<$<CONFIG:RelWithDebInfo>:${CONAN_C_FLAGS_RAPIDJSON_RELWITHDEBINFO_LIST} ${CONAN_CXX_FLAGS_RAPIDJSON_RELWITHDEBINFO_LIST}>
                                                                  $<$<CONFIG:MinSizeRel>:${CONAN_C_FLAGS_RAPIDJSON_MINSIZEREL_LIST} ${CONAN_CXX_FLAGS_RAPIDJSON_MINSIZEREL_LIST}>
                                                                  $<$<CONFIG:Debug>:${CONAN_C_FLAGS_RAPIDJSON_DEBUG_LIST}  ${CONAN_CXX_FLAGS_RAPIDJSON_DEBUG_LIST}>)


    set(_CONAN_PKG_LIBS_MYSQL-OBSPHER_DEPENDENCIES "${CONAN_SYSTEM_LIBS_MYSQL-OBSPHER} ${CONAN_FRAMEWORKS_FOUND_MYSQL-OBSPHER} CONAN_PKG::database-sql CONAN_PKG::boost")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_MYSQL-OBSPHER_DEPENDENCIES "${_CONAN_PKG_LIBS_MYSQL-OBSPHER_DEPENDENCIES}")
    conan_package_library_targets("${CONAN_PKG_LIBS_MYSQL-OBSPHER}" "${CONAN_LIB_DIRS_MYSQL-OBSPHER}"
                                  CONAN_PACKAGE_TARGETS_MYSQL-OBSPHER "${_CONAN_PKG_LIBS_MYSQL-OBSPHER_DEPENDENCIES}"
                                  "" mysql-obspher)
    set(_CONAN_PKG_LIBS_MYSQL-OBSPHER_DEPENDENCIES_DEBUG "${CONAN_SYSTEM_LIBS_MYSQL-OBSPHER_DEBUG} ${CONAN_FRAMEWORKS_FOUND_MYSQL-OBSPHER_DEBUG} CONAN_PKG::database-sql CONAN_PKG::boost")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_MYSQL-OBSPHER_DEPENDENCIES_DEBUG "${_CONAN_PKG_LIBS_MYSQL-OBSPHER_DEPENDENCIES_DEBUG}")
    conan_package_library_targets("${CONAN_PKG_LIBS_MYSQL-OBSPHER_DEBUG}" "${CONAN_LIB_DIRS_MYSQL-OBSPHER_DEBUG}"
                                  CONAN_PACKAGE_TARGETS_MYSQL-OBSPHER_DEBUG "${_CONAN_PKG_LIBS_MYSQL-OBSPHER_DEPENDENCIES_DEBUG}"
                                  "debug" mysql-obspher)
    set(_CONAN_PKG_LIBS_MYSQL-OBSPHER_DEPENDENCIES_RELEASE "${CONAN_SYSTEM_LIBS_MYSQL-OBSPHER_RELEASE} ${CONAN_FRAMEWORKS_FOUND_MYSQL-OBSPHER_RELEASE} CONAN_PKG::database-sql CONAN_PKG::boost")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_MYSQL-OBSPHER_DEPENDENCIES_RELEASE "${_CONAN_PKG_LIBS_MYSQL-OBSPHER_DEPENDENCIES_RELEASE}")
    conan_package_library_targets("${CONAN_PKG_LIBS_MYSQL-OBSPHER_RELEASE}" "${CONAN_LIB_DIRS_MYSQL-OBSPHER_RELEASE}"
                                  CONAN_PACKAGE_TARGETS_MYSQL-OBSPHER_RELEASE "${_CONAN_PKG_LIBS_MYSQL-OBSPHER_DEPENDENCIES_RELEASE}"
                                  "release" mysql-obspher)
    set(_CONAN_PKG_LIBS_MYSQL-OBSPHER_DEPENDENCIES_RELWITHDEBINFO "${CONAN_SYSTEM_LIBS_MYSQL-OBSPHER_RELWITHDEBINFO} ${CONAN_FRAMEWORKS_FOUND_MYSQL-OBSPHER_RELWITHDEBINFO} CONAN_PKG::database-sql CONAN_PKG::boost")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_MYSQL-OBSPHER_DEPENDENCIES_RELWITHDEBINFO "${_CONAN_PKG_LIBS_MYSQL-OBSPHER_DEPENDENCIES_RELWITHDEBINFO}")
    conan_package_library_targets("${CONAN_PKG_LIBS_MYSQL-OBSPHER_RELWITHDEBINFO}" "${CONAN_LIB_DIRS_MYSQL-OBSPHER_RELWITHDEBINFO}"
                                  CONAN_PACKAGE_TARGETS_MYSQL-OBSPHER_RELWITHDEBINFO "${_CONAN_PKG_LIBS_MYSQL-OBSPHER_DEPENDENCIES_RELWITHDEBINFO}"
                                  "relwithdebinfo" mysql-obspher)
    set(_CONAN_PKG_LIBS_MYSQL-OBSPHER_DEPENDENCIES_MINSIZEREL "${CONAN_SYSTEM_LIBS_MYSQL-OBSPHER_MINSIZEREL} ${CONAN_FRAMEWORKS_FOUND_MYSQL-OBSPHER_MINSIZEREL} CONAN_PKG::database-sql CONAN_PKG::boost")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_MYSQL-OBSPHER_DEPENDENCIES_MINSIZEREL "${_CONAN_PKG_LIBS_MYSQL-OBSPHER_DEPENDENCIES_MINSIZEREL}")
    conan_package_library_targets("${CONAN_PKG_LIBS_MYSQL-OBSPHER_MINSIZEREL}" "${CONAN_LIB_DIRS_MYSQL-OBSPHER_MINSIZEREL}"
                                  CONAN_PACKAGE_TARGETS_MYSQL-OBSPHER_MINSIZEREL "${_CONAN_PKG_LIBS_MYSQL-OBSPHER_DEPENDENCIES_MINSIZEREL}"
                                  "minsizerel" mysql-obspher)

    add_library(CONAN_PKG::mysql-obspher INTERFACE IMPORTED)

    # Property INTERFACE_LINK_FLAGS do not work, necessary to add to INTERFACE_LINK_LIBRARIES
    set_property(TARGET CONAN_PKG::mysql-obspher PROPERTY INTERFACE_LINK_LIBRARIES ${CONAN_PACKAGE_TARGETS_MYSQL-OBSPHER} ${_CONAN_PKG_LIBS_MYSQL-OBSPHER_DEPENDENCIES}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MYSQL-OBSPHER_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MYSQL-OBSPHER_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_MYSQL-OBSPHER_LIST}>

                                                                 $<$<CONFIG:Release>:${CONAN_PACKAGE_TARGETS_MYSQL-OBSPHER_RELEASE} ${_CONAN_PKG_LIBS_MYSQL-OBSPHER_DEPENDENCIES_RELEASE}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MYSQL-OBSPHER_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MYSQL-OBSPHER_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_MYSQL-OBSPHER_RELEASE_LIST}>>

                                                                 $<$<CONFIG:RelWithDebInfo>:${CONAN_PACKAGE_TARGETS_MYSQL-OBSPHER_RELWITHDEBINFO} ${_CONAN_PKG_LIBS_MYSQL-OBSPHER_DEPENDENCIES_RELWITHDEBINFO}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MYSQL-OBSPHER_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MYSQL-OBSPHER_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_MYSQL-OBSPHER_RELWITHDEBINFO_LIST}>>

                                                                 $<$<CONFIG:MinSizeRel>:${CONAN_PACKAGE_TARGETS_MYSQL-OBSPHER_MINSIZEREL} ${_CONAN_PKG_LIBS_MYSQL-OBSPHER_DEPENDENCIES_MINSIZEREL}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MYSQL-OBSPHER_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MYSQL-OBSPHER_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_MYSQL-OBSPHER_MINSIZEREL_LIST}>>

                                                                 $<$<CONFIG:Debug>:${CONAN_PACKAGE_TARGETS_MYSQL-OBSPHER_DEBUG} ${_CONAN_PKG_LIBS_MYSQL-OBSPHER_DEPENDENCIES_DEBUG}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MYSQL-OBSPHER_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MYSQL-OBSPHER_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_MYSQL-OBSPHER_DEBUG_LIST}>>)
    set_property(TARGET CONAN_PKG::mysql-obspher PROPERTY INTERFACE_INCLUDE_DIRECTORIES ${CONAN_INCLUDE_DIRS_MYSQL-OBSPHER}
                                                                      $<$<CONFIG:Release>:${CONAN_INCLUDE_DIRS_MYSQL-OBSPHER_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_INCLUDE_DIRS_MYSQL-OBSPHER_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_INCLUDE_DIRS_MYSQL-OBSPHER_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_INCLUDE_DIRS_MYSQL-OBSPHER_DEBUG}>)
    set_property(TARGET CONAN_PKG::mysql-obspher PROPERTY INTERFACE_COMPILE_DEFINITIONS ${CONAN_COMPILE_DEFINITIONS_MYSQL-OBSPHER}
                                                                      $<$<CONFIG:Release>:${CONAN_COMPILE_DEFINITIONS_MYSQL-OBSPHER_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_COMPILE_DEFINITIONS_MYSQL-OBSPHER_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_COMPILE_DEFINITIONS_MYSQL-OBSPHER_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_COMPILE_DEFINITIONS_MYSQL-OBSPHER_DEBUG}>)
    set_property(TARGET CONAN_PKG::mysql-obspher PROPERTY INTERFACE_COMPILE_OPTIONS ${CONAN_C_FLAGS_MYSQL-OBSPHER_LIST} ${CONAN_CXX_FLAGS_MYSQL-OBSPHER_LIST}
                                                                  $<$<CONFIG:Release>:${CONAN_C_FLAGS_MYSQL-OBSPHER_RELEASE_LIST} ${CONAN_CXX_FLAGS_MYSQL-OBSPHER_RELEASE_LIST}>
                                                                  $<$<CONFIG:RelWithDebInfo>:${CONAN_C_FLAGS_MYSQL-OBSPHER_RELWITHDEBINFO_LIST} ${CONAN_CXX_FLAGS_MYSQL-OBSPHER_RELWITHDEBINFO_LIST}>
                                                                  $<$<CONFIG:MinSizeRel>:${CONAN_C_FLAGS_MYSQL-OBSPHER_MINSIZEREL_LIST} ${CONAN_CXX_FLAGS_MYSQL-OBSPHER_MINSIZEREL_LIST}>
                                                                  $<$<CONFIG:Debug>:${CONAN_C_FLAGS_MYSQL-OBSPHER_DEBUG_LIST}  ${CONAN_CXX_FLAGS_MYSQL-OBSPHER_DEBUG_LIST}>)


    set(_CONAN_PKG_LIBS_MONGO-C-DRIVER_DEPENDENCIES "${CONAN_SYSTEM_LIBS_MONGO-C-DRIVER} ${CONAN_FRAMEWORKS_FOUND_MONGO-C-DRIVER} CONAN_PKG::openssl CONAN_PKG::snappy CONAN_PKG::zlib CONAN_PKG::zstd CONAN_PKG::icu")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_MONGO-C-DRIVER_DEPENDENCIES "${_CONAN_PKG_LIBS_MONGO-C-DRIVER_DEPENDENCIES}")
    conan_package_library_targets("${CONAN_PKG_LIBS_MONGO-C-DRIVER}" "${CONAN_LIB_DIRS_MONGO-C-DRIVER}"
                                  CONAN_PACKAGE_TARGETS_MONGO-C-DRIVER "${_CONAN_PKG_LIBS_MONGO-C-DRIVER_DEPENDENCIES}"
                                  "" mongo-c-driver)
    set(_CONAN_PKG_LIBS_MONGO-C-DRIVER_DEPENDENCIES_DEBUG "${CONAN_SYSTEM_LIBS_MONGO-C-DRIVER_DEBUG} ${CONAN_FRAMEWORKS_FOUND_MONGO-C-DRIVER_DEBUG} CONAN_PKG::openssl CONAN_PKG::snappy CONAN_PKG::zlib CONAN_PKG::zstd CONAN_PKG::icu")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_MONGO-C-DRIVER_DEPENDENCIES_DEBUG "${_CONAN_PKG_LIBS_MONGO-C-DRIVER_DEPENDENCIES_DEBUG}")
    conan_package_library_targets("${CONAN_PKG_LIBS_MONGO-C-DRIVER_DEBUG}" "${CONAN_LIB_DIRS_MONGO-C-DRIVER_DEBUG}"
                                  CONAN_PACKAGE_TARGETS_MONGO-C-DRIVER_DEBUG "${_CONAN_PKG_LIBS_MONGO-C-DRIVER_DEPENDENCIES_DEBUG}"
                                  "debug" mongo-c-driver)
    set(_CONAN_PKG_LIBS_MONGO-C-DRIVER_DEPENDENCIES_RELEASE "${CONAN_SYSTEM_LIBS_MONGO-C-DRIVER_RELEASE} ${CONAN_FRAMEWORKS_FOUND_MONGO-C-DRIVER_RELEASE} CONAN_PKG::openssl CONAN_PKG::snappy CONAN_PKG::zlib CONAN_PKG::zstd CONAN_PKG::icu")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_MONGO-C-DRIVER_DEPENDENCIES_RELEASE "${_CONAN_PKG_LIBS_MONGO-C-DRIVER_DEPENDENCIES_RELEASE}")
    conan_package_library_targets("${CONAN_PKG_LIBS_MONGO-C-DRIVER_RELEASE}" "${CONAN_LIB_DIRS_MONGO-C-DRIVER_RELEASE}"
                                  CONAN_PACKAGE_TARGETS_MONGO-C-DRIVER_RELEASE "${_CONAN_PKG_LIBS_MONGO-C-DRIVER_DEPENDENCIES_RELEASE}"
                                  "release" mongo-c-driver)
    set(_CONAN_PKG_LIBS_MONGO-C-DRIVER_DEPENDENCIES_RELWITHDEBINFO "${CONAN_SYSTEM_LIBS_MONGO-C-DRIVER_RELWITHDEBINFO} ${CONAN_FRAMEWORKS_FOUND_MONGO-C-DRIVER_RELWITHDEBINFO} CONAN_PKG::openssl CONAN_PKG::snappy CONAN_PKG::zlib CONAN_PKG::zstd CONAN_PKG::icu")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_MONGO-C-DRIVER_DEPENDENCIES_RELWITHDEBINFO "${_CONAN_PKG_LIBS_MONGO-C-DRIVER_DEPENDENCIES_RELWITHDEBINFO}")
    conan_package_library_targets("${CONAN_PKG_LIBS_MONGO-C-DRIVER_RELWITHDEBINFO}" "${CONAN_LIB_DIRS_MONGO-C-DRIVER_RELWITHDEBINFO}"
                                  CONAN_PACKAGE_TARGETS_MONGO-C-DRIVER_RELWITHDEBINFO "${_CONAN_PKG_LIBS_MONGO-C-DRIVER_DEPENDENCIES_RELWITHDEBINFO}"
                                  "relwithdebinfo" mongo-c-driver)
    set(_CONAN_PKG_LIBS_MONGO-C-DRIVER_DEPENDENCIES_MINSIZEREL "${CONAN_SYSTEM_LIBS_MONGO-C-DRIVER_MINSIZEREL} ${CONAN_FRAMEWORKS_FOUND_MONGO-C-DRIVER_MINSIZEREL} CONAN_PKG::openssl CONAN_PKG::snappy CONAN_PKG::zlib CONAN_PKG::zstd CONAN_PKG::icu")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_MONGO-C-DRIVER_DEPENDENCIES_MINSIZEREL "${_CONAN_PKG_LIBS_MONGO-C-DRIVER_DEPENDENCIES_MINSIZEREL}")
    conan_package_library_targets("${CONAN_PKG_LIBS_MONGO-C-DRIVER_MINSIZEREL}" "${CONAN_LIB_DIRS_MONGO-C-DRIVER_MINSIZEREL}"
                                  CONAN_PACKAGE_TARGETS_MONGO-C-DRIVER_MINSIZEREL "${_CONAN_PKG_LIBS_MONGO-C-DRIVER_DEPENDENCIES_MINSIZEREL}"
                                  "minsizerel" mongo-c-driver)

    add_library(CONAN_PKG::mongo-c-driver INTERFACE IMPORTED)

    # Property INTERFACE_LINK_FLAGS do not work, necessary to add to INTERFACE_LINK_LIBRARIES
    set_property(TARGET CONAN_PKG::mongo-c-driver PROPERTY INTERFACE_LINK_LIBRARIES ${CONAN_PACKAGE_TARGETS_MONGO-C-DRIVER} ${_CONAN_PKG_LIBS_MONGO-C-DRIVER_DEPENDENCIES}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MONGO-C-DRIVER_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MONGO-C-DRIVER_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_MONGO-C-DRIVER_LIST}>

                                                                 $<$<CONFIG:Release>:${CONAN_PACKAGE_TARGETS_MONGO-C-DRIVER_RELEASE} ${_CONAN_PKG_LIBS_MONGO-C-DRIVER_DEPENDENCIES_RELEASE}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MONGO-C-DRIVER_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MONGO-C-DRIVER_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_MONGO-C-DRIVER_RELEASE_LIST}>>

                                                                 $<$<CONFIG:RelWithDebInfo>:${CONAN_PACKAGE_TARGETS_MONGO-C-DRIVER_RELWITHDEBINFO} ${_CONAN_PKG_LIBS_MONGO-C-DRIVER_DEPENDENCIES_RELWITHDEBINFO}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MONGO-C-DRIVER_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MONGO-C-DRIVER_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_MONGO-C-DRIVER_RELWITHDEBINFO_LIST}>>

                                                                 $<$<CONFIG:MinSizeRel>:${CONAN_PACKAGE_TARGETS_MONGO-C-DRIVER_MINSIZEREL} ${_CONAN_PKG_LIBS_MONGO-C-DRIVER_DEPENDENCIES_MINSIZEREL}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MONGO-C-DRIVER_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MONGO-C-DRIVER_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_MONGO-C-DRIVER_MINSIZEREL_LIST}>>

                                                                 $<$<CONFIG:Debug>:${CONAN_PACKAGE_TARGETS_MONGO-C-DRIVER_DEBUG} ${_CONAN_PKG_LIBS_MONGO-C-DRIVER_DEPENDENCIES_DEBUG}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MONGO-C-DRIVER_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_MONGO-C-DRIVER_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_MONGO-C-DRIVER_DEBUG_LIST}>>)
    set_property(TARGET CONAN_PKG::mongo-c-driver PROPERTY INTERFACE_INCLUDE_DIRECTORIES ${CONAN_INCLUDE_DIRS_MONGO-C-DRIVER}
                                                                      $<$<CONFIG:Release>:${CONAN_INCLUDE_DIRS_MONGO-C-DRIVER_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_INCLUDE_DIRS_MONGO-C-DRIVER_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_INCLUDE_DIRS_MONGO-C-DRIVER_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_INCLUDE_DIRS_MONGO-C-DRIVER_DEBUG}>)
    set_property(TARGET CONAN_PKG::mongo-c-driver PROPERTY INTERFACE_COMPILE_DEFINITIONS ${CONAN_COMPILE_DEFINITIONS_MONGO-C-DRIVER}
                                                                      $<$<CONFIG:Release>:${CONAN_COMPILE_DEFINITIONS_MONGO-C-DRIVER_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_COMPILE_DEFINITIONS_MONGO-C-DRIVER_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_COMPILE_DEFINITIONS_MONGO-C-DRIVER_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_COMPILE_DEFINITIONS_MONGO-C-DRIVER_DEBUG}>)
    set_property(TARGET CONAN_PKG::mongo-c-driver PROPERTY INTERFACE_COMPILE_OPTIONS ${CONAN_C_FLAGS_MONGO-C-DRIVER_LIST} ${CONAN_CXX_FLAGS_MONGO-C-DRIVER_LIST}
                                                                  $<$<CONFIG:Release>:${CONAN_C_FLAGS_MONGO-C-DRIVER_RELEASE_LIST} ${CONAN_CXX_FLAGS_MONGO-C-DRIVER_RELEASE_LIST}>
                                                                  $<$<CONFIG:RelWithDebInfo>:${CONAN_C_FLAGS_MONGO-C-DRIVER_RELWITHDEBINFO_LIST} ${CONAN_CXX_FLAGS_MONGO-C-DRIVER_RELWITHDEBINFO_LIST}>
                                                                  $<$<CONFIG:MinSizeRel>:${CONAN_C_FLAGS_MONGO-C-DRIVER_MINSIZEREL_LIST} ${CONAN_CXX_FLAGS_MONGO-C-DRIVER_MINSIZEREL_LIST}>
                                                                  $<$<CONFIG:Debug>:${CONAN_C_FLAGS_MONGO-C-DRIVER_DEBUG_LIST}  ${CONAN_CXX_FLAGS_MONGO-C-DRIVER_DEBUG_LIST}>)


    set(_CONAN_PKG_LIBS_DATE_DEPENDENCIES "${CONAN_SYSTEM_LIBS_DATE} ${CONAN_FRAMEWORKS_FOUND_DATE} CONAN_PKG::libcurl")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_DATE_DEPENDENCIES "${_CONAN_PKG_LIBS_DATE_DEPENDENCIES}")
    conan_package_library_targets("${CONAN_PKG_LIBS_DATE}" "${CONAN_LIB_DIRS_DATE}"
                                  CONAN_PACKAGE_TARGETS_DATE "${_CONAN_PKG_LIBS_DATE_DEPENDENCIES}"
                                  "" date)
    set(_CONAN_PKG_LIBS_DATE_DEPENDENCIES_DEBUG "${CONAN_SYSTEM_LIBS_DATE_DEBUG} ${CONAN_FRAMEWORKS_FOUND_DATE_DEBUG} CONAN_PKG::libcurl")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_DATE_DEPENDENCIES_DEBUG "${_CONAN_PKG_LIBS_DATE_DEPENDENCIES_DEBUG}")
    conan_package_library_targets("${CONAN_PKG_LIBS_DATE_DEBUG}" "${CONAN_LIB_DIRS_DATE_DEBUG}"
                                  CONAN_PACKAGE_TARGETS_DATE_DEBUG "${_CONAN_PKG_LIBS_DATE_DEPENDENCIES_DEBUG}"
                                  "debug" date)
    set(_CONAN_PKG_LIBS_DATE_DEPENDENCIES_RELEASE "${CONAN_SYSTEM_LIBS_DATE_RELEASE} ${CONAN_FRAMEWORKS_FOUND_DATE_RELEASE} CONAN_PKG::libcurl")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_DATE_DEPENDENCIES_RELEASE "${_CONAN_PKG_LIBS_DATE_DEPENDENCIES_RELEASE}")
    conan_package_library_targets("${CONAN_PKG_LIBS_DATE_RELEASE}" "${CONAN_LIB_DIRS_DATE_RELEASE}"
                                  CONAN_PACKAGE_TARGETS_DATE_RELEASE "${_CONAN_PKG_LIBS_DATE_DEPENDENCIES_RELEASE}"
                                  "release" date)
    set(_CONAN_PKG_LIBS_DATE_DEPENDENCIES_RELWITHDEBINFO "${CONAN_SYSTEM_LIBS_DATE_RELWITHDEBINFO} ${CONAN_FRAMEWORKS_FOUND_DATE_RELWITHDEBINFO} CONAN_PKG::libcurl")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_DATE_DEPENDENCIES_RELWITHDEBINFO "${_CONAN_PKG_LIBS_DATE_DEPENDENCIES_RELWITHDEBINFO}")
    conan_package_library_targets("${CONAN_PKG_LIBS_DATE_RELWITHDEBINFO}" "${CONAN_LIB_DIRS_DATE_RELWITHDEBINFO}"
                                  CONAN_PACKAGE_TARGETS_DATE_RELWITHDEBINFO "${_CONAN_PKG_LIBS_DATE_DEPENDENCIES_RELWITHDEBINFO}"
                                  "relwithdebinfo" date)
    set(_CONAN_PKG_LIBS_DATE_DEPENDENCIES_MINSIZEREL "${CONAN_SYSTEM_LIBS_DATE_MINSIZEREL} ${CONAN_FRAMEWORKS_FOUND_DATE_MINSIZEREL} CONAN_PKG::libcurl")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_DATE_DEPENDENCIES_MINSIZEREL "${_CONAN_PKG_LIBS_DATE_DEPENDENCIES_MINSIZEREL}")
    conan_package_library_targets("${CONAN_PKG_LIBS_DATE_MINSIZEREL}" "${CONAN_LIB_DIRS_DATE_MINSIZEREL}"
                                  CONAN_PACKAGE_TARGETS_DATE_MINSIZEREL "${_CONAN_PKG_LIBS_DATE_DEPENDENCIES_MINSIZEREL}"
                                  "minsizerel" date)

    add_library(CONAN_PKG::date INTERFACE IMPORTED)

    # Property INTERFACE_LINK_FLAGS do not work, necessary to add to INTERFACE_LINK_LIBRARIES
    set_property(TARGET CONAN_PKG::date PROPERTY INTERFACE_LINK_LIBRARIES ${CONAN_PACKAGE_TARGETS_DATE} ${_CONAN_PKG_LIBS_DATE_DEPENDENCIES}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_DATE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_DATE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_DATE_LIST}>

                                                                 $<$<CONFIG:Release>:${CONAN_PACKAGE_TARGETS_DATE_RELEASE} ${_CONAN_PKG_LIBS_DATE_DEPENDENCIES_RELEASE}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_DATE_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_DATE_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_DATE_RELEASE_LIST}>>

                                                                 $<$<CONFIG:RelWithDebInfo>:${CONAN_PACKAGE_TARGETS_DATE_RELWITHDEBINFO} ${_CONAN_PKG_LIBS_DATE_DEPENDENCIES_RELWITHDEBINFO}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_DATE_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_DATE_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_DATE_RELWITHDEBINFO_LIST}>>

                                                                 $<$<CONFIG:MinSizeRel>:${CONAN_PACKAGE_TARGETS_DATE_MINSIZEREL} ${_CONAN_PKG_LIBS_DATE_DEPENDENCIES_MINSIZEREL}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_DATE_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_DATE_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_DATE_MINSIZEREL_LIST}>>

                                                                 $<$<CONFIG:Debug>:${CONAN_PACKAGE_TARGETS_DATE_DEBUG} ${_CONAN_PKG_LIBS_DATE_DEPENDENCIES_DEBUG}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_DATE_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_DATE_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_DATE_DEBUG_LIST}>>)
    set_property(TARGET CONAN_PKG::date PROPERTY INTERFACE_INCLUDE_DIRECTORIES ${CONAN_INCLUDE_DIRS_DATE}
                                                                      $<$<CONFIG:Release>:${CONAN_INCLUDE_DIRS_DATE_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_INCLUDE_DIRS_DATE_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_INCLUDE_DIRS_DATE_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_INCLUDE_DIRS_DATE_DEBUG}>)
    set_property(TARGET CONAN_PKG::date PROPERTY INTERFACE_COMPILE_DEFINITIONS ${CONAN_COMPILE_DEFINITIONS_DATE}
                                                                      $<$<CONFIG:Release>:${CONAN_COMPILE_DEFINITIONS_DATE_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_COMPILE_DEFINITIONS_DATE_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_COMPILE_DEFINITIONS_DATE_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_COMPILE_DEFINITIONS_DATE_DEBUG}>)
    set_property(TARGET CONAN_PKG::date PROPERTY INTERFACE_COMPILE_OPTIONS ${CONAN_C_FLAGS_DATE_LIST} ${CONAN_CXX_FLAGS_DATE_LIST}
                                                                  $<$<CONFIG:Release>:${CONAN_C_FLAGS_DATE_RELEASE_LIST} ${CONAN_CXX_FLAGS_DATE_RELEASE_LIST}>
                                                                  $<$<CONFIG:RelWithDebInfo>:${CONAN_C_FLAGS_DATE_RELWITHDEBINFO_LIST} ${CONAN_CXX_FLAGS_DATE_RELWITHDEBINFO_LIST}>
                                                                  $<$<CONFIG:MinSizeRel>:${CONAN_C_FLAGS_DATE_MINSIZEREL_LIST} ${CONAN_CXX_FLAGS_DATE_MINSIZEREL_LIST}>
                                                                  $<$<CONFIG:Debug>:${CONAN_C_FLAGS_DATE_DEBUG_LIST}  ${CONAN_CXX_FLAGS_DATE_DEBUG_LIST}>)


    set(_CONAN_PKG_LIBS_DATABASE-SQL_DEPENDENCIES "${CONAN_SYSTEM_LIBS_DATABASE-SQL} ${CONAN_FRAMEWORKS_FOUND_DATABASE-SQL} CONAN_PKG::libmysqlclient CONAN_PKG::boost")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_DATABASE-SQL_DEPENDENCIES "${_CONAN_PKG_LIBS_DATABASE-SQL_DEPENDENCIES}")
    conan_package_library_targets("${CONAN_PKG_LIBS_DATABASE-SQL}" "${CONAN_LIB_DIRS_DATABASE-SQL}"
                                  CONAN_PACKAGE_TARGETS_DATABASE-SQL "${_CONAN_PKG_LIBS_DATABASE-SQL_DEPENDENCIES}"
                                  "" database-sql)
    set(_CONAN_PKG_LIBS_DATABASE-SQL_DEPENDENCIES_DEBUG "${CONAN_SYSTEM_LIBS_DATABASE-SQL_DEBUG} ${CONAN_FRAMEWORKS_FOUND_DATABASE-SQL_DEBUG} CONAN_PKG::libmysqlclient CONAN_PKG::boost")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_DATABASE-SQL_DEPENDENCIES_DEBUG "${_CONAN_PKG_LIBS_DATABASE-SQL_DEPENDENCIES_DEBUG}")
    conan_package_library_targets("${CONAN_PKG_LIBS_DATABASE-SQL_DEBUG}" "${CONAN_LIB_DIRS_DATABASE-SQL_DEBUG}"
                                  CONAN_PACKAGE_TARGETS_DATABASE-SQL_DEBUG "${_CONAN_PKG_LIBS_DATABASE-SQL_DEPENDENCIES_DEBUG}"
                                  "debug" database-sql)
    set(_CONAN_PKG_LIBS_DATABASE-SQL_DEPENDENCIES_RELEASE "${CONAN_SYSTEM_LIBS_DATABASE-SQL_RELEASE} ${CONAN_FRAMEWORKS_FOUND_DATABASE-SQL_RELEASE} CONAN_PKG::libmysqlclient CONAN_PKG::boost")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_DATABASE-SQL_DEPENDENCIES_RELEASE "${_CONAN_PKG_LIBS_DATABASE-SQL_DEPENDENCIES_RELEASE}")
    conan_package_library_targets("${CONAN_PKG_LIBS_DATABASE-SQL_RELEASE}" "${CONAN_LIB_DIRS_DATABASE-SQL_RELEASE}"
                                  CONAN_PACKAGE_TARGETS_DATABASE-SQL_RELEASE "${_CONAN_PKG_LIBS_DATABASE-SQL_DEPENDENCIES_RELEASE}"
                                  "release" database-sql)
    set(_CONAN_PKG_LIBS_DATABASE-SQL_DEPENDENCIES_RELWITHDEBINFO "${CONAN_SYSTEM_LIBS_DATABASE-SQL_RELWITHDEBINFO} ${CONAN_FRAMEWORKS_FOUND_DATABASE-SQL_RELWITHDEBINFO} CONAN_PKG::libmysqlclient CONAN_PKG::boost")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_DATABASE-SQL_DEPENDENCIES_RELWITHDEBINFO "${_CONAN_PKG_LIBS_DATABASE-SQL_DEPENDENCIES_RELWITHDEBINFO}")
    conan_package_library_targets("${CONAN_PKG_LIBS_DATABASE-SQL_RELWITHDEBINFO}" "${CONAN_LIB_DIRS_DATABASE-SQL_RELWITHDEBINFO}"
                                  CONAN_PACKAGE_TARGETS_DATABASE-SQL_RELWITHDEBINFO "${_CONAN_PKG_LIBS_DATABASE-SQL_DEPENDENCIES_RELWITHDEBINFO}"
                                  "relwithdebinfo" database-sql)
    set(_CONAN_PKG_LIBS_DATABASE-SQL_DEPENDENCIES_MINSIZEREL "${CONAN_SYSTEM_LIBS_DATABASE-SQL_MINSIZEREL} ${CONAN_FRAMEWORKS_FOUND_DATABASE-SQL_MINSIZEREL} CONAN_PKG::libmysqlclient CONAN_PKG::boost")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_DATABASE-SQL_DEPENDENCIES_MINSIZEREL "${_CONAN_PKG_LIBS_DATABASE-SQL_DEPENDENCIES_MINSIZEREL}")
    conan_package_library_targets("${CONAN_PKG_LIBS_DATABASE-SQL_MINSIZEREL}" "${CONAN_LIB_DIRS_DATABASE-SQL_MINSIZEREL}"
                                  CONAN_PACKAGE_TARGETS_DATABASE-SQL_MINSIZEREL "${_CONAN_PKG_LIBS_DATABASE-SQL_DEPENDENCIES_MINSIZEREL}"
                                  "minsizerel" database-sql)

    add_library(CONAN_PKG::database-sql INTERFACE IMPORTED)

    # Property INTERFACE_LINK_FLAGS do not work, necessary to add to INTERFACE_LINK_LIBRARIES
    set_property(TARGET CONAN_PKG::database-sql PROPERTY INTERFACE_LINK_LIBRARIES ${CONAN_PACKAGE_TARGETS_DATABASE-SQL} ${_CONAN_PKG_LIBS_DATABASE-SQL_DEPENDENCIES}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_DATABASE-SQL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_DATABASE-SQL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_DATABASE-SQL_LIST}>

                                                                 $<$<CONFIG:Release>:${CONAN_PACKAGE_TARGETS_DATABASE-SQL_RELEASE} ${_CONAN_PKG_LIBS_DATABASE-SQL_DEPENDENCIES_RELEASE}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_DATABASE-SQL_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_DATABASE-SQL_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_DATABASE-SQL_RELEASE_LIST}>>

                                                                 $<$<CONFIG:RelWithDebInfo>:${CONAN_PACKAGE_TARGETS_DATABASE-SQL_RELWITHDEBINFO} ${_CONAN_PKG_LIBS_DATABASE-SQL_DEPENDENCIES_RELWITHDEBINFO}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_DATABASE-SQL_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_DATABASE-SQL_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_DATABASE-SQL_RELWITHDEBINFO_LIST}>>

                                                                 $<$<CONFIG:MinSizeRel>:${CONAN_PACKAGE_TARGETS_DATABASE-SQL_MINSIZEREL} ${_CONAN_PKG_LIBS_DATABASE-SQL_DEPENDENCIES_MINSIZEREL}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_DATABASE-SQL_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_DATABASE-SQL_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_DATABASE-SQL_MINSIZEREL_LIST}>>

                                                                 $<$<CONFIG:Debug>:${CONAN_PACKAGE_TARGETS_DATABASE-SQL_DEBUG} ${_CONAN_PKG_LIBS_DATABASE-SQL_DEPENDENCIES_DEBUG}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_DATABASE-SQL_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_DATABASE-SQL_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_DATABASE-SQL_DEBUG_LIST}>>)
    set_property(TARGET CONAN_PKG::database-sql PROPERTY INTERFACE_INCLUDE_DIRECTORIES ${CONAN_INCLUDE_DIRS_DATABASE-SQL}
                                                                      $<$<CONFIG:Release>:${CONAN_INCLUDE_DIRS_DATABASE-SQL_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_INCLUDE_DIRS_DATABASE-SQL_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_INCLUDE_DIRS_DATABASE-SQL_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_INCLUDE_DIRS_DATABASE-SQL_DEBUG}>)
    set_property(TARGET CONAN_PKG::database-sql PROPERTY INTERFACE_COMPILE_DEFINITIONS ${CONAN_COMPILE_DEFINITIONS_DATABASE-SQL}
                                                                      $<$<CONFIG:Release>:${CONAN_COMPILE_DEFINITIONS_DATABASE-SQL_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_COMPILE_DEFINITIONS_DATABASE-SQL_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_COMPILE_DEFINITIONS_DATABASE-SQL_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_COMPILE_DEFINITIONS_DATABASE-SQL_DEBUG}>)
    set_property(TARGET CONAN_PKG::database-sql PROPERTY INTERFACE_COMPILE_OPTIONS ${CONAN_C_FLAGS_DATABASE-SQL_LIST} ${CONAN_CXX_FLAGS_DATABASE-SQL_LIST}
                                                                  $<$<CONFIG:Release>:${CONAN_C_FLAGS_DATABASE-SQL_RELEASE_LIST} ${CONAN_CXX_FLAGS_DATABASE-SQL_RELEASE_LIST}>
                                                                  $<$<CONFIG:RelWithDebInfo>:${CONAN_C_FLAGS_DATABASE-SQL_RELWITHDEBINFO_LIST} ${CONAN_CXX_FLAGS_DATABASE-SQL_RELWITHDEBINFO_LIST}>
                                                                  $<$<CONFIG:MinSizeRel>:${CONAN_C_FLAGS_DATABASE-SQL_MINSIZEREL_LIST} ${CONAN_CXX_FLAGS_DATABASE-SQL_MINSIZEREL_LIST}>
                                                                  $<$<CONFIG:Debug>:${CONAN_C_FLAGS_DATABASE-SQL_DEBUG_LIST}  ${CONAN_CXX_FLAGS_DATABASE-SQL_DEBUG_LIST}>)


    set(_CONAN_PKG_LIBS_SNAPPY_DEPENDENCIES "${CONAN_SYSTEM_LIBS_SNAPPY} ${CONAN_FRAMEWORKS_FOUND_SNAPPY} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_SNAPPY_DEPENDENCIES "${_CONAN_PKG_LIBS_SNAPPY_DEPENDENCIES}")
    conan_package_library_targets("${CONAN_PKG_LIBS_SNAPPY}" "${CONAN_LIB_DIRS_SNAPPY}"
                                  CONAN_PACKAGE_TARGETS_SNAPPY "${_CONAN_PKG_LIBS_SNAPPY_DEPENDENCIES}"
                                  "" snappy)
    set(_CONAN_PKG_LIBS_SNAPPY_DEPENDENCIES_DEBUG "${CONAN_SYSTEM_LIBS_SNAPPY_DEBUG} ${CONAN_FRAMEWORKS_FOUND_SNAPPY_DEBUG} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_SNAPPY_DEPENDENCIES_DEBUG "${_CONAN_PKG_LIBS_SNAPPY_DEPENDENCIES_DEBUG}")
    conan_package_library_targets("${CONAN_PKG_LIBS_SNAPPY_DEBUG}" "${CONAN_LIB_DIRS_SNAPPY_DEBUG}"
                                  CONAN_PACKAGE_TARGETS_SNAPPY_DEBUG "${_CONAN_PKG_LIBS_SNAPPY_DEPENDENCIES_DEBUG}"
                                  "debug" snappy)
    set(_CONAN_PKG_LIBS_SNAPPY_DEPENDENCIES_RELEASE "${CONAN_SYSTEM_LIBS_SNAPPY_RELEASE} ${CONAN_FRAMEWORKS_FOUND_SNAPPY_RELEASE} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_SNAPPY_DEPENDENCIES_RELEASE "${_CONAN_PKG_LIBS_SNAPPY_DEPENDENCIES_RELEASE}")
    conan_package_library_targets("${CONAN_PKG_LIBS_SNAPPY_RELEASE}" "${CONAN_LIB_DIRS_SNAPPY_RELEASE}"
                                  CONAN_PACKAGE_TARGETS_SNAPPY_RELEASE "${_CONAN_PKG_LIBS_SNAPPY_DEPENDENCIES_RELEASE}"
                                  "release" snappy)
    set(_CONAN_PKG_LIBS_SNAPPY_DEPENDENCIES_RELWITHDEBINFO "${CONAN_SYSTEM_LIBS_SNAPPY_RELWITHDEBINFO} ${CONAN_FRAMEWORKS_FOUND_SNAPPY_RELWITHDEBINFO} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_SNAPPY_DEPENDENCIES_RELWITHDEBINFO "${_CONAN_PKG_LIBS_SNAPPY_DEPENDENCIES_RELWITHDEBINFO}")
    conan_package_library_targets("${CONAN_PKG_LIBS_SNAPPY_RELWITHDEBINFO}" "${CONAN_LIB_DIRS_SNAPPY_RELWITHDEBINFO}"
                                  CONAN_PACKAGE_TARGETS_SNAPPY_RELWITHDEBINFO "${_CONAN_PKG_LIBS_SNAPPY_DEPENDENCIES_RELWITHDEBINFO}"
                                  "relwithdebinfo" snappy)
    set(_CONAN_PKG_LIBS_SNAPPY_DEPENDENCIES_MINSIZEREL "${CONAN_SYSTEM_LIBS_SNAPPY_MINSIZEREL} ${CONAN_FRAMEWORKS_FOUND_SNAPPY_MINSIZEREL} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_SNAPPY_DEPENDENCIES_MINSIZEREL "${_CONAN_PKG_LIBS_SNAPPY_DEPENDENCIES_MINSIZEREL}")
    conan_package_library_targets("${CONAN_PKG_LIBS_SNAPPY_MINSIZEREL}" "${CONAN_LIB_DIRS_SNAPPY_MINSIZEREL}"
                                  CONAN_PACKAGE_TARGETS_SNAPPY_MINSIZEREL "${_CONAN_PKG_LIBS_SNAPPY_DEPENDENCIES_MINSIZEREL}"
                                  "minsizerel" snappy)

    add_library(CONAN_PKG::snappy INTERFACE IMPORTED)

    # Property INTERFACE_LINK_FLAGS do not work, necessary to add to INTERFACE_LINK_LIBRARIES
    set_property(TARGET CONAN_PKG::snappy PROPERTY INTERFACE_LINK_LIBRARIES ${CONAN_PACKAGE_TARGETS_SNAPPY} ${_CONAN_PKG_LIBS_SNAPPY_DEPENDENCIES}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_SNAPPY_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_SNAPPY_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_SNAPPY_LIST}>

                                                                 $<$<CONFIG:Release>:${CONAN_PACKAGE_TARGETS_SNAPPY_RELEASE} ${_CONAN_PKG_LIBS_SNAPPY_DEPENDENCIES_RELEASE}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_SNAPPY_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_SNAPPY_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_SNAPPY_RELEASE_LIST}>>

                                                                 $<$<CONFIG:RelWithDebInfo>:${CONAN_PACKAGE_TARGETS_SNAPPY_RELWITHDEBINFO} ${_CONAN_PKG_LIBS_SNAPPY_DEPENDENCIES_RELWITHDEBINFO}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_SNAPPY_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_SNAPPY_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_SNAPPY_RELWITHDEBINFO_LIST}>>

                                                                 $<$<CONFIG:MinSizeRel>:${CONAN_PACKAGE_TARGETS_SNAPPY_MINSIZEREL} ${_CONAN_PKG_LIBS_SNAPPY_DEPENDENCIES_MINSIZEREL}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_SNAPPY_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_SNAPPY_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_SNAPPY_MINSIZEREL_LIST}>>

                                                                 $<$<CONFIG:Debug>:${CONAN_PACKAGE_TARGETS_SNAPPY_DEBUG} ${_CONAN_PKG_LIBS_SNAPPY_DEPENDENCIES_DEBUG}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_SNAPPY_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_SNAPPY_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_SNAPPY_DEBUG_LIST}>>)
    set_property(TARGET CONAN_PKG::snappy PROPERTY INTERFACE_INCLUDE_DIRECTORIES ${CONAN_INCLUDE_DIRS_SNAPPY}
                                                                      $<$<CONFIG:Release>:${CONAN_INCLUDE_DIRS_SNAPPY_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_INCLUDE_DIRS_SNAPPY_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_INCLUDE_DIRS_SNAPPY_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_INCLUDE_DIRS_SNAPPY_DEBUG}>)
    set_property(TARGET CONAN_PKG::snappy PROPERTY INTERFACE_COMPILE_DEFINITIONS ${CONAN_COMPILE_DEFINITIONS_SNAPPY}
                                                                      $<$<CONFIG:Release>:${CONAN_COMPILE_DEFINITIONS_SNAPPY_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_COMPILE_DEFINITIONS_SNAPPY_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_COMPILE_DEFINITIONS_SNAPPY_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_COMPILE_DEFINITIONS_SNAPPY_DEBUG}>)
    set_property(TARGET CONAN_PKG::snappy PROPERTY INTERFACE_COMPILE_OPTIONS ${CONAN_C_FLAGS_SNAPPY_LIST} ${CONAN_CXX_FLAGS_SNAPPY_LIST}
                                                                  $<$<CONFIG:Release>:${CONAN_C_FLAGS_SNAPPY_RELEASE_LIST} ${CONAN_CXX_FLAGS_SNAPPY_RELEASE_LIST}>
                                                                  $<$<CONFIG:RelWithDebInfo>:${CONAN_C_FLAGS_SNAPPY_RELWITHDEBINFO_LIST} ${CONAN_CXX_FLAGS_SNAPPY_RELWITHDEBINFO_LIST}>
                                                                  $<$<CONFIG:MinSizeRel>:${CONAN_C_FLAGS_SNAPPY_MINSIZEREL_LIST} ${CONAN_CXX_FLAGS_SNAPPY_MINSIZEREL_LIST}>
                                                                  $<$<CONFIG:Debug>:${CONAN_C_FLAGS_SNAPPY_DEBUG_LIST}  ${CONAN_CXX_FLAGS_SNAPPY_DEBUG_LIST}>)


    set(_CONAN_PKG_LIBS_ICU_DEPENDENCIES "${CONAN_SYSTEM_LIBS_ICU} ${CONAN_FRAMEWORKS_FOUND_ICU} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_ICU_DEPENDENCIES "${_CONAN_PKG_LIBS_ICU_DEPENDENCIES}")
    conan_package_library_targets("${CONAN_PKG_LIBS_ICU}" "${CONAN_LIB_DIRS_ICU}"
                                  CONAN_PACKAGE_TARGETS_ICU "${_CONAN_PKG_LIBS_ICU_DEPENDENCIES}"
                                  "" icu)
    set(_CONAN_PKG_LIBS_ICU_DEPENDENCIES_DEBUG "${CONAN_SYSTEM_LIBS_ICU_DEBUG} ${CONAN_FRAMEWORKS_FOUND_ICU_DEBUG} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_ICU_DEPENDENCIES_DEBUG "${_CONAN_PKG_LIBS_ICU_DEPENDENCIES_DEBUG}")
    conan_package_library_targets("${CONAN_PKG_LIBS_ICU_DEBUG}" "${CONAN_LIB_DIRS_ICU_DEBUG}"
                                  CONAN_PACKAGE_TARGETS_ICU_DEBUG "${_CONAN_PKG_LIBS_ICU_DEPENDENCIES_DEBUG}"
                                  "debug" icu)
    set(_CONAN_PKG_LIBS_ICU_DEPENDENCIES_RELEASE "${CONAN_SYSTEM_LIBS_ICU_RELEASE} ${CONAN_FRAMEWORKS_FOUND_ICU_RELEASE} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_ICU_DEPENDENCIES_RELEASE "${_CONAN_PKG_LIBS_ICU_DEPENDENCIES_RELEASE}")
    conan_package_library_targets("${CONAN_PKG_LIBS_ICU_RELEASE}" "${CONAN_LIB_DIRS_ICU_RELEASE}"
                                  CONAN_PACKAGE_TARGETS_ICU_RELEASE "${_CONAN_PKG_LIBS_ICU_DEPENDENCIES_RELEASE}"
                                  "release" icu)
    set(_CONAN_PKG_LIBS_ICU_DEPENDENCIES_RELWITHDEBINFO "${CONAN_SYSTEM_LIBS_ICU_RELWITHDEBINFO} ${CONAN_FRAMEWORKS_FOUND_ICU_RELWITHDEBINFO} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_ICU_DEPENDENCIES_RELWITHDEBINFO "${_CONAN_PKG_LIBS_ICU_DEPENDENCIES_RELWITHDEBINFO}")
    conan_package_library_targets("${CONAN_PKG_LIBS_ICU_RELWITHDEBINFO}" "${CONAN_LIB_DIRS_ICU_RELWITHDEBINFO}"
                                  CONAN_PACKAGE_TARGETS_ICU_RELWITHDEBINFO "${_CONAN_PKG_LIBS_ICU_DEPENDENCIES_RELWITHDEBINFO}"
                                  "relwithdebinfo" icu)
    set(_CONAN_PKG_LIBS_ICU_DEPENDENCIES_MINSIZEREL "${CONAN_SYSTEM_LIBS_ICU_MINSIZEREL} ${CONAN_FRAMEWORKS_FOUND_ICU_MINSIZEREL} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_ICU_DEPENDENCIES_MINSIZEREL "${_CONAN_PKG_LIBS_ICU_DEPENDENCIES_MINSIZEREL}")
    conan_package_library_targets("${CONAN_PKG_LIBS_ICU_MINSIZEREL}" "${CONAN_LIB_DIRS_ICU_MINSIZEREL}"
                                  CONAN_PACKAGE_TARGETS_ICU_MINSIZEREL "${_CONAN_PKG_LIBS_ICU_DEPENDENCIES_MINSIZEREL}"
                                  "minsizerel" icu)

    add_library(CONAN_PKG::icu INTERFACE IMPORTED)

    # Property INTERFACE_LINK_FLAGS do not work, necessary to add to INTERFACE_LINK_LIBRARIES
    set_property(TARGET CONAN_PKG::icu PROPERTY INTERFACE_LINK_LIBRARIES ${CONAN_PACKAGE_TARGETS_ICU} ${_CONAN_PKG_LIBS_ICU_DEPENDENCIES}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_ICU_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_ICU_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_ICU_LIST}>

                                                                 $<$<CONFIG:Release>:${CONAN_PACKAGE_TARGETS_ICU_RELEASE} ${_CONAN_PKG_LIBS_ICU_DEPENDENCIES_RELEASE}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_ICU_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_ICU_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_ICU_RELEASE_LIST}>>

                                                                 $<$<CONFIG:RelWithDebInfo>:${CONAN_PACKAGE_TARGETS_ICU_RELWITHDEBINFO} ${_CONAN_PKG_LIBS_ICU_DEPENDENCIES_RELWITHDEBINFO}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_ICU_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_ICU_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_ICU_RELWITHDEBINFO_LIST}>>

                                                                 $<$<CONFIG:MinSizeRel>:${CONAN_PACKAGE_TARGETS_ICU_MINSIZEREL} ${_CONAN_PKG_LIBS_ICU_DEPENDENCIES_MINSIZEREL}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_ICU_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_ICU_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_ICU_MINSIZEREL_LIST}>>

                                                                 $<$<CONFIG:Debug>:${CONAN_PACKAGE_TARGETS_ICU_DEBUG} ${_CONAN_PKG_LIBS_ICU_DEPENDENCIES_DEBUG}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_ICU_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_ICU_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_ICU_DEBUG_LIST}>>)
    set_property(TARGET CONAN_PKG::icu PROPERTY INTERFACE_INCLUDE_DIRECTORIES ${CONAN_INCLUDE_DIRS_ICU}
                                                                      $<$<CONFIG:Release>:${CONAN_INCLUDE_DIRS_ICU_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_INCLUDE_DIRS_ICU_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_INCLUDE_DIRS_ICU_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_INCLUDE_DIRS_ICU_DEBUG}>)
    set_property(TARGET CONAN_PKG::icu PROPERTY INTERFACE_COMPILE_DEFINITIONS ${CONAN_COMPILE_DEFINITIONS_ICU}
                                                                      $<$<CONFIG:Release>:${CONAN_COMPILE_DEFINITIONS_ICU_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_COMPILE_DEFINITIONS_ICU_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_COMPILE_DEFINITIONS_ICU_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_COMPILE_DEFINITIONS_ICU_DEBUG}>)
    set_property(TARGET CONAN_PKG::icu PROPERTY INTERFACE_COMPILE_OPTIONS ${CONAN_C_FLAGS_ICU_LIST} ${CONAN_CXX_FLAGS_ICU_LIST}
                                                                  $<$<CONFIG:Release>:${CONAN_C_FLAGS_ICU_RELEASE_LIST} ${CONAN_CXX_FLAGS_ICU_RELEASE_LIST}>
                                                                  $<$<CONFIG:RelWithDebInfo>:${CONAN_C_FLAGS_ICU_RELWITHDEBINFO_LIST} ${CONAN_CXX_FLAGS_ICU_RELWITHDEBINFO_LIST}>
                                                                  $<$<CONFIG:MinSizeRel>:${CONAN_C_FLAGS_ICU_MINSIZEREL_LIST} ${CONAN_CXX_FLAGS_ICU_MINSIZEREL_LIST}>
                                                                  $<$<CONFIG:Debug>:${CONAN_C_FLAGS_ICU_DEBUG_LIST}  ${CONAN_CXX_FLAGS_ICU_DEBUG_LIST}>)


    set(_CONAN_PKG_LIBS_LIBCURL_DEPENDENCIES "${CONAN_SYSTEM_LIBS_LIBCURL} ${CONAN_FRAMEWORKS_FOUND_LIBCURL} CONAN_PKG::openssl CONAN_PKG::zlib")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_LIBCURL_DEPENDENCIES "${_CONAN_PKG_LIBS_LIBCURL_DEPENDENCIES}")
    conan_package_library_targets("${CONAN_PKG_LIBS_LIBCURL}" "${CONAN_LIB_DIRS_LIBCURL}"
                                  CONAN_PACKAGE_TARGETS_LIBCURL "${_CONAN_PKG_LIBS_LIBCURL_DEPENDENCIES}"
                                  "" libcurl)
    set(_CONAN_PKG_LIBS_LIBCURL_DEPENDENCIES_DEBUG "${CONAN_SYSTEM_LIBS_LIBCURL_DEBUG} ${CONAN_FRAMEWORKS_FOUND_LIBCURL_DEBUG} CONAN_PKG::openssl CONAN_PKG::zlib")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_LIBCURL_DEPENDENCIES_DEBUG "${_CONAN_PKG_LIBS_LIBCURL_DEPENDENCIES_DEBUG}")
    conan_package_library_targets("${CONAN_PKG_LIBS_LIBCURL_DEBUG}" "${CONAN_LIB_DIRS_LIBCURL_DEBUG}"
                                  CONAN_PACKAGE_TARGETS_LIBCURL_DEBUG "${_CONAN_PKG_LIBS_LIBCURL_DEPENDENCIES_DEBUG}"
                                  "debug" libcurl)
    set(_CONAN_PKG_LIBS_LIBCURL_DEPENDENCIES_RELEASE "${CONAN_SYSTEM_LIBS_LIBCURL_RELEASE} ${CONAN_FRAMEWORKS_FOUND_LIBCURL_RELEASE} CONAN_PKG::openssl CONAN_PKG::zlib")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_LIBCURL_DEPENDENCIES_RELEASE "${_CONAN_PKG_LIBS_LIBCURL_DEPENDENCIES_RELEASE}")
    conan_package_library_targets("${CONAN_PKG_LIBS_LIBCURL_RELEASE}" "${CONAN_LIB_DIRS_LIBCURL_RELEASE}"
                                  CONAN_PACKAGE_TARGETS_LIBCURL_RELEASE "${_CONAN_PKG_LIBS_LIBCURL_DEPENDENCIES_RELEASE}"
                                  "release" libcurl)
    set(_CONAN_PKG_LIBS_LIBCURL_DEPENDENCIES_RELWITHDEBINFO "${CONAN_SYSTEM_LIBS_LIBCURL_RELWITHDEBINFO} ${CONAN_FRAMEWORKS_FOUND_LIBCURL_RELWITHDEBINFO} CONAN_PKG::openssl CONAN_PKG::zlib")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_LIBCURL_DEPENDENCIES_RELWITHDEBINFO "${_CONAN_PKG_LIBS_LIBCURL_DEPENDENCIES_RELWITHDEBINFO}")
    conan_package_library_targets("${CONAN_PKG_LIBS_LIBCURL_RELWITHDEBINFO}" "${CONAN_LIB_DIRS_LIBCURL_RELWITHDEBINFO}"
                                  CONAN_PACKAGE_TARGETS_LIBCURL_RELWITHDEBINFO "${_CONAN_PKG_LIBS_LIBCURL_DEPENDENCIES_RELWITHDEBINFO}"
                                  "relwithdebinfo" libcurl)
    set(_CONAN_PKG_LIBS_LIBCURL_DEPENDENCIES_MINSIZEREL "${CONAN_SYSTEM_LIBS_LIBCURL_MINSIZEREL} ${CONAN_FRAMEWORKS_FOUND_LIBCURL_MINSIZEREL} CONAN_PKG::openssl CONAN_PKG::zlib")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_LIBCURL_DEPENDENCIES_MINSIZEREL "${_CONAN_PKG_LIBS_LIBCURL_DEPENDENCIES_MINSIZEREL}")
    conan_package_library_targets("${CONAN_PKG_LIBS_LIBCURL_MINSIZEREL}" "${CONAN_LIB_DIRS_LIBCURL_MINSIZEREL}"
                                  CONAN_PACKAGE_TARGETS_LIBCURL_MINSIZEREL "${_CONAN_PKG_LIBS_LIBCURL_DEPENDENCIES_MINSIZEREL}"
                                  "minsizerel" libcurl)

    add_library(CONAN_PKG::libcurl INTERFACE IMPORTED)

    # Property INTERFACE_LINK_FLAGS do not work, necessary to add to INTERFACE_LINK_LIBRARIES
    set_property(TARGET CONAN_PKG::libcurl PROPERTY INTERFACE_LINK_LIBRARIES ${CONAN_PACKAGE_TARGETS_LIBCURL} ${_CONAN_PKG_LIBS_LIBCURL_DEPENDENCIES}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LIBCURL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LIBCURL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_LIBCURL_LIST}>

                                                                 $<$<CONFIG:Release>:${CONAN_PACKAGE_TARGETS_LIBCURL_RELEASE} ${_CONAN_PKG_LIBS_LIBCURL_DEPENDENCIES_RELEASE}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LIBCURL_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LIBCURL_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_LIBCURL_RELEASE_LIST}>>

                                                                 $<$<CONFIG:RelWithDebInfo>:${CONAN_PACKAGE_TARGETS_LIBCURL_RELWITHDEBINFO} ${_CONAN_PKG_LIBS_LIBCURL_DEPENDENCIES_RELWITHDEBINFO}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LIBCURL_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LIBCURL_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_LIBCURL_RELWITHDEBINFO_LIST}>>

                                                                 $<$<CONFIG:MinSizeRel>:${CONAN_PACKAGE_TARGETS_LIBCURL_MINSIZEREL} ${_CONAN_PKG_LIBS_LIBCURL_DEPENDENCIES_MINSIZEREL}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LIBCURL_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LIBCURL_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_LIBCURL_MINSIZEREL_LIST}>>

                                                                 $<$<CONFIG:Debug>:${CONAN_PACKAGE_TARGETS_LIBCURL_DEBUG} ${_CONAN_PKG_LIBS_LIBCURL_DEPENDENCIES_DEBUG}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LIBCURL_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LIBCURL_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_LIBCURL_DEBUG_LIST}>>)
    set_property(TARGET CONAN_PKG::libcurl PROPERTY INTERFACE_INCLUDE_DIRECTORIES ${CONAN_INCLUDE_DIRS_LIBCURL}
                                                                      $<$<CONFIG:Release>:${CONAN_INCLUDE_DIRS_LIBCURL_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_INCLUDE_DIRS_LIBCURL_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_INCLUDE_DIRS_LIBCURL_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_INCLUDE_DIRS_LIBCURL_DEBUG}>)
    set_property(TARGET CONAN_PKG::libcurl PROPERTY INTERFACE_COMPILE_DEFINITIONS ${CONAN_COMPILE_DEFINITIONS_LIBCURL}
                                                                      $<$<CONFIG:Release>:${CONAN_COMPILE_DEFINITIONS_LIBCURL_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_COMPILE_DEFINITIONS_LIBCURL_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_COMPILE_DEFINITIONS_LIBCURL_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_COMPILE_DEFINITIONS_LIBCURL_DEBUG}>)
    set_property(TARGET CONAN_PKG::libcurl PROPERTY INTERFACE_COMPILE_OPTIONS ${CONAN_C_FLAGS_LIBCURL_LIST} ${CONAN_CXX_FLAGS_LIBCURL_LIST}
                                                                  $<$<CONFIG:Release>:${CONAN_C_FLAGS_LIBCURL_RELEASE_LIST} ${CONAN_CXX_FLAGS_LIBCURL_RELEASE_LIST}>
                                                                  $<$<CONFIG:RelWithDebInfo>:${CONAN_C_FLAGS_LIBCURL_RELWITHDEBINFO_LIST} ${CONAN_CXX_FLAGS_LIBCURL_RELWITHDEBINFO_LIST}>
                                                                  $<$<CONFIG:MinSizeRel>:${CONAN_C_FLAGS_LIBCURL_MINSIZEREL_LIST} ${CONAN_CXX_FLAGS_LIBCURL_MINSIZEREL_LIST}>
                                                                  $<$<CONFIG:Debug>:${CONAN_C_FLAGS_LIBCURL_DEBUG_LIST}  ${CONAN_CXX_FLAGS_LIBCURL_DEBUG_LIST}>)


    set(_CONAN_PKG_LIBS_BOOST_DEPENDENCIES "${CONAN_SYSTEM_LIBS_BOOST} ${CONAN_FRAMEWORKS_FOUND_BOOST} CONAN_PKG::zlib CONAN_PKG::bzip2 CONAN_PKG::libbacktrace")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_BOOST_DEPENDENCIES "${_CONAN_PKG_LIBS_BOOST_DEPENDENCIES}")
    conan_package_library_targets("${CONAN_PKG_LIBS_BOOST}" "${CONAN_LIB_DIRS_BOOST}"
                                  CONAN_PACKAGE_TARGETS_BOOST "${_CONAN_PKG_LIBS_BOOST_DEPENDENCIES}"
                                  "" boost)
    set(_CONAN_PKG_LIBS_BOOST_DEPENDENCIES_DEBUG "${CONAN_SYSTEM_LIBS_BOOST_DEBUG} ${CONAN_FRAMEWORKS_FOUND_BOOST_DEBUG} CONAN_PKG::zlib CONAN_PKG::bzip2 CONAN_PKG::libbacktrace")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_BOOST_DEPENDENCIES_DEBUG "${_CONAN_PKG_LIBS_BOOST_DEPENDENCIES_DEBUG}")
    conan_package_library_targets("${CONAN_PKG_LIBS_BOOST_DEBUG}" "${CONAN_LIB_DIRS_BOOST_DEBUG}"
                                  CONAN_PACKAGE_TARGETS_BOOST_DEBUG "${_CONAN_PKG_LIBS_BOOST_DEPENDENCIES_DEBUG}"
                                  "debug" boost)
    set(_CONAN_PKG_LIBS_BOOST_DEPENDENCIES_RELEASE "${CONAN_SYSTEM_LIBS_BOOST_RELEASE} ${CONAN_FRAMEWORKS_FOUND_BOOST_RELEASE} CONAN_PKG::zlib CONAN_PKG::bzip2 CONAN_PKG::libbacktrace")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_BOOST_DEPENDENCIES_RELEASE "${_CONAN_PKG_LIBS_BOOST_DEPENDENCIES_RELEASE}")
    conan_package_library_targets("${CONAN_PKG_LIBS_BOOST_RELEASE}" "${CONAN_LIB_DIRS_BOOST_RELEASE}"
                                  CONAN_PACKAGE_TARGETS_BOOST_RELEASE "${_CONAN_PKG_LIBS_BOOST_DEPENDENCIES_RELEASE}"
                                  "release" boost)
    set(_CONAN_PKG_LIBS_BOOST_DEPENDENCIES_RELWITHDEBINFO "${CONAN_SYSTEM_LIBS_BOOST_RELWITHDEBINFO} ${CONAN_FRAMEWORKS_FOUND_BOOST_RELWITHDEBINFO} CONAN_PKG::zlib CONAN_PKG::bzip2 CONAN_PKG::libbacktrace")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_BOOST_DEPENDENCIES_RELWITHDEBINFO "${_CONAN_PKG_LIBS_BOOST_DEPENDENCIES_RELWITHDEBINFO}")
    conan_package_library_targets("${CONAN_PKG_LIBS_BOOST_RELWITHDEBINFO}" "${CONAN_LIB_DIRS_BOOST_RELWITHDEBINFO}"
                                  CONAN_PACKAGE_TARGETS_BOOST_RELWITHDEBINFO "${_CONAN_PKG_LIBS_BOOST_DEPENDENCIES_RELWITHDEBINFO}"
                                  "relwithdebinfo" boost)
    set(_CONAN_PKG_LIBS_BOOST_DEPENDENCIES_MINSIZEREL "${CONAN_SYSTEM_LIBS_BOOST_MINSIZEREL} ${CONAN_FRAMEWORKS_FOUND_BOOST_MINSIZEREL} CONAN_PKG::zlib CONAN_PKG::bzip2 CONAN_PKG::libbacktrace")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_BOOST_DEPENDENCIES_MINSIZEREL "${_CONAN_PKG_LIBS_BOOST_DEPENDENCIES_MINSIZEREL}")
    conan_package_library_targets("${CONAN_PKG_LIBS_BOOST_MINSIZEREL}" "${CONAN_LIB_DIRS_BOOST_MINSIZEREL}"
                                  CONAN_PACKAGE_TARGETS_BOOST_MINSIZEREL "${_CONAN_PKG_LIBS_BOOST_DEPENDENCIES_MINSIZEREL}"
                                  "minsizerel" boost)

    add_library(CONAN_PKG::boost INTERFACE IMPORTED)

    # Property INTERFACE_LINK_FLAGS do not work, necessary to add to INTERFACE_LINK_LIBRARIES
    set_property(TARGET CONAN_PKG::boost PROPERTY INTERFACE_LINK_LIBRARIES ${CONAN_PACKAGE_TARGETS_BOOST} ${_CONAN_PKG_LIBS_BOOST_DEPENDENCIES}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_BOOST_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_BOOST_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_BOOST_LIST}>

                                                                 $<$<CONFIG:Release>:${CONAN_PACKAGE_TARGETS_BOOST_RELEASE} ${_CONAN_PKG_LIBS_BOOST_DEPENDENCIES_RELEASE}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_BOOST_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_BOOST_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_BOOST_RELEASE_LIST}>>

                                                                 $<$<CONFIG:RelWithDebInfo>:${CONAN_PACKAGE_TARGETS_BOOST_RELWITHDEBINFO} ${_CONAN_PKG_LIBS_BOOST_DEPENDENCIES_RELWITHDEBINFO}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_BOOST_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_BOOST_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_BOOST_RELWITHDEBINFO_LIST}>>

                                                                 $<$<CONFIG:MinSizeRel>:${CONAN_PACKAGE_TARGETS_BOOST_MINSIZEREL} ${_CONAN_PKG_LIBS_BOOST_DEPENDENCIES_MINSIZEREL}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_BOOST_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_BOOST_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_BOOST_MINSIZEREL_LIST}>>

                                                                 $<$<CONFIG:Debug>:${CONAN_PACKAGE_TARGETS_BOOST_DEBUG} ${_CONAN_PKG_LIBS_BOOST_DEPENDENCIES_DEBUG}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_BOOST_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_BOOST_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_BOOST_DEBUG_LIST}>>)
    set_property(TARGET CONAN_PKG::boost PROPERTY INTERFACE_INCLUDE_DIRECTORIES ${CONAN_INCLUDE_DIRS_BOOST}
                                                                      $<$<CONFIG:Release>:${CONAN_INCLUDE_DIRS_BOOST_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_INCLUDE_DIRS_BOOST_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_INCLUDE_DIRS_BOOST_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_INCLUDE_DIRS_BOOST_DEBUG}>)
    set_property(TARGET CONAN_PKG::boost PROPERTY INTERFACE_COMPILE_DEFINITIONS ${CONAN_COMPILE_DEFINITIONS_BOOST}
                                                                      $<$<CONFIG:Release>:${CONAN_COMPILE_DEFINITIONS_BOOST_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_COMPILE_DEFINITIONS_BOOST_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_COMPILE_DEFINITIONS_BOOST_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_COMPILE_DEFINITIONS_BOOST_DEBUG}>)
    set_property(TARGET CONAN_PKG::boost PROPERTY INTERFACE_COMPILE_OPTIONS ${CONAN_C_FLAGS_BOOST_LIST} ${CONAN_CXX_FLAGS_BOOST_LIST}
                                                                  $<$<CONFIG:Release>:${CONAN_C_FLAGS_BOOST_RELEASE_LIST} ${CONAN_CXX_FLAGS_BOOST_RELEASE_LIST}>
                                                                  $<$<CONFIG:RelWithDebInfo>:${CONAN_C_FLAGS_BOOST_RELWITHDEBINFO_LIST} ${CONAN_CXX_FLAGS_BOOST_RELWITHDEBINFO_LIST}>
                                                                  $<$<CONFIG:MinSizeRel>:${CONAN_C_FLAGS_BOOST_MINSIZEREL_LIST} ${CONAN_CXX_FLAGS_BOOST_MINSIZEREL_LIST}>
                                                                  $<$<CONFIG:Debug>:${CONAN_C_FLAGS_BOOST_DEBUG_LIST}  ${CONAN_CXX_FLAGS_BOOST_DEBUG_LIST}>)


    set(_CONAN_PKG_LIBS_LIBMYSQLCLIENT_DEPENDENCIES "${CONAN_SYSTEM_LIBS_LIBMYSQLCLIENT} ${CONAN_FRAMEWORKS_FOUND_LIBMYSQLCLIENT} CONAN_PKG::openssl CONAN_PKG::zlib CONAN_PKG::zstd CONAN_PKG::lz4")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_LIBMYSQLCLIENT_DEPENDENCIES "${_CONAN_PKG_LIBS_LIBMYSQLCLIENT_DEPENDENCIES}")
    conan_package_library_targets("${CONAN_PKG_LIBS_LIBMYSQLCLIENT}" "${CONAN_LIB_DIRS_LIBMYSQLCLIENT}"
                                  CONAN_PACKAGE_TARGETS_LIBMYSQLCLIENT "${_CONAN_PKG_LIBS_LIBMYSQLCLIENT_DEPENDENCIES}"
                                  "" libmysqlclient)
    set(_CONAN_PKG_LIBS_LIBMYSQLCLIENT_DEPENDENCIES_DEBUG "${CONAN_SYSTEM_LIBS_LIBMYSQLCLIENT_DEBUG} ${CONAN_FRAMEWORKS_FOUND_LIBMYSQLCLIENT_DEBUG} CONAN_PKG::openssl CONAN_PKG::zlib CONAN_PKG::zstd CONAN_PKG::lz4")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_LIBMYSQLCLIENT_DEPENDENCIES_DEBUG "${_CONAN_PKG_LIBS_LIBMYSQLCLIENT_DEPENDENCIES_DEBUG}")
    conan_package_library_targets("${CONAN_PKG_LIBS_LIBMYSQLCLIENT_DEBUG}" "${CONAN_LIB_DIRS_LIBMYSQLCLIENT_DEBUG}"
                                  CONAN_PACKAGE_TARGETS_LIBMYSQLCLIENT_DEBUG "${_CONAN_PKG_LIBS_LIBMYSQLCLIENT_DEPENDENCIES_DEBUG}"
                                  "debug" libmysqlclient)
    set(_CONAN_PKG_LIBS_LIBMYSQLCLIENT_DEPENDENCIES_RELEASE "${CONAN_SYSTEM_LIBS_LIBMYSQLCLIENT_RELEASE} ${CONAN_FRAMEWORKS_FOUND_LIBMYSQLCLIENT_RELEASE} CONAN_PKG::openssl CONAN_PKG::zlib CONAN_PKG::zstd CONAN_PKG::lz4")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_LIBMYSQLCLIENT_DEPENDENCIES_RELEASE "${_CONAN_PKG_LIBS_LIBMYSQLCLIENT_DEPENDENCIES_RELEASE}")
    conan_package_library_targets("${CONAN_PKG_LIBS_LIBMYSQLCLIENT_RELEASE}" "${CONAN_LIB_DIRS_LIBMYSQLCLIENT_RELEASE}"
                                  CONAN_PACKAGE_TARGETS_LIBMYSQLCLIENT_RELEASE "${_CONAN_PKG_LIBS_LIBMYSQLCLIENT_DEPENDENCIES_RELEASE}"
                                  "release" libmysqlclient)
    set(_CONAN_PKG_LIBS_LIBMYSQLCLIENT_DEPENDENCIES_RELWITHDEBINFO "${CONAN_SYSTEM_LIBS_LIBMYSQLCLIENT_RELWITHDEBINFO} ${CONAN_FRAMEWORKS_FOUND_LIBMYSQLCLIENT_RELWITHDEBINFO} CONAN_PKG::openssl CONAN_PKG::zlib CONAN_PKG::zstd CONAN_PKG::lz4")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_LIBMYSQLCLIENT_DEPENDENCIES_RELWITHDEBINFO "${_CONAN_PKG_LIBS_LIBMYSQLCLIENT_DEPENDENCIES_RELWITHDEBINFO}")
    conan_package_library_targets("${CONAN_PKG_LIBS_LIBMYSQLCLIENT_RELWITHDEBINFO}" "${CONAN_LIB_DIRS_LIBMYSQLCLIENT_RELWITHDEBINFO}"
                                  CONAN_PACKAGE_TARGETS_LIBMYSQLCLIENT_RELWITHDEBINFO "${_CONAN_PKG_LIBS_LIBMYSQLCLIENT_DEPENDENCIES_RELWITHDEBINFO}"
                                  "relwithdebinfo" libmysqlclient)
    set(_CONAN_PKG_LIBS_LIBMYSQLCLIENT_DEPENDENCIES_MINSIZEREL "${CONAN_SYSTEM_LIBS_LIBMYSQLCLIENT_MINSIZEREL} ${CONAN_FRAMEWORKS_FOUND_LIBMYSQLCLIENT_MINSIZEREL} CONAN_PKG::openssl CONAN_PKG::zlib CONAN_PKG::zstd CONAN_PKG::lz4")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_LIBMYSQLCLIENT_DEPENDENCIES_MINSIZEREL "${_CONAN_PKG_LIBS_LIBMYSQLCLIENT_DEPENDENCIES_MINSIZEREL}")
    conan_package_library_targets("${CONAN_PKG_LIBS_LIBMYSQLCLIENT_MINSIZEREL}" "${CONAN_LIB_DIRS_LIBMYSQLCLIENT_MINSIZEREL}"
                                  CONAN_PACKAGE_TARGETS_LIBMYSQLCLIENT_MINSIZEREL "${_CONAN_PKG_LIBS_LIBMYSQLCLIENT_DEPENDENCIES_MINSIZEREL}"
                                  "minsizerel" libmysqlclient)

    add_library(CONAN_PKG::libmysqlclient INTERFACE IMPORTED)

    # Property INTERFACE_LINK_FLAGS do not work, necessary to add to INTERFACE_LINK_LIBRARIES
    set_property(TARGET CONAN_PKG::libmysqlclient PROPERTY INTERFACE_LINK_LIBRARIES ${CONAN_PACKAGE_TARGETS_LIBMYSQLCLIENT} ${_CONAN_PKG_LIBS_LIBMYSQLCLIENT_DEPENDENCIES}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LIBMYSQLCLIENT_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LIBMYSQLCLIENT_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_LIBMYSQLCLIENT_LIST}>

                                                                 $<$<CONFIG:Release>:${CONAN_PACKAGE_TARGETS_LIBMYSQLCLIENT_RELEASE} ${_CONAN_PKG_LIBS_LIBMYSQLCLIENT_DEPENDENCIES_RELEASE}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LIBMYSQLCLIENT_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LIBMYSQLCLIENT_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_LIBMYSQLCLIENT_RELEASE_LIST}>>

                                                                 $<$<CONFIG:RelWithDebInfo>:${CONAN_PACKAGE_TARGETS_LIBMYSQLCLIENT_RELWITHDEBINFO} ${_CONAN_PKG_LIBS_LIBMYSQLCLIENT_DEPENDENCIES_RELWITHDEBINFO}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LIBMYSQLCLIENT_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LIBMYSQLCLIENT_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_LIBMYSQLCLIENT_RELWITHDEBINFO_LIST}>>

                                                                 $<$<CONFIG:MinSizeRel>:${CONAN_PACKAGE_TARGETS_LIBMYSQLCLIENT_MINSIZEREL} ${_CONAN_PKG_LIBS_LIBMYSQLCLIENT_DEPENDENCIES_MINSIZEREL}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LIBMYSQLCLIENT_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LIBMYSQLCLIENT_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_LIBMYSQLCLIENT_MINSIZEREL_LIST}>>

                                                                 $<$<CONFIG:Debug>:${CONAN_PACKAGE_TARGETS_LIBMYSQLCLIENT_DEBUG} ${_CONAN_PKG_LIBS_LIBMYSQLCLIENT_DEPENDENCIES_DEBUG}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LIBMYSQLCLIENT_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LIBMYSQLCLIENT_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_LIBMYSQLCLIENT_DEBUG_LIST}>>)
    set_property(TARGET CONAN_PKG::libmysqlclient PROPERTY INTERFACE_INCLUDE_DIRECTORIES ${CONAN_INCLUDE_DIRS_LIBMYSQLCLIENT}
                                                                      $<$<CONFIG:Release>:${CONAN_INCLUDE_DIRS_LIBMYSQLCLIENT_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_INCLUDE_DIRS_LIBMYSQLCLIENT_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_INCLUDE_DIRS_LIBMYSQLCLIENT_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_INCLUDE_DIRS_LIBMYSQLCLIENT_DEBUG}>)
    set_property(TARGET CONAN_PKG::libmysqlclient PROPERTY INTERFACE_COMPILE_DEFINITIONS ${CONAN_COMPILE_DEFINITIONS_LIBMYSQLCLIENT}
                                                                      $<$<CONFIG:Release>:${CONAN_COMPILE_DEFINITIONS_LIBMYSQLCLIENT_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_COMPILE_DEFINITIONS_LIBMYSQLCLIENT_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_COMPILE_DEFINITIONS_LIBMYSQLCLIENT_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_COMPILE_DEFINITIONS_LIBMYSQLCLIENT_DEBUG}>)
    set_property(TARGET CONAN_PKG::libmysqlclient PROPERTY INTERFACE_COMPILE_OPTIONS ${CONAN_C_FLAGS_LIBMYSQLCLIENT_LIST} ${CONAN_CXX_FLAGS_LIBMYSQLCLIENT_LIST}
                                                                  $<$<CONFIG:Release>:${CONAN_C_FLAGS_LIBMYSQLCLIENT_RELEASE_LIST} ${CONAN_CXX_FLAGS_LIBMYSQLCLIENT_RELEASE_LIST}>
                                                                  $<$<CONFIG:RelWithDebInfo>:${CONAN_C_FLAGS_LIBMYSQLCLIENT_RELWITHDEBINFO_LIST} ${CONAN_CXX_FLAGS_LIBMYSQLCLIENT_RELWITHDEBINFO_LIST}>
                                                                  $<$<CONFIG:MinSizeRel>:${CONAN_C_FLAGS_LIBMYSQLCLIENT_MINSIZEREL_LIST} ${CONAN_CXX_FLAGS_LIBMYSQLCLIENT_MINSIZEREL_LIST}>
                                                                  $<$<CONFIG:Debug>:${CONAN_C_FLAGS_LIBMYSQLCLIENT_DEBUG_LIST}  ${CONAN_CXX_FLAGS_LIBMYSQLCLIENT_DEBUG_LIST}>)


    set(_CONAN_PKG_LIBS_ZLIB_DEPENDENCIES "${CONAN_SYSTEM_LIBS_ZLIB} ${CONAN_FRAMEWORKS_FOUND_ZLIB} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_ZLIB_DEPENDENCIES "${_CONAN_PKG_LIBS_ZLIB_DEPENDENCIES}")
    conan_package_library_targets("${CONAN_PKG_LIBS_ZLIB}" "${CONAN_LIB_DIRS_ZLIB}"
                                  CONAN_PACKAGE_TARGETS_ZLIB "${_CONAN_PKG_LIBS_ZLIB_DEPENDENCIES}"
                                  "" zlib)
    set(_CONAN_PKG_LIBS_ZLIB_DEPENDENCIES_DEBUG "${CONAN_SYSTEM_LIBS_ZLIB_DEBUG} ${CONAN_FRAMEWORKS_FOUND_ZLIB_DEBUG} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_ZLIB_DEPENDENCIES_DEBUG "${_CONAN_PKG_LIBS_ZLIB_DEPENDENCIES_DEBUG}")
    conan_package_library_targets("${CONAN_PKG_LIBS_ZLIB_DEBUG}" "${CONAN_LIB_DIRS_ZLIB_DEBUG}"
                                  CONAN_PACKAGE_TARGETS_ZLIB_DEBUG "${_CONAN_PKG_LIBS_ZLIB_DEPENDENCIES_DEBUG}"
                                  "debug" zlib)
    set(_CONAN_PKG_LIBS_ZLIB_DEPENDENCIES_RELEASE "${CONAN_SYSTEM_LIBS_ZLIB_RELEASE} ${CONAN_FRAMEWORKS_FOUND_ZLIB_RELEASE} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_ZLIB_DEPENDENCIES_RELEASE "${_CONAN_PKG_LIBS_ZLIB_DEPENDENCIES_RELEASE}")
    conan_package_library_targets("${CONAN_PKG_LIBS_ZLIB_RELEASE}" "${CONAN_LIB_DIRS_ZLIB_RELEASE}"
                                  CONAN_PACKAGE_TARGETS_ZLIB_RELEASE "${_CONAN_PKG_LIBS_ZLIB_DEPENDENCIES_RELEASE}"
                                  "release" zlib)
    set(_CONAN_PKG_LIBS_ZLIB_DEPENDENCIES_RELWITHDEBINFO "${CONAN_SYSTEM_LIBS_ZLIB_RELWITHDEBINFO} ${CONAN_FRAMEWORKS_FOUND_ZLIB_RELWITHDEBINFO} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_ZLIB_DEPENDENCIES_RELWITHDEBINFO "${_CONAN_PKG_LIBS_ZLIB_DEPENDENCIES_RELWITHDEBINFO}")
    conan_package_library_targets("${CONAN_PKG_LIBS_ZLIB_RELWITHDEBINFO}" "${CONAN_LIB_DIRS_ZLIB_RELWITHDEBINFO}"
                                  CONAN_PACKAGE_TARGETS_ZLIB_RELWITHDEBINFO "${_CONAN_PKG_LIBS_ZLIB_DEPENDENCIES_RELWITHDEBINFO}"
                                  "relwithdebinfo" zlib)
    set(_CONAN_PKG_LIBS_ZLIB_DEPENDENCIES_MINSIZEREL "${CONAN_SYSTEM_LIBS_ZLIB_MINSIZEREL} ${CONAN_FRAMEWORKS_FOUND_ZLIB_MINSIZEREL} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_ZLIB_DEPENDENCIES_MINSIZEREL "${_CONAN_PKG_LIBS_ZLIB_DEPENDENCIES_MINSIZEREL}")
    conan_package_library_targets("${CONAN_PKG_LIBS_ZLIB_MINSIZEREL}" "${CONAN_LIB_DIRS_ZLIB_MINSIZEREL}"
                                  CONAN_PACKAGE_TARGETS_ZLIB_MINSIZEREL "${_CONAN_PKG_LIBS_ZLIB_DEPENDENCIES_MINSIZEREL}"
                                  "minsizerel" zlib)

    add_library(CONAN_PKG::zlib INTERFACE IMPORTED)

    # Property INTERFACE_LINK_FLAGS do not work, necessary to add to INTERFACE_LINK_LIBRARIES
    set_property(TARGET CONAN_PKG::zlib PROPERTY INTERFACE_LINK_LIBRARIES ${CONAN_PACKAGE_TARGETS_ZLIB} ${_CONAN_PKG_LIBS_ZLIB_DEPENDENCIES}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_ZLIB_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_ZLIB_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_ZLIB_LIST}>

                                                                 $<$<CONFIG:Release>:${CONAN_PACKAGE_TARGETS_ZLIB_RELEASE} ${_CONAN_PKG_LIBS_ZLIB_DEPENDENCIES_RELEASE}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_ZLIB_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_ZLIB_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_ZLIB_RELEASE_LIST}>>

                                                                 $<$<CONFIG:RelWithDebInfo>:${CONAN_PACKAGE_TARGETS_ZLIB_RELWITHDEBINFO} ${_CONAN_PKG_LIBS_ZLIB_DEPENDENCIES_RELWITHDEBINFO}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_ZLIB_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_ZLIB_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_ZLIB_RELWITHDEBINFO_LIST}>>

                                                                 $<$<CONFIG:MinSizeRel>:${CONAN_PACKAGE_TARGETS_ZLIB_MINSIZEREL} ${_CONAN_PKG_LIBS_ZLIB_DEPENDENCIES_MINSIZEREL}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_ZLIB_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_ZLIB_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_ZLIB_MINSIZEREL_LIST}>>

                                                                 $<$<CONFIG:Debug>:${CONAN_PACKAGE_TARGETS_ZLIB_DEBUG} ${_CONAN_PKG_LIBS_ZLIB_DEPENDENCIES_DEBUG}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_ZLIB_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_ZLIB_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_ZLIB_DEBUG_LIST}>>)
    set_property(TARGET CONAN_PKG::zlib PROPERTY INTERFACE_INCLUDE_DIRECTORIES ${CONAN_INCLUDE_DIRS_ZLIB}
                                                                      $<$<CONFIG:Release>:${CONAN_INCLUDE_DIRS_ZLIB_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_INCLUDE_DIRS_ZLIB_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_INCLUDE_DIRS_ZLIB_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_INCLUDE_DIRS_ZLIB_DEBUG}>)
    set_property(TARGET CONAN_PKG::zlib PROPERTY INTERFACE_COMPILE_DEFINITIONS ${CONAN_COMPILE_DEFINITIONS_ZLIB}
                                                                      $<$<CONFIG:Release>:${CONAN_COMPILE_DEFINITIONS_ZLIB_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_COMPILE_DEFINITIONS_ZLIB_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_COMPILE_DEFINITIONS_ZLIB_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_COMPILE_DEFINITIONS_ZLIB_DEBUG}>)
    set_property(TARGET CONAN_PKG::zlib PROPERTY INTERFACE_COMPILE_OPTIONS ${CONAN_C_FLAGS_ZLIB_LIST} ${CONAN_CXX_FLAGS_ZLIB_LIST}
                                                                  $<$<CONFIG:Release>:${CONAN_C_FLAGS_ZLIB_RELEASE_LIST} ${CONAN_CXX_FLAGS_ZLIB_RELEASE_LIST}>
                                                                  $<$<CONFIG:RelWithDebInfo>:${CONAN_C_FLAGS_ZLIB_RELWITHDEBINFO_LIST} ${CONAN_CXX_FLAGS_ZLIB_RELWITHDEBINFO_LIST}>
                                                                  $<$<CONFIG:MinSizeRel>:${CONAN_C_FLAGS_ZLIB_MINSIZEREL_LIST} ${CONAN_CXX_FLAGS_ZLIB_MINSIZEREL_LIST}>
                                                                  $<$<CONFIG:Debug>:${CONAN_C_FLAGS_ZLIB_DEBUG_LIST}  ${CONAN_CXX_FLAGS_ZLIB_DEBUG_LIST}>)


    set(_CONAN_PKG_LIBS_BZIP2_DEPENDENCIES "${CONAN_SYSTEM_LIBS_BZIP2} ${CONAN_FRAMEWORKS_FOUND_BZIP2} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_BZIP2_DEPENDENCIES "${_CONAN_PKG_LIBS_BZIP2_DEPENDENCIES}")
    conan_package_library_targets("${CONAN_PKG_LIBS_BZIP2}" "${CONAN_LIB_DIRS_BZIP2}"
                                  CONAN_PACKAGE_TARGETS_BZIP2 "${_CONAN_PKG_LIBS_BZIP2_DEPENDENCIES}"
                                  "" bzip2)
    set(_CONAN_PKG_LIBS_BZIP2_DEPENDENCIES_DEBUG "${CONAN_SYSTEM_LIBS_BZIP2_DEBUG} ${CONAN_FRAMEWORKS_FOUND_BZIP2_DEBUG} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_BZIP2_DEPENDENCIES_DEBUG "${_CONAN_PKG_LIBS_BZIP2_DEPENDENCIES_DEBUG}")
    conan_package_library_targets("${CONAN_PKG_LIBS_BZIP2_DEBUG}" "${CONAN_LIB_DIRS_BZIP2_DEBUG}"
                                  CONAN_PACKAGE_TARGETS_BZIP2_DEBUG "${_CONAN_PKG_LIBS_BZIP2_DEPENDENCIES_DEBUG}"
                                  "debug" bzip2)
    set(_CONAN_PKG_LIBS_BZIP2_DEPENDENCIES_RELEASE "${CONAN_SYSTEM_LIBS_BZIP2_RELEASE} ${CONAN_FRAMEWORKS_FOUND_BZIP2_RELEASE} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_BZIP2_DEPENDENCIES_RELEASE "${_CONAN_PKG_LIBS_BZIP2_DEPENDENCIES_RELEASE}")
    conan_package_library_targets("${CONAN_PKG_LIBS_BZIP2_RELEASE}" "${CONAN_LIB_DIRS_BZIP2_RELEASE}"
                                  CONAN_PACKAGE_TARGETS_BZIP2_RELEASE "${_CONAN_PKG_LIBS_BZIP2_DEPENDENCIES_RELEASE}"
                                  "release" bzip2)
    set(_CONAN_PKG_LIBS_BZIP2_DEPENDENCIES_RELWITHDEBINFO "${CONAN_SYSTEM_LIBS_BZIP2_RELWITHDEBINFO} ${CONAN_FRAMEWORKS_FOUND_BZIP2_RELWITHDEBINFO} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_BZIP2_DEPENDENCIES_RELWITHDEBINFO "${_CONAN_PKG_LIBS_BZIP2_DEPENDENCIES_RELWITHDEBINFO}")
    conan_package_library_targets("${CONAN_PKG_LIBS_BZIP2_RELWITHDEBINFO}" "${CONAN_LIB_DIRS_BZIP2_RELWITHDEBINFO}"
                                  CONAN_PACKAGE_TARGETS_BZIP2_RELWITHDEBINFO "${_CONAN_PKG_LIBS_BZIP2_DEPENDENCIES_RELWITHDEBINFO}"
                                  "relwithdebinfo" bzip2)
    set(_CONAN_PKG_LIBS_BZIP2_DEPENDENCIES_MINSIZEREL "${CONAN_SYSTEM_LIBS_BZIP2_MINSIZEREL} ${CONAN_FRAMEWORKS_FOUND_BZIP2_MINSIZEREL} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_BZIP2_DEPENDENCIES_MINSIZEREL "${_CONAN_PKG_LIBS_BZIP2_DEPENDENCIES_MINSIZEREL}")
    conan_package_library_targets("${CONAN_PKG_LIBS_BZIP2_MINSIZEREL}" "${CONAN_LIB_DIRS_BZIP2_MINSIZEREL}"
                                  CONAN_PACKAGE_TARGETS_BZIP2_MINSIZEREL "${_CONAN_PKG_LIBS_BZIP2_DEPENDENCIES_MINSIZEREL}"
                                  "minsizerel" bzip2)

    add_library(CONAN_PKG::bzip2 INTERFACE IMPORTED)

    # Property INTERFACE_LINK_FLAGS do not work, necessary to add to INTERFACE_LINK_LIBRARIES
    set_property(TARGET CONAN_PKG::bzip2 PROPERTY INTERFACE_LINK_LIBRARIES ${CONAN_PACKAGE_TARGETS_BZIP2} ${_CONAN_PKG_LIBS_BZIP2_DEPENDENCIES}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_BZIP2_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_BZIP2_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_BZIP2_LIST}>

                                                                 $<$<CONFIG:Release>:${CONAN_PACKAGE_TARGETS_BZIP2_RELEASE} ${_CONAN_PKG_LIBS_BZIP2_DEPENDENCIES_RELEASE}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_BZIP2_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_BZIP2_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_BZIP2_RELEASE_LIST}>>

                                                                 $<$<CONFIG:RelWithDebInfo>:${CONAN_PACKAGE_TARGETS_BZIP2_RELWITHDEBINFO} ${_CONAN_PKG_LIBS_BZIP2_DEPENDENCIES_RELWITHDEBINFO}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_BZIP2_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_BZIP2_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_BZIP2_RELWITHDEBINFO_LIST}>>

                                                                 $<$<CONFIG:MinSizeRel>:${CONAN_PACKAGE_TARGETS_BZIP2_MINSIZEREL} ${_CONAN_PKG_LIBS_BZIP2_DEPENDENCIES_MINSIZEREL}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_BZIP2_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_BZIP2_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_BZIP2_MINSIZEREL_LIST}>>

                                                                 $<$<CONFIG:Debug>:${CONAN_PACKAGE_TARGETS_BZIP2_DEBUG} ${_CONAN_PKG_LIBS_BZIP2_DEPENDENCIES_DEBUG}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_BZIP2_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_BZIP2_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_BZIP2_DEBUG_LIST}>>)
    set_property(TARGET CONAN_PKG::bzip2 PROPERTY INTERFACE_INCLUDE_DIRECTORIES ${CONAN_INCLUDE_DIRS_BZIP2}
                                                                      $<$<CONFIG:Release>:${CONAN_INCLUDE_DIRS_BZIP2_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_INCLUDE_DIRS_BZIP2_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_INCLUDE_DIRS_BZIP2_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_INCLUDE_DIRS_BZIP2_DEBUG}>)
    set_property(TARGET CONAN_PKG::bzip2 PROPERTY INTERFACE_COMPILE_DEFINITIONS ${CONAN_COMPILE_DEFINITIONS_BZIP2}
                                                                      $<$<CONFIG:Release>:${CONAN_COMPILE_DEFINITIONS_BZIP2_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_COMPILE_DEFINITIONS_BZIP2_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_COMPILE_DEFINITIONS_BZIP2_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_COMPILE_DEFINITIONS_BZIP2_DEBUG}>)
    set_property(TARGET CONAN_PKG::bzip2 PROPERTY INTERFACE_COMPILE_OPTIONS ${CONAN_C_FLAGS_BZIP2_LIST} ${CONAN_CXX_FLAGS_BZIP2_LIST}
                                                                  $<$<CONFIG:Release>:${CONAN_C_FLAGS_BZIP2_RELEASE_LIST} ${CONAN_CXX_FLAGS_BZIP2_RELEASE_LIST}>
                                                                  $<$<CONFIG:RelWithDebInfo>:${CONAN_C_FLAGS_BZIP2_RELWITHDEBINFO_LIST} ${CONAN_CXX_FLAGS_BZIP2_RELWITHDEBINFO_LIST}>
                                                                  $<$<CONFIG:MinSizeRel>:${CONAN_C_FLAGS_BZIP2_MINSIZEREL_LIST} ${CONAN_CXX_FLAGS_BZIP2_MINSIZEREL_LIST}>
                                                                  $<$<CONFIG:Debug>:${CONAN_C_FLAGS_BZIP2_DEBUG_LIST}  ${CONAN_CXX_FLAGS_BZIP2_DEBUG_LIST}>)


    set(_CONAN_PKG_LIBS_LIBBACKTRACE_DEPENDENCIES "${CONAN_SYSTEM_LIBS_LIBBACKTRACE} ${CONAN_FRAMEWORKS_FOUND_LIBBACKTRACE} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_LIBBACKTRACE_DEPENDENCIES "${_CONAN_PKG_LIBS_LIBBACKTRACE_DEPENDENCIES}")
    conan_package_library_targets("${CONAN_PKG_LIBS_LIBBACKTRACE}" "${CONAN_LIB_DIRS_LIBBACKTRACE}"
                                  CONAN_PACKAGE_TARGETS_LIBBACKTRACE "${_CONAN_PKG_LIBS_LIBBACKTRACE_DEPENDENCIES}"
                                  "" libbacktrace)
    set(_CONAN_PKG_LIBS_LIBBACKTRACE_DEPENDENCIES_DEBUG "${CONAN_SYSTEM_LIBS_LIBBACKTRACE_DEBUG} ${CONAN_FRAMEWORKS_FOUND_LIBBACKTRACE_DEBUG} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_LIBBACKTRACE_DEPENDENCIES_DEBUG "${_CONAN_PKG_LIBS_LIBBACKTRACE_DEPENDENCIES_DEBUG}")
    conan_package_library_targets("${CONAN_PKG_LIBS_LIBBACKTRACE_DEBUG}" "${CONAN_LIB_DIRS_LIBBACKTRACE_DEBUG}"
                                  CONAN_PACKAGE_TARGETS_LIBBACKTRACE_DEBUG "${_CONAN_PKG_LIBS_LIBBACKTRACE_DEPENDENCIES_DEBUG}"
                                  "debug" libbacktrace)
    set(_CONAN_PKG_LIBS_LIBBACKTRACE_DEPENDENCIES_RELEASE "${CONAN_SYSTEM_LIBS_LIBBACKTRACE_RELEASE} ${CONAN_FRAMEWORKS_FOUND_LIBBACKTRACE_RELEASE} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_LIBBACKTRACE_DEPENDENCIES_RELEASE "${_CONAN_PKG_LIBS_LIBBACKTRACE_DEPENDENCIES_RELEASE}")
    conan_package_library_targets("${CONAN_PKG_LIBS_LIBBACKTRACE_RELEASE}" "${CONAN_LIB_DIRS_LIBBACKTRACE_RELEASE}"
                                  CONAN_PACKAGE_TARGETS_LIBBACKTRACE_RELEASE "${_CONAN_PKG_LIBS_LIBBACKTRACE_DEPENDENCIES_RELEASE}"
                                  "release" libbacktrace)
    set(_CONAN_PKG_LIBS_LIBBACKTRACE_DEPENDENCIES_RELWITHDEBINFO "${CONAN_SYSTEM_LIBS_LIBBACKTRACE_RELWITHDEBINFO} ${CONAN_FRAMEWORKS_FOUND_LIBBACKTRACE_RELWITHDEBINFO} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_LIBBACKTRACE_DEPENDENCIES_RELWITHDEBINFO "${_CONAN_PKG_LIBS_LIBBACKTRACE_DEPENDENCIES_RELWITHDEBINFO}")
    conan_package_library_targets("${CONAN_PKG_LIBS_LIBBACKTRACE_RELWITHDEBINFO}" "${CONAN_LIB_DIRS_LIBBACKTRACE_RELWITHDEBINFO}"
                                  CONAN_PACKAGE_TARGETS_LIBBACKTRACE_RELWITHDEBINFO "${_CONAN_PKG_LIBS_LIBBACKTRACE_DEPENDENCIES_RELWITHDEBINFO}"
                                  "relwithdebinfo" libbacktrace)
    set(_CONAN_PKG_LIBS_LIBBACKTRACE_DEPENDENCIES_MINSIZEREL "${CONAN_SYSTEM_LIBS_LIBBACKTRACE_MINSIZEREL} ${CONAN_FRAMEWORKS_FOUND_LIBBACKTRACE_MINSIZEREL} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_LIBBACKTRACE_DEPENDENCIES_MINSIZEREL "${_CONAN_PKG_LIBS_LIBBACKTRACE_DEPENDENCIES_MINSIZEREL}")
    conan_package_library_targets("${CONAN_PKG_LIBS_LIBBACKTRACE_MINSIZEREL}" "${CONAN_LIB_DIRS_LIBBACKTRACE_MINSIZEREL}"
                                  CONAN_PACKAGE_TARGETS_LIBBACKTRACE_MINSIZEREL "${_CONAN_PKG_LIBS_LIBBACKTRACE_DEPENDENCIES_MINSIZEREL}"
                                  "minsizerel" libbacktrace)

    add_library(CONAN_PKG::libbacktrace INTERFACE IMPORTED)

    # Property INTERFACE_LINK_FLAGS do not work, necessary to add to INTERFACE_LINK_LIBRARIES
    set_property(TARGET CONAN_PKG::libbacktrace PROPERTY INTERFACE_LINK_LIBRARIES ${CONAN_PACKAGE_TARGETS_LIBBACKTRACE} ${_CONAN_PKG_LIBS_LIBBACKTRACE_DEPENDENCIES}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LIBBACKTRACE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LIBBACKTRACE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_LIBBACKTRACE_LIST}>

                                                                 $<$<CONFIG:Release>:${CONAN_PACKAGE_TARGETS_LIBBACKTRACE_RELEASE} ${_CONAN_PKG_LIBS_LIBBACKTRACE_DEPENDENCIES_RELEASE}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LIBBACKTRACE_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LIBBACKTRACE_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_LIBBACKTRACE_RELEASE_LIST}>>

                                                                 $<$<CONFIG:RelWithDebInfo>:${CONAN_PACKAGE_TARGETS_LIBBACKTRACE_RELWITHDEBINFO} ${_CONAN_PKG_LIBS_LIBBACKTRACE_DEPENDENCIES_RELWITHDEBINFO}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LIBBACKTRACE_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LIBBACKTRACE_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_LIBBACKTRACE_RELWITHDEBINFO_LIST}>>

                                                                 $<$<CONFIG:MinSizeRel>:${CONAN_PACKAGE_TARGETS_LIBBACKTRACE_MINSIZEREL} ${_CONAN_PKG_LIBS_LIBBACKTRACE_DEPENDENCIES_MINSIZEREL}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LIBBACKTRACE_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LIBBACKTRACE_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_LIBBACKTRACE_MINSIZEREL_LIST}>>

                                                                 $<$<CONFIG:Debug>:${CONAN_PACKAGE_TARGETS_LIBBACKTRACE_DEBUG} ${_CONAN_PKG_LIBS_LIBBACKTRACE_DEPENDENCIES_DEBUG}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LIBBACKTRACE_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LIBBACKTRACE_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_LIBBACKTRACE_DEBUG_LIST}>>)
    set_property(TARGET CONAN_PKG::libbacktrace PROPERTY INTERFACE_INCLUDE_DIRECTORIES ${CONAN_INCLUDE_DIRS_LIBBACKTRACE}
                                                                      $<$<CONFIG:Release>:${CONAN_INCLUDE_DIRS_LIBBACKTRACE_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_INCLUDE_DIRS_LIBBACKTRACE_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_INCLUDE_DIRS_LIBBACKTRACE_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_INCLUDE_DIRS_LIBBACKTRACE_DEBUG}>)
    set_property(TARGET CONAN_PKG::libbacktrace PROPERTY INTERFACE_COMPILE_DEFINITIONS ${CONAN_COMPILE_DEFINITIONS_LIBBACKTRACE}
                                                                      $<$<CONFIG:Release>:${CONAN_COMPILE_DEFINITIONS_LIBBACKTRACE_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_COMPILE_DEFINITIONS_LIBBACKTRACE_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_COMPILE_DEFINITIONS_LIBBACKTRACE_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_COMPILE_DEFINITIONS_LIBBACKTRACE_DEBUG}>)
    set_property(TARGET CONAN_PKG::libbacktrace PROPERTY INTERFACE_COMPILE_OPTIONS ${CONAN_C_FLAGS_LIBBACKTRACE_LIST} ${CONAN_CXX_FLAGS_LIBBACKTRACE_LIST}
                                                                  $<$<CONFIG:Release>:${CONAN_C_FLAGS_LIBBACKTRACE_RELEASE_LIST} ${CONAN_CXX_FLAGS_LIBBACKTRACE_RELEASE_LIST}>
                                                                  $<$<CONFIG:RelWithDebInfo>:${CONAN_C_FLAGS_LIBBACKTRACE_RELWITHDEBINFO_LIST} ${CONAN_CXX_FLAGS_LIBBACKTRACE_RELWITHDEBINFO_LIST}>
                                                                  $<$<CONFIG:MinSizeRel>:${CONAN_C_FLAGS_LIBBACKTRACE_MINSIZEREL_LIST} ${CONAN_CXX_FLAGS_LIBBACKTRACE_MINSIZEREL_LIST}>
                                                                  $<$<CONFIG:Debug>:${CONAN_C_FLAGS_LIBBACKTRACE_DEBUG_LIST}  ${CONAN_CXX_FLAGS_LIBBACKTRACE_DEBUG_LIST}>)


    set(_CONAN_PKG_LIBS_OPENSSL_DEPENDENCIES "${CONAN_SYSTEM_LIBS_OPENSSL} ${CONAN_FRAMEWORKS_FOUND_OPENSSL} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_OPENSSL_DEPENDENCIES "${_CONAN_PKG_LIBS_OPENSSL_DEPENDENCIES}")
    conan_package_library_targets("${CONAN_PKG_LIBS_OPENSSL}" "${CONAN_LIB_DIRS_OPENSSL}"
                                  CONAN_PACKAGE_TARGETS_OPENSSL "${_CONAN_PKG_LIBS_OPENSSL_DEPENDENCIES}"
                                  "" openssl)
    set(_CONAN_PKG_LIBS_OPENSSL_DEPENDENCIES_DEBUG "${CONAN_SYSTEM_LIBS_OPENSSL_DEBUG} ${CONAN_FRAMEWORKS_FOUND_OPENSSL_DEBUG} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_OPENSSL_DEPENDENCIES_DEBUG "${_CONAN_PKG_LIBS_OPENSSL_DEPENDENCIES_DEBUG}")
    conan_package_library_targets("${CONAN_PKG_LIBS_OPENSSL_DEBUG}" "${CONAN_LIB_DIRS_OPENSSL_DEBUG}"
                                  CONAN_PACKAGE_TARGETS_OPENSSL_DEBUG "${_CONAN_PKG_LIBS_OPENSSL_DEPENDENCIES_DEBUG}"
                                  "debug" openssl)
    set(_CONAN_PKG_LIBS_OPENSSL_DEPENDENCIES_RELEASE "${CONAN_SYSTEM_LIBS_OPENSSL_RELEASE} ${CONAN_FRAMEWORKS_FOUND_OPENSSL_RELEASE} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_OPENSSL_DEPENDENCIES_RELEASE "${_CONAN_PKG_LIBS_OPENSSL_DEPENDENCIES_RELEASE}")
    conan_package_library_targets("${CONAN_PKG_LIBS_OPENSSL_RELEASE}" "${CONAN_LIB_DIRS_OPENSSL_RELEASE}"
                                  CONAN_PACKAGE_TARGETS_OPENSSL_RELEASE "${_CONAN_PKG_LIBS_OPENSSL_DEPENDENCIES_RELEASE}"
                                  "release" openssl)
    set(_CONAN_PKG_LIBS_OPENSSL_DEPENDENCIES_RELWITHDEBINFO "${CONAN_SYSTEM_LIBS_OPENSSL_RELWITHDEBINFO} ${CONAN_FRAMEWORKS_FOUND_OPENSSL_RELWITHDEBINFO} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_OPENSSL_DEPENDENCIES_RELWITHDEBINFO "${_CONAN_PKG_LIBS_OPENSSL_DEPENDENCIES_RELWITHDEBINFO}")
    conan_package_library_targets("${CONAN_PKG_LIBS_OPENSSL_RELWITHDEBINFO}" "${CONAN_LIB_DIRS_OPENSSL_RELWITHDEBINFO}"
                                  CONAN_PACKAGE_TARGETS_OPENSSL_RELWITHDEBINFO "${_CONAN_PKG_LIBS_OPENSSL_DEPENDENCIES_RELWITHDEBINFO}"
                                  "relwithdebinfo" openssl)
    set(_CONAN_PKG_LIBS_OPENSSL_DEPENDENCIES_MINSIZEREL "${CONAN_SYSTEM_LIBS_OPENSSL_MINSIZEREL} ${CONAN_FRAMEWORKS_FOUND_OPENSSL_MINSIZEREL} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_OPENSSL_DEPENDENCIES_MINSIZEREL "${_CONAN_PKG_LIBS_OPENSSL_DEPENDENCIES_MINSIZEREL}")
    conan_package_library_targets("${CONAN_PKG_LIBS_OPENSSL_MINSIZEREL}" "${CONAN_LIB_DIRS_OPENSSL_MINSIZEREL}"
                                  CONAN_PACKAGE_TARGETS_OPENSSL_MINSIZEREL "${_CONAN_PKG_LIBS_OPENSSL_DEPENDENCIES_MINSIZEREL}"
                                  "minsizerel" openssl)

    add_library(CONAN_PKG::openssl INTERFACE IMPORTED)

    # Property INTERFACE_LINK_FLAGS do not work, necessary to add to INTERFACE_LINK_LIBRARIES
    set_property(TARGET CONAN_PKG::openssl PROPERTY INTERFACE_LINK_LIBRARIES ${CONAN_PACKAGE_TARGETS_OPENSSL} ${_CONAN_PKG_LIBS_OPENSSL_DEPENDENCIES}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_OPENSSL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_OPENSSL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_OPENSSL_LIST}>

                                                                 $<$<CONFIG:Release>:${CONAN_PACKAGE_TARGETS_OPENSSL_RELEASE} ${_CONAN_PKG_LIBS_OPENSSL_DEPENDENCIES_RELEASE}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_OPENSSL_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_OPENSSL_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_OPENSSL_RELEASE_LIST}>>

                                                                 $<$<CONFIG:RelWithDebInfo>:${CONAN_PACKAGE_TARGETS_OPENSSL_RELWITHDEBINFO} ${_CONAN_PKG_LIBS_OPENSSL_DEPENDENCIES_RELWITHDEBINFO}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_OPENSSL_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_OPENSSL_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_OPENSSL_RELWITHDEBINFO_LIST}>>

                                                                 $<$<CONFIG:MinSizeRel>:${CONAN_PACKAGE_TARGETS_OPENSSL_MINSIZEREL} ${_CONAN_PKG_LIBS_OPENSSL_DEPENDENCIES_MINSIZEREL}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_OPENSSL_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_OPENSSL_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_OPENSSL_MINSIZEREL_LIST}>>

                                                                 $<$<CONFIG:Debug>:${CONAN_PACKAGE_TARGETS_OPENSSL_DEBUG} ${_CONAN_PKG_LIBS_OPENSSL_DEPENDENCIES_DEBUG}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_OPENSSL_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_OPENSSL_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_OPENSSL_DEBUG_LIST}>>)
    set_property(TARGET CONAN_PKG::openssl PROPERTY INTERFACE_INCLUDE_DIRECTORIES ${CONAN_INCLUDE_DIRS_OPENSSL}
                                                                      $<$<CONFIG:Release>:${CONAN_INCLUDE_DIRS_OPENSSL_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_INCLUDE_DIRS_OPENSSL_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_INCLUDE_DIRS_OPENSSL_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_INCLUDE_DIRS_OPENSSL_DEBUG}>)
    set_property(TARGET CONAN_PKG::openssl PROPERTY INTERFACE_COMPILE_DEFINITIONS ${CONAN_COMPILE_DEFINITIONS_OPENSSL}
                                                                      $<$<CONFIG:Release>:${CONAN_COMPILE_DEFINITIONS_OPENSSL_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_COMPILE_DEFINITIONS_OPENSSL_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_COMPILE_DEFINITIONS_OPENSSL_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_COMPILE_DEFINITIONS_OPENSSL_DEBUG}>)
    set_property(TARGET CONAN_PKG::openssl PROPERTY INTERFACE_COMPILE_OPTIONS ${CONAN_C_FLAGS_OPENSSL_LIST} ${CONAN_CXX_FLAGS_OPENSSL_LIST}
                                                                  $<$<CONFIG:Release>:${CONAN_C_FLAGS_OPENSSL_RELEASE_LIST} ${CONAN_CXX_FLAGS_OPENSSL_RELEASE_LIST}>
                                                                  $<$<CONFIG:RelWithDebInfo>:${CONAN_C_FLAGS_OPENSSL_RELWITHDEBINFO_LIST} ${CONAN_CXX_FLAGS_OPENSSL_RELWITHDEBINFO_LIST}>
                                                                  $<$<CONFIG:MinSizeRel>:${CONAN_C_FLAGS_OPENSSL_MINSIZEREL_LIST} ${CONAN_CXX_FLAGS_OPENSSL_MINSIZEREL_LIST}>
                                                                  $<$<CONFIG:Debug>:${CONAN_C_FLAGS_OPENSSL_DEBUG_LIST}  ${CONAN_CXX_FLAGS_OPENSSL_DEBUG_LIST}>)


    set(_CONAN_PKG_LIBS_ZSTD_DEPENDENCIES "${CONAN_SYSTEM_LIBS_ZSTD} ${CONAN_FRAMEWORKS_FOUND_ZSTD} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_ZSTD_DEPENDENCIES "${_CONAN_PKG_LIBS_ZSTD_DEPENDENCIES}")
    conan_package_library_targets("${CONAN_PKG_LIBS_ZSTD}" "${CONAN_LIB_DIRS_ZSTD}"
                                  CONAN_PACKAGE_TARGETS_ZSTD "${_CONAN_PKG_LIBS_ZSTD_DEPENDENCIES}"
                                  "" zstd)
    set(_CONAN_PKG_LIBS_ZSTD_DEPENDENCIES_DEBUG "${CONAN_SYSTEM_LIBS_ZSTD_DEBUG} ${CONAN_FRAMEWORKS_FOUND_ZSTD_DEBUG} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_ZSTD_DEPENDENCIES_DEBUG "${_CONAN_PKG_LIBS_ZSTD_DEPENDENCIES_DEBUG}")
    conan_package_library_targets("${CONAN_PKG_LIBS_ZSTD_DEBUG}" "${CONAN_LIB_DIRS_ZSTD_DEBUG}"
                                  CONAN_PACKAGE_TARGETS_ZSTD_DEBUG "${_CONAN_PKG_LIBS_ZSTD_DEPENDENCIES_DEBUG}"
                                  "debug" zstd)
    set(_CONAN_PKG_LIBS_ZSTD_DEPENDENCIES_RELEASE "${CONAN_SYSTEM_LIBS_ZSTD_RELEASE} ${CONAN_FRAMEWORKS_FOUND_ZSTD_RELEASE} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_ZSTD_DEPENDENCIES_RELEASE "${_CONAN_PKG_LIBS_ZSTD_DEPENDENCIES_RELEASE}")
    conan_package_library_targets("${CONAN_PKG_LIBS_ZSTD_RELEASE}" "${CONAN_LIB_DIRS_ZSTD_RELEASE}"
                                  CONAN_PACKAGE_TARGETS_ZSTD_RELEASE "${_CONAN_PKG_LIBS_ZSTD_DEPENDENCIES_RELEASE}"
                                  "release" zstd)
    set(_CONAN_PKG_LIBS_ZSTD_DEPENDENCIES_RELWITHDEBINFO "${CONAN_SYSTEM_LIBS_ZSTD_RELWITHDEBINFO} ${CONAN_FRAMEWORKS_FOUND_ZSTD_RELWITHDEBINFO} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_ZSTD_DEPENDENCIES_RELWITHDEBINFO "${_CONAN_PKG_LIBS_ZSTD_DEPENDENCIES_RELWITHDEBINFO}")
    conan_package_library_targets("${CONAN_PKG_LIBS_ZSTD_RELWITHDEBINFO}" "${CONAN_LIB_DIRS_ZSTD_RELWITHDEBINFO}"
                                  CONAN_PACKAGE_TARGETS_ZSTD_RELWITHDEBINFO "${_CONAN_PKG_LIBS_ZSTD_DEPENDENCIES_RELWITHDEBINFO}"
                                  "relwithdebinfo" zstd)
    set(_CONAN_PKG_LIBS_ZSTD_DEPENDENCIES_MINSIZEREL "${CONAN_SYSTEM_LIBS_ZSTD_MINSIZEREL} ${CONAN_FRAMEWORKS_FOUND_ZSTD_MINSIZEREL} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_ZSTD_DEPENDENCIES_MINSIZEREL "${_CONAN_PKG_LIBS_ZSTD_DEPENDENCIES_MINSIZEREL}")
    conan_package_library_targets("${CONAN_PKG_LIBS_ZSTD_MINSIZEREL}" "${CONAN_LIB_DIRS_ZSTD_MINSIZEREL}"
                                  CONAN_PACKAGE_TARGETS_ZSTD_MINSIZEREL "${_CONAN_PKG_LIBS_ZSTD_DEPENDENCIES_MINSIZEREL}"
                                  "minsizerel" zstd)

    add_library(CONAN_PKG::zstd INTERFACE IMPORTED)

    # Property INTERFACE_LINK_FLAGS do not work, necessary to add to INTERFACE_LINK_LIBRARIES
    set_property(TARGET CONAN_PKG::zstd PROPERTY INTERFACE_LINK_LIBRARIES ${CONAN_PACKAGE_TARGETS_ZSTD} ${_CONAN_PKG_LIBS_ZSTD_DEPENDENCIES}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_ZSTD_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_ZSTD_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_ZSTD_LIST}>

                                                                 $<$<CONFIG:Release>:${CONAN_PACKAGE_TARGETS_ZSTD_RELEASE} ${_CONAN_PKG_LIBS_ZSTD_DEPENDENCIES_RELEASE}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_ZSTD_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_ZSTD_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_ZSTD_RELEASE_LIST}>>

                                                                 $<$<CONFIG:RelWithDebInfo>:${CONAN_PACKAGE_TARGETS_ZSTD_RELWITHDEBINFO} ${_CONAN_PKG_LIBS_ZSTD_DEPENDENCIES_RELWITHDEBINFO}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_ZSTD_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_ZSTD_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_ZSTD_RELWITHDEBINFO_LIST}>>

                                                                 $<$<CONFIG:MinSizeRel>:${CONAN_PACKAGE_TARGETS_ZSTD_MINSIZEREL} ${_CONAN_PKG_LIBS_ZSTD_DEPENDENCIES_MINSIZEREL}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_ZSTD_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_ZSTD_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_ZSTD_MINSIZEREL_LIST}>>

                                                                 $<$<CONFIG:Debug>:${CONAN_PACKAGE_TARGETS_ZSTD_DEBUG} ${_CONAN_PKG_LIBS_ZSTD_DEPENDENCIES_DEBUG}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_ZSTD_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_ZSTD_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_ZSTD_DEBUG_LIST}>>)
    set_property(TARGET CONAN_PKG::zstd PROPERTY INTERFACE_INCLUDE_DIRECTORIES ${CONAN_INCLUDE_DIRS_ZSTD}
                                                                      $<$<CONFIG:Release>:${CONAN_INCLUDE_DIRS_ZSTD_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_INCLUDE_DIRS_ZSTD_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_INCLUDE_DIRS_ZSTD_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_INCLUDE_DIRS_ZSTD_DEBUG}>)
    set_property(TARGET CONAN_PKG::zstd PROPERTY INTERFACE_COMPILE_DEFINITIONS ${CONAN_COMPILE_DEFINITIONS_ZSTD}
                                                                      $<$<CONFIG:Release>:${CONAN_COMPILE_DEFINITIONS_ZSTD_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_COMPILE_DEFINITIONS_ZSTD_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_COMPILE_DEFINITIONS_ZSTD_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_COMPILE_DEFINITIONS_ZSTD_DEBUG}>)
    set_property(TARGET CONAN_PKG::zstd PROPERTY INTERFACE_COMPILE_OPTIONS ${CONAN_C_FLAGS_ZSTD_LIST} ${CONAN_CXX_FLAGS_ZSTD_LIST}
                                                                  $<$<CONFIG:Release>:${CONAN_C_FLAGS_ZSTD_RELEASE_LIST} ${CONAN_CXX_FLAGS_ZSTD_RELEASE_LIST}>
                                                                  $<$<CONFIG:RelWithDebInfo>:${CONAN_C_FLAGS_ZSTD_RELWITHDEBINFO_LIST} ${CONAN_CXX_FLAGS_ZSTD_RELWITHDEBINFO_LIST}>
                                                                  $<$<CONFIG:MinSizeRel>:${CONAN_C_FLAGS_ZSTD_MINSIZEREL_LIST} ${CONAN_CXX_FLAGS_ZSTD_MINSIZEREL_LIST}>
                                                                  $<$<CONFIG:Debug>:${CONAN_C_FLAGS_ZSTD_DEBUG_LIST}  ${CONAN_CXX_FLAGS_ZSTD_DEBUG_LIST}>)


    set(_CONAN_PKG_LIBS_LZ4_DEPENDENCIES "${CONAN_SYSTEM_LIBS_LZ4} ${CONAN_FRAMEWORKS_FOUND_LZ4} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_LZ4_DEPENDENCIES "${_CONAN_PKG_LIBS_LZ4_DEPENDENCIES}")
    conan_package_library_targets("${CONAN_PKG_LIBS_LZ4}" "${CONAN_LIB_DIRS_LZ4}"
                                  CONAN_PACKAGE_TARGETS_LZ4 "${_CONAN_PKG_LIBS_LZ4_DEPENDENCIES}"
                                  "" lz4)
    set(_CONAN_PKG_LIBS_LZ4_DEPENDENCIES_DEBUG "${CONAN_SYSTEM_LIBS_LZ4_DEBUG} ${CONAN_FRAMEWORKS_FOUND_LZ4_DEBUG} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_LZ4_DEPENDENCIES_DEBUG "${_CONAN_PKG_LIBS_LZ4_DEPENDENCIES_DEBUG}")
    conan_package_library_targets("${CONAN_PKG_LIBS_LZ4_DEBUG}" "${CONAN_LIB_DIRS_LZ4_DEBUG}"
                                  CONAN_PACKAGE_TARGETS_LZ4_DEBUG "${_CONAN_PKG_LIBS_LZ4_DEPENDENCIES_DEBUG}"
                                  "debug" lz4)
    set(_CONAN_PKG_LIBS_LZ4_DEPENDENCIES_RELEASE "${CONAN_SYSTEM_LIBS_LZ4_RELEASE} ${CONAN_FRAMEWORKS_FOUND_LZ4_RELEASE} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_LZ4_DEPENDENCIES_RELEASE "${_CONAN_PKG_LIBS_LZ4_DEPENDENCIES_RELEASE}")
    conan_package_library_targets("${CONAN_PKG_LIBS_LZ4_RELEASE}" "${CONAN_LIB_DIRS_LZ4_RELEASE}"
                                  CONAN_PACKAGE_TARGETS_LZ4_RELEASE "${_CONAN_PKG_LIBS_LZ4_DEPENDENCIES_RELEASE}"
                                  "release" lz4)
    set(_CONAN_PKG_LIBS_LZ4_DEPENDENCIES_RELWITHDEBINFO "${CONAN_SYSTEM_LIBS_LZ4_RELWITHDEBINFO} ${CONAN_FRAMEWORKS_FOUND_LZ4_RELWITHDEBINFO} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_LZ4_DEPENDENCIES_RELWITHDEBINFO "${_CONAN_PKG_LIBS_LZ4_DEPENDENCIES_RELWITHDEBINFO}")
    conan_package_library_targets("${CONAN_PKG_LIBS_LZ4_RELWITHDEBINFO}" "${CONAN_LIB_DIRS_LZ4_RELWITHDEBINFO}"
                                  CONAN_PACKAGE_TARGETS_LZ4_RELWITHDEBINFO "${_CONAN_PKG_LIBS_LZ4_DEPENDENCIES_RELWITHDEBINFO}"
                                  "relwithdebinfo" lz4)
    set(_CONAN_PKG_LIBS_LZ4_DEPENDENCIES_MINSIZEREL "${CONAN_SYSTEM_LIBS_LZ4_MINSIZEREL} ${CONAN_FRAMEWORKS_FOUND_LZ4_MINSIZEREL} ")
    string(REPLACE " " ";" _CONAN_PKG_LIBS_LZ4_DEPENDENCIES_MINSIZEREL "${_CONAN_PKG_LIBS_LZ4_DEPENDENCIES_MINSIZEREL}")
    conan_package_library_targets("${CONAN_PKG_LIBS_LZ4_MINSIZEREL}" "${CONAN_LIB_DIRS_LZ4_MINSIZEREL}"
                                  CONAN_PACKAGE_TARGETS_LZ4_MINSIZEREL "${_CONAN_PKG_LIBS_LZ4_DEPENDENCIES_MINSIZEREL}"
                                  "minsizerel" lz4)

    add_library(CONAN_PKG::lz4 INTERFACE IMPORTED)

    # Property INTERFACE_LINK_FLAGS do not work, necessary to add to INTERFACE_LINK_LIBRARIES
    set_property(TARGET CONAN_PKG::lz4 PROPERTY INTERFACE_LINK_LIBRARIES ${CONAN_PACKAGE_TARGETS_LZ4} ${_CONAN_PKG_LIBS_LZ4_DEPENDENCIES}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LZ4_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LZ4_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_LZ4_LIST}>

                                                                 $<$<CONFIG:Release>:${CONAN_PACKAGE_TARGETS_LZ4_RELEASE} ${_CONAN_PKG_LIBS_LZ4_DEPENDENCIES_RELEASE}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LZ4_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LZ4_RELEASE_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_LZ4_RELEASE_LIST}>>

                                                                 $<$<CONFIG:RelWithDebInfo>:${CONAN_PACKAGE_TARGETS_LZ4_RELWITHDEBINFO} ${_CONAN_PKG_LIBS_LZ4_DEPENDENCIES_RELWITHDEBINFO}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LZ4_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LZ4_RELWITHDEBINFO_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_LZ4_RELWITHDEBINFO_LIST}>>

                                                                 $<$<CONFIG:MinSizeRel>:${CONAN_PACKAGE_TARGETS_LZ4_MINSIZEREL} ${_CONAN_PKG_LIBS_LZ4_DEPENDENCIES_MINSIZEREL}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LZ4_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LZ4_MINSIZEREL_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_LZ4_MINSIZEREL_LIST}>>

                                                                 $<$<CONFIG:Debug>:${CONAN_PACKAGE_TARGETS_LZ4_DEBUG} ${_CONAN_PKG_LIBS_LZ4_DEPENDENCIES_DEBUG}
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,SHARED_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LZ4_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,MODULE_LIBRARY>:${CONAN_SHARED_LINKER_FLAGS_LZ4_DEBUG_LIST}>
                                                                 $<$<STREQUAL:$<TARGET_PROPERTY:TYPE>,EXECUTABLE>:${CONAN_EXE_LINKER_FLAGS_LZ4_DEBUG_LIST}>>)
    set_property(TARGET CONAN_PKG::lz4 PROPERTY INTERFACE_INCLUDE_DIRECTORIES ${CONAN_INCLUDE_DIRS_LZ4}
                                                                      $<$<CONFIG:Release>:${CONAN_INCLUDE_DIRS_LZ4_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_INCLUDE_DIRS_LZ4_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_INCLUDE_DIRS_LZ4_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_INCLUDE_DIRS_LZ4_DEBUG}>)
    set_property(TARGET CONAN_PKG::lz4 PROPERTY INTERFACE_COMPILE_DEFINITIONS ${CONAN_COMPILE_DEFINITIONS_LZ4}
                                                                      $<$<CONFIG:Release>:${CONAN_COMPILE_DEFINITIONS_LZ4_RELEASE}>
                                                                      $<$<CONFIG:RelWithDebInfo>:${CONAN_COMPILE_DEFINITIONS_LZ4_RELWITHDEBINFO}>
                                                                      $<$<CONFIG:MinSizeRel>:${CONAN_COMPILE_DEFINITIONS_LZ4_MINSIZEREL}>
                                                                      $<$<CONFIG:Debug>:${CONAN_COMPILE_DEFINITIONS_LZ4_DEBUG}>)
    set_property(TARGET CONAN_PKG::lz4 PROPERTY INTERFACE_COMPILE_OPTIONS ${CONAN_C_FLAGS_LZ4_LIST} ${CONAN_CXX_FLAGS_LZ4_LIST}
                                                                  $<$<CONFIG:Release>:${CONAN_C_FLAGS_LZ4_RELEASE_LIST} ${CONAN_CXX_FLAGS_LZ4_RELEASE_LIST}>
                                                                  $<$<CONFIG:RelWithDebInfo>:${CONAN_C_FLAGS_LZ4_RELWITHDEBINFO_LIST} ${CONAN_CXX_FLAGS_LZ4_RELWITHDEBINFO_LIST}>
                                                                  $<$<CONFIG:MinSizeRel>:${CONAN_C_FLAGS_LZ4_MINSIZEREL_LIST} ${CONAN_CXX_FLAGS_LZ4_MINSIZEREL_LIST}>
                                                                  $<$<CONFIG:Debug>:${CONAN_C_FLAGS_LZ4_DEBUG_LIST}  ${CONAN_CXX_FLAGS_LZ4_DEBUG_LIST}>)

    set(CONAN_TARGETS CONAN_PKG::cmake-common-options CONAN_PKG::boost-ext-ut CONAN_PKG::event-manager-models CONAN_PKG::mongodb-obspher CONAN_PKG::mutex-manager-module CONAN_PKG::api-core CONAN_PKG::database-mongodb CONAN_PKG::hours-manager-module CONAN_PKG::rapidjson CONAN_PKG::mysql-obspher CONAN_PKG::mongo-c-driver CONAN_PKG::date CONAN_PKG::database-sql CONAN_PKG::snappy CONAN_PKG::icu CONAN_PKG::libcurl CONAN_PKG::boost CONAN_PKG::libmysqlclient CONAN_PKG::zlib CONAN_PKG::bzip2 CONAN_PKG::libbacktrace CONAN_PKG::openssl CONAN_PKG::zstd CONAN_PKG::lz4)

endmacro()


macro(conan_basic_setup)
    set(options TARGETS NO_OUTPUT_DIRS SKIP_RPATH KEEP_RPATHS SKIP_STD SKIP_FPIC)
    cmake_parse_arguments(ARGUMENTS "${options}" "${oneValueArgs}" "${multiValueArgs}" ${ARGN} )

    if(CONAN_EXPORTED)
        conan_message(STATUS "Conan: called by CMake conan helper")
    endif()

    if(CONAN_IN_LOCAL_CACHE)
        conan_message(STATUS "Conan: called inside local cache")
    endif()

    if(NOT ARGUMENTS_NO_OUTPUT_DIRS)
        conan_message(STATUS "Conan: Adjusting output directories")
        conan_output_dirs_setup()
    endif()

    if(NOT ARGUMENTS_TARGETS)
        conan_message(STATUS "Conan: Using cmake global configuration")
        conan_global_flags()
    else()
        conan_message(STATUS "Conan: Using cmake targets configuration")
        conan_define_targets()
    endif()

    if(ARGUMENTS_SKIP_RPATH)
        # Change by "DEPRECATION" or "SEND_ERROR" when we are ready
        conan_message(WARNING "Conan: SKIP_RPATH is deprecated, it has been renamed to KEEP_RPATHS")
    endif()

    if(NOT ARGUMENTS_SKIP_RPATH AND NOT ARGUMENTS_KEEP_RPATHS)
        # Parameter has renamed, but we keep the compatibility with old SKIP_RPATH
        conan_set_rpath()
    endif()

    if(NOT ARGUMENTS_SKIP_STD)
        conan_set_std()
    endif()

    if(NOT ARGUMENTS_SKIP_FPIC)
        conan_set_fpic()
    endif()

    conan_check_compiler()
    conan_set_libcxx()
    conan_set_vs_runtime()
    conan_set_find_paths()
    conan_include_build_modules()
    conan_set_find_library_paths()
endmacro()


macro(conan_set_find_paths)
    # CMAKE_MODULE_PATH does not have Debug/Release config, but there are variables
    # CONAN_CMAKE_MODULE_PATH_DEBUG to be used by the consumer
    # CMake can find findXXX.cmake files in the root of packages
    set(CMAKE_MODULE_PATH ${CONAN_CMAKE_MODULE_PATH} ${CMAKE_MODULE_PATH})

    # Make find_package() to work
    set(CMAKE_PREFIX_PATH ${CONAN_CMAKE_MODULE_PATH} ${CMAKE_PREFIX_PATH})

    # Set the find root path (cross build)
    set(CMAKE_FIND_ROOT_PATH ${CONAN_CMAKE_FIND_ROOT_PATH} ${CMAKE_FIND_ROOT_PATH})
    if(CONAN_CMAKE_FIND_ROOT_PATH_MODE_PROGRAM)
        set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM ${CONAN_CMAKE_FIND_ROOT_PATH_MODE_PROGRAM})
    endif()
    if(CONAN_CMAKE_FIND_ROOT_PATH_MODE_LIBRARY)
        set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ${CONAN_CMAKE_FIND_ROOT_PATH_MODE_LIBRARY})
    endif()
    if(CONAN_CMAKE_FIND_ROOT_PATH_MODE_INCLUDE)
        set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ${CONAN_CMAKE_FIND_ROOT_PATH_MODE_INCLUDE})
    endif()
endmacro()


macro(conan_set_find_library_paths)
    # CMAKE_INCLUDE_PATH, CMAKE_LIBRARY_PATH does not have Debug/Release config, but there are variables
    # CONAN_INCLUDE_DIRS_DEBUG/RELEASE CONAN_LIB_DIRS_DEBUG/RELEASE to be used by the consumer
    # For find_library
    set(CMAKE_INCLUDE_PATH ${CONAN_INCLUDE_DIRS} ${CMAKE_INCLUDE_PATH})
    set(CMAKE_LIBRARY_PATH ${CONAN_LIB_DIRS} ${CMAKE_LIBRARY_PATH})
endmacro()


macro(conan_set_vs_runtime)
    if(CONAN_LINK_RUNTIME)
        conan_get_policy(CMP0091 policy_0091)
        if(policy_0091 STREQUAL "NEW")
            if(CONAN_LINK_RUNTIME MATCHES "MTd")
                set(CMAKE_MSVC_RUNTIME_LIBRARY "MultiThreadedDebug")
            elseif(CONAN_LINK_RUNTIME MATCHES "MDd")
                set(CMAKE_MSVC_RUNTIME_LIBRARY "MultiThreadedDebugDLL")
            elseif(CONAN_LINK_RUNTIME MATCHES "MT")
                set(CMAKE_MSVC_RUNTIME_LIBRARY "MultiThreaded")
            elseif(CONAN_LINK_RUNTIME MATCHES "MD")
                set(CMAKE_MSVC_RUNTIME_LIBRARY "MultiThreadedDLL")
            endif()
        else()
            foreach(flag CMAKE_C_FLAGS_RELEASE CMAKE_CXX_FLAGS_RELEASE
                         CMAKE_C_FLAGS_RELWITHDEBINFO CMAKE_CXX_FLAGS_RELWITHDEBINFO
                         CMAKE_C_FLAGS_MINSIZEREL CMAKE_CXX_FLAGS_MINSIZEREL)
                if(DEFINED ${flag})
                    string(REPLACE "/MD" ${CONAN_LINK_RUNTIME} ${flag} "${${flag}}")
                endif()
            endforeach()
            foreach(flag CMAKE_C_FLAGS_DEBUG CMAKE_CXX_FLAGS_DEBUG)
                if(DEFINED ${flag})
                    string(REPLACE "/MDd" ${CONAN_LINK_RUNTIME} ${flag} "${${flag}}")
                endif()
            endforeach()
        endif()
    endif()
endmacro()


macro(conan_flags_setup)
    # Macro maintained for backwards compatibility
    conan_set_find_library_paths()
    conan_global_flags()
    conan_set_rpath()
    conan_set_vs_runtime()
    conan_set_libcxx()
endmacro()


function(conan_message MESSAGE_OUTPUT)
    if(NOT CONAN_CMAKE_SILENT_OUTPUT)
        message(${ARGV${0}})
    endif()
endfunction()


function(conan_get_policy policy_id policy)
    if(POLICY "${policy_id}")
        cmake_policy(GET "${policy_id}" _policy)
        set(${policy} "${_policy}" PARENT_SCOPE)
    else()
        set(${policy} "" PARENT_SCOPE)
    endif()
endfunction()


function(conan_find_libraries_abs_path libraries package_libdir libraries_abs_path)
    foreach(_LIBRARY_NAME ${libraries})
        find_library(CONAN_FOUND_LIBRARY NAMES ${_LIBRARY_NAME} PATHS ${package_libdir}
                     NO_DEFAULT_PATH NO_CMAKE_FIND_ROOT_PATH)
        if(CONAN_FOUND_LIBRARY)
            conan_message(STATUS "Library ${_LIBRARY_NAME} found ${CONAN_FOUND_LIBRARY}")
            set(CONAN_FULLPATH_LIBS ${CONAN_FULLPATH_LIBS} ${CONAN_FOUND_LIBRARY})
        else()
            conan_message(STATUS "Library ${_LIBRARY_NAME} not found in package, might be system one")
            set(CONAN_FULLPATH_LIBS ${CONAN_FULLPATH_LIBS} ${_LIBRARY_NAME})
        endif()
        unset(CONAN_FOUND_LIBRARY CACHE)
    endforeach()
    set(${libraries_abs_path} ${CONAN_FULLPATH_LIBS} PARENT_SCOPE)
endfunction()


function(conan_package_library_targets libraries package_libdir libraries_abs_path deps build_type package_name)
    unset(_CONAN_ACTUAL_TARGETS CACHE)
    unset(_CONAN_FOUND_SYSTEM_LIBS CACHE)
    foreach(_LIBRARY_NAME ${libraries})
        find_library(CONAN_FOUND_LIBRARY NAMES ${_LIBRARY_NAME} PATHS ${package_libdir}
                     NO_DEFAULT_PATH NO_CMAKE_FIND_ROOT_PATH)
        if(CONAN_FOUND_LIBRARY)
            conan_message(STATUS "Library ${_LIBRARY_NAME} found ${CONAN_FOUND_LIBRARY}")
            set(_LIB_NAME CONAN_LIB::${package_name}_${_LIBRARY_NAME}${build_type})
            add_library(${_LIB_NAME} UNKNOWN IMPORTED)
            set_target_properties(${_LIB_NAME} PROPERTIES IMPORTED_LOCATION ${CONAN_FOUND_LIBRARY})
            set(CONAN_FULLPATH_LIBS ${CONAN_FULLPATH_LIBS} ${_LIB_NAME})
            set(_CONAN_ACTUAL_TARGETS ${_CONAN_ACTUAL_TARGETS} ${_LIB_NAME})
        else()
            conan_message(STATUS "Library ${_LIBRARY_NAME} not found in package, might be system one")
            set(CONAN_FULLPATH_LIBS ${CONAN_FULLPATH_LIBS} ${_LIBRARY_NAME})
            set(_CONAN_FOUND_SYSTEM_LIBS "${_CONAN_FOUND_SYSTEM_LIBS};${_LIBRARY_NAME}")
        endif()
        unset(CONAN_FOUND_LIBRARY CACHE)
    endforeach()

    # Add all dependencies to all targets
    string(REPLACE " " ";" deps_list "${deps}")
    foreach(_CONAN_ACTUAL_TARGET ${_CONAN_ACTUAL_TARGETS})
        set_property(TARGET ${_CONAN_ACTUAL_TARGET} PROPERTY INTERFACE_LINK_LIBRARIES "${_CONAN_FOUND_SYSTEM_LIBS};${deps_list}")
    endforeach()

    set(${libraries_abs_path} ${CONAN_FULLPATH_LIBS} PARENT_SCOPE)
endfunction()


macro(conan_set_libcxx)
    if(DEFINED CONAN_LIBCXX)
        conan_message(STATUS "Conan: C++ stdlib: ${CONAN_LIBCXX}")
        if(CONAN_COMPILER STREQUAL "clang" OR CONAN_COMPILER STREQUAL "apple-clang")
            if(CONAN_LIBCXX STREQUAL "libstdc++" OR CONAN_LIBCXX STREQUAL "libstdc++11" )
                set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -stdlib=libstdc++")
            elseif(CONAN_LIBCXX STREQUAL "libc++")
                set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -stdlib=libc++")
            endif()
        endif()
        if(CONAN_COMPILER STREQUAL "sun-cc")
            if(CONAN_LIBCXX STREQUAL "libCstd")
                set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -library=Cstd")
            elseif(CONAN_LIBCXX STREQUAL "libstdcxx")
                set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -library=stdcxx4")
            elseif(CONAN_LIBCXX STREQUAL "libstlport")
                set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -library=stlport4")
            elseif(CONAN_LIBCXX STREQUAL "libstdc++")
                set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -library=stdcpp")
            endif()
        endif()
        if(CONAN_LIBCXX STREQUAL "libstdc++11")
            add_definitions(-D_GLIBCXX_USE_CXX11_ABI=1)
        elseif(CONAN_LIBCXX STREQUAL "libstdc++")
            add_definitions(-D_GLIBCXX_USE_CXX11_ABI=0)
        endif()
    endif()
endmacro()


macro(conan_set_std)
    conan_message(STATUS "Conan: Adjusting language standard")
    # Do not warn "Manually-specified variables were not used by the project"
    set(ignorevar "${CONAN_STD_CXX_FLAG}${CONAN_CMAKE_CXX_STANDARD}${CONAN_CMAKE_CXX_EXTENSIONS}")
    if (CMAKE_VERSION VERSION_LESS "3.1" OR
        (CMAKE_VERSION VERSION_LESS "3.12" AND ("${CONAN_CMAKE_CXX_STANDARD}" STREQUAL "20" OR "${CONAN_CMAKE_CXX_STANDARD}" STREQUAL "gnu20")))
        if(CONAN_STD_CXX_FLAG)
            conan_message(STATUS "Conan setting CXX_FLAGS flags: ${CONAN_STD_CXX_FLAG}")
            set(CMAKE_CXX_FLAGS "${CONAN_STD_CXX_FLAG} ${CMAKE_CXX_FLAGS}")
        endif()
    else()
        if(CONAN_CMAKE_CXX_STANDARD)
            conan_message(STATUS "Conan setting CPP STANDARD: ${CONAN_CMAKE_CXX_STANDARD} WITH EXTENSIONS ${CONAN_CMAKE_CXX_EXTENSIONS}")
            set(CMAKE_CXX_STANDARD ${CONAN_CMAKE_CXX_STANDARD})
            set(CMAKE_CXX_EXTENSIONS ${CONAN_CMAKE_CXX_EXTENSIONS})
        endif()
    endif()
endmacro()


macro(conan_set_rpath)
    conan_message(STATUS "Conan: Adjusting default RPATHs Conan policies")
    if(APPLE)
        # https://cmake.org/Wiki/CMake_RPATH_handling
        # CONAN GUIDE: All generated libraries should have the id and dependencies to other
        # dylibs without path, just the name, EX:
        # libMyLib1.dylib:
        #     libMyLib1.dylib (compatibility version 0.0.0, current version 0.0.0)
        #     libMyLib0.dylib (compatibility version 0.0.0, current version 0.0.0)
        #     /usr/lib/libc++.1.dylib (compatibility version 1.0.0, current version 120.0.0)
        #     /usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1197.1.1)
        # AVOID RPATH FOR *.dylib, ALL LIBS BETWEEN THEM AND THE EXE
        # SHOULD BE ON THE LINKER RESOLVER PATH (./ IS ONE OF THEM)
        set(CMAKE_SKIP_RPATH 1 CACHE BOOL "rpaths" FORCE)
        # Policy CMP0068
        # We want the old behavior, in CMake >= 3.9 CMAKE_SKIP_RPATH won't affect the install_name in OSX
        set(CMAKE_INSTALL_NAME_DIR "")
    endif()
endmacro()


macro(conan_set_fpic)
    if(DEFINED CONAN_CMAKE_POSITION_INDEPENDENT_CODE)
        conan_message(STATUS "Conan: Adjusting fPIC flag (${CONAN_CMAKE_POSITION_INDEPENDENT_CODE})")
        set(CMAKE_POSITION_INDEPENDENT_CODE ${CONAN_CMAKE_POSITION_INDEPENDENT_CODE})
    endif()
endmacro()


macro(conan_output_dirs_setup)
    set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/bin)
    set(CMAKE_RUNTIME_OUTPUT_DIRECTORY_RELEASE ${CMAKE_RUNTIME_OUTPUT_DIRECTORY})
    set(CMAKE_RUNTIME_OUTPUT_DIRECTORY_RELWITHDEBINFO ${CMAKE_RUNTIME_OUTPUT_DIRECTORY})
    set(CMAKE_RUNTIME_OUTPUT_DIRECTORY_MINSIZEREL ${CMAKE_RUNTIME_OUTPUT_DIRECTORY})
    set(CMAKE_RUNTIME_OUTPUT_DIRECTORY_DEBUG ${CMAKE_RUNTIME_OUTPUT_DIRECTORY})

    set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/lib)
    set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY_RELEASE ${CMAKE_ARCHIVE_OUTPUT_DIRECTORY})
    set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY_RELWITHDEBINFO ${CMAKE_ARCHIVE_OUTPUT_DIRECTORY})
    set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY_MINSIZEREL ${CMAKE_ARCHIVE_OUTPUT_DIRECTORY})
    set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY_DEBUG ${CMAKE_ARCHIVE_OUTPUT_DIRECTORY})

    set(CMAKE_LIBRARY_OUTPUT_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/lib)
    set(CMAKE_LIBRARY_OUTPUT_DIRECTORY_RELEASE ${CMAKE_LIBRARY_OUTPUT_DIRECTORY})
    set(CMAKE_LIBRARY_OUTPUT_DIRECTORY_RELWITHDEBINFO ${CMAKE_LIBRARY_OUTPUT_DIRECTORY})
    set(CMAKE_LIBRARY_OUTPUT_DIRECTORY_MINSIZEREL ${CMAKE_LIBRARY_OUTPUT_DIRECTORY})
    set(CMAKE_LIBRARY_OUTPUT_DIRECTORY_DEBUG ${CMAKE_LIBRARY_OUTPUT_DIRECTORY})
endmacro()


macro(conan_split_version VERSION_STRING MAJOR MINOR)
    #make a list from the version string
    string(REPLACE "." ";" VERSION_LIST "${VERSION_STRING}")

    #write output values
    list(LENGTH VERSION_LIST _version_len)
    list(GET VERSION_LIST 0 ${MAJOR})
    if(${_version_len} GREATER 1)
        list(GET VERSION_LIST 1 ${MINOR})
    endif()
endmacro()


macro(conan_error_compiler_version)
    message(FATAL_ERROR "Detected a mismatch for the compiler version between your conan profile settings and CMake: \n"
                        "Compiler version specified in your conan profile: ${CONAN_COMPILER_VERSION}\n"
                        "Compiler version detected in CMake: ${VERSION_MAJOR}.${VERSION_MINOR}\n"
                        "Please check your conan profile settings (conan profile show [default|your_profile_name])\n"
                        "P.S. You may set CONAN_DISABLE_CHECK_COMPILER CMake variable in order to disable this check."
           )
endmacro()

set(_CONAN_CURRENT_DIR ${CMAKE_CURRENT_LIST_DIR})

function(conan_get_compiler CONAN_INFO_COMPILER CONAN_INFO_COMPILER_VERSION)
    conan_message(STATUS "Current conanbuildinfo.cmake directory: " ${_CONAN_CURRENT_DIR})
    if(NOT EXISTS ${_CONAN_CURRENT_DIR}/conaninfo.txt)
        conan_message(STATUS "WARN: conaninfo.txt not found")
        return()
    endif()

    file (READ "${_CONAN_CURRENT_DIR}/conaninfo.txt" CONANINFO)

    # MATCHALL will match all, including the last one, which is the full_settings one
    string(REGEX MATCH "full_settings.*" _FULL_SETTINGS_MATCHED ${CONANINFO})
    string(REGEX MATCH "compiler=([-A-Za-z0-9_ ]+)" _MATCHED ${_FULL_SETTINGS_MATCHED})
    if(DEFINED CMAKE_MATCH_1)
        string(STRIP "${CMAKE_MATCH_1}" _CONAN_INFO_COMPILER)
        set(${CONAN_INFO_COMPILER} ${_CONAN_INFO_COMPILER} PARENT_SCOPE)
    endif()

    string(REGEX MATCH "compiler.version=([-A-Za-z0-9_.]+)" _MATCHED ${_FULL_SETTINGS_MATCHED})
    if(DEFINED CMAKE_MATCH_1)
        string(STRIP "${CMAKE_MATCH_1}" _CONAN_INFO_COMPILER_VERSION)
        set(${CONAN_INFO_COMPILER_VERSION} ${_CONAN_INFO_COMPILER_VERSION} PARENT_SCOPE)
    endif()
endfunction()


function(check_compiler_version)
    conan_split_version(${CMAKE_CXX_COMPILER_VERSION} VERSION_MAJOR VERSION_MINOR)
    if(DEFINED CONAN_SETTINGS_COMPILER_TOOLSET)
       conan_message(STATUS "Conan: Skipping compiler check: Declared 'compiler.toolset'")
       return()
    endif()
    if(CMAKE_CXX_COMPILER_ID MATCHES MSVC)
        # MSVC_VERSION is defined since 2.8.2 at least
        # https://cmake.org/cmake/help/v2.8.2/cmake.html#variable:MSVC_VERSION
        # https://cmake.org/cmake/help/v3.14/variable/MSVC_VERSION.html
        if(
            # 1930 = VS 17.0 (v143 toolset)
            (CONAN_COMPILER_VERSION STREQUAL "17" AND NOT((MSVC_VERSION EQUAL 1930) OR (MSVC_VERSION GREATER 1930))) OR
            # 1920-1929 = VS 16.0 (v142 toolset)
            (CONAN_COMPILER_VERSION STREQUAL "16" AND NOT((MSVC_VERSION GREATER 1919) AND (MSVC_VERSION LESS 1930))) OR
            # 1910-1919 = VS 15.0 (v141 toolset)
            (CONAN_COMPILER_VERSION STREQUAL "15" AND NOT((MSVC_VERSION GREATER 1909) AND (MSVC_VERSION LESS 1920))) OR
            # 1900      = VS 14.0 (v140 toolset)
            (CONAN_COMPILER_VERSION STREQUAL "14" AND NOT(MSVC_VERSION EQUAL 1900)) OR
            # 1800      = VS 12.0 (v120 toolset)
            (CONAN_COMPILER_VERSION STREQUAL "12" AND NOT VERSION_MAJOR STREQUAL "18") OR
            # 1700      = VS 11.0 (v110 toolset)
            (CONAN_COMPILER_VERSION STREQUAL "11" AND NOT VERSION_MAJOR STREQUAL "17") OR
            # 1600      = VS 10.0 (v100 toolset)
            (CONAN_COMPILER_VERSION STREQUAL "10" AND NOT VERSION_MAJOR STREQUAL "16") OR
            # 1500      = VS  9.0 (v90 toolset)
            (CONAN_COMPILER_VERSION STREQUAL "9" AND NOT VERSION_MAJOR STREQUAL "15") OR
            # 1400      = VS  8.0 (v80 toolset)
            (CONAN_COMPILER_VERSION STREQUAL "8" AND NOT VERSION_MAJOR STREQUAL "14") OR
            # 1310      = VS  7.1, 1300      = VS  7.0
            (CONAN_COMPILER_VERSION STREQUAL "7" AND NOT VERSION_MAJOR STREQUAL "13") OR
            # 1200      = VS  6.0
            (CONAN_COMPILER_VERSION STREQUAL "6" AND NOT VERSION_MAJOR STREQUAL "12") )
            conan_error_compiler_version()
        endif()
    elseif(CONAN_COMPILER STREQUAL "gcc")
        conan_split_version(${CONAN_COMPILER_VERSION} CONAN_COMPILER_MAJOR CONAN_COMPILER_MINOR)
        set(_CHECK_VERSION ${VERSION_MAJOR}.${VERSION_MINOR})
        set(_CONAN_VERSION ${CONAN_COMPILER_MAJOR}.${CONAN_COMPILER_MINOR})
        if(NOT ${CONAN_COMPILER_VERSION} VERSION_LESS 5.0)
            conan_message(STATUS "Conan: Compiler GCC>=5, checking major version ${CONAN_COMPILER_VERSION}")
            conan_split_version(${CONAN_COMPILER_VERSION} CONAN_COMPILER_MAJOR CONAN_COMPILER_MINOR)
            if("${CONAN_COMPILER_MINOR}" STREQUAL "")
                set(_CHECK_VERSION ${VERSION_MAJOR})
                set(_CONAN_VERSION ${CONAN_COMPILER_MAJOR})
            endif()
        endif()
        conan_message(STATUS "Conan: Checking correct version: ${_CHECK_VERSION}")
        if(NOT ${_CHECK_VERSION} VERSION_EQUAL ${_CONAN_VERSION})
            conan_error_compiler_version()
        endif()
    elseif(CONAN_COMPILER STREQUAL "clang")
        conan_split_version(${CONAN_COMPILER_VERSION} CONAN_COMPILER_MAJOR CONAN_COMPILER_MINOR)
        set(_CHECK_VERSION ${VERSION_MAJOR}.${VERSION_MINOR})
        set(_CONAN_VERSION ${CONAN_COMPILER_MAJOR}.${CONAN_COMPILER_MINOR})
        if(NOT ${CONAN_COMPILER_VERSION} VERSION_LESS 8.0)
            conan_message(STATUS "Conan: Compiler Clang>=8, checking major version ${CONAN_COMPILER_VERSION}")
            if("${CONAN_COMPILER_MINOR}" STREQUAL "")
                set(_CHECK_VERSION ${VERSION_MAJOR})
                set(_CONAN_VERSION ${CONAN_COMPILER_MAJOR})
            endif()
        endif()
        conan_message(STATUS "Conan: Checking correct version: ${_CHECK_VERSION}")
        if(NOT ${_CHECK_VERSION} VERSION_EQUAL ${_CONAN_VERSION})
            conan_error_compiler_version()
        endif()
    elseif(CONAN_COMPILER STREQUAL "apple-clang" OR CONAN_COMPILER STREQUAL "sun-cc" OR CONAN_COMPILER STREQUAL "mcst-lcc")
        conan_split_version(${CONAN_COMPILER_VERSION} CONAN_COMPILER_MAJOR CONAN_COMPILER_MINOR)
        if(${CONAN_COMPILER_MAJOR} VERSION_GREATER_EQUAL "13" AND "${CONAN_COMPILER_MINOR}" STREQUAL "" AND ${CONAN_COMPILER_MAJOR} VERSION_EQUAL ${VERSION_MAJOR})
           # This is correct,  13.X is considered 13
        elseif(NOT ${VERSION_MAJOR}.${VERSION_MINOR} VERSION_EQUAL ${CONAN_COMPILER_MAJOR}.${CONAN_COMPILER_MINOR})
           conan_error_compiler_version()
        endif()
    elseif(CONAN_COMPILER STREQUAL "intel")
        conan_split_version(${CONAN_COMPILER_VERSION} CONAN_COMPILER_MAJOR CONAN_COMPILER_MINOR)
        if(NOT ${CONAN_COMPILER_VERSION} VERSION_LESS 19.1)
            if(NOT ${VERSION_MAJOR}.${VERSION_MINOR} VERSION_EQUAL ${CONAN_COMPILER_MAJOR}.${CONAN_COMPILER_MINOR})
               conan_error_compiler_version()
            endif()
        else()
            if(NOT ${VERSION_MAJOR} VERSION_EQUAL ${CONAN_COMPILER_MAJOR})
               conan_error_compiler_version()
            endif()
        endif()
    else()
        conan_message(STATUS "WARN: Unknown compiler '${CONAN_COMPILER}', skipping the version check...")
    endif()
endfunction()


function(conan_check_compiler)
    if(CONAN_DISABLE_CHECK_COMPILER)
        conan_message(STATUS "WARN: Disabled conan compiler checks")
        return()
    endif()
    if(NOT DEFINED CMAKE_CXX_COMPILER_ID)
        if(DEFINED CMAKE_C_COMPILER_ID)
            conan_message(STATUS "This project seems to be plain C, using '${CMAKE_C_COMPILER_ID}' compiler")
            set(CMAKE_CXX_COMPILER_ID ${CMAKE_C_COMPILER_ID})
            set(CMAKE_CXX_COMPILER_VERSION ${CMAKE_C_COMPILER_VERSION})
        else()
            message(FATAL_ERROR "This project seems to be plain C, but no compiler defined")
        endif()
    endif()
    if(NOT CMAKE_CXX_COMPILER_ID AND NOT CMAKE_C_COMPILER_ID)
        # This use case happens when compiler is not identified by CMake, but the compilers are there and work
        conan_message(STATUS "*** WARN: CMake was not able to identify a C or C++ compiler ***")
        conan_message(STATUS "*** WARN: Disabling compiler checks. Please make sure your settings match your environment ***")
        return()
    endif()
    if(NOT DEFINED CONAN_COMPILER)
        conan_get_compiler(CONAN_COMPILER CONAN_COMPILER_VERSION)
        if(NOT DEFINED CONAN_COMPILER)
            conan_message(STATUS "WARN: CONAN_COMPILER variable not set, please make sure yourself that "
                          "your compiler and version matches your declared settings")
            return()
        endif()
    endif()

    if(NOT CMAKE_HOST_SYSTEM_NAME STREQUAL ${CMAKE_SYSTEM_NAME})
        set(CROSS_BUILDING 1)
    endif()

    # If using VS, verify toolset
    if (CONAN_COMPILER STREQUAL "Visual Studio")
        if (CONAN_SETTINGS_COMPILER_TOOLSET MATCHES "LLVM" OR
            CONAN_SETTINGS_COMPILER_TOOLSET MATCHES "llvm" OR
            CONAN_SETTINGS_COMPILER_TOOLSET MATCHES "clang" OR
            CONAN_SETTINGS_COMPILER_TOOLSET MATCHES "Clang")
            set(EXPECTED_CMAKE_CXX_COMPILER_ID "Clang")
        elseif (CONAN_SETTINGS_COMPILER_TOOLSET MATCHES "Intel")
            set(EXPECTED_CMAKE_CXX_COMPILER_ID "Intel")
        else()
            set(EXPECTED_CMAKE_CXX_COMPILER_ID "MSVC")
        endif()

        if (NOT CMAKE_CXX_COMPILER_ID MATCHES ${EXPECTED_CMAKE_CXX_COMPILER_ID})
            message(FATAL_ERROR "Incorrect '${CONAN_COMPILER}'. Toolset specifies compiler as '${EXPECTED_CMAKE_CXX_COMPILER_ID}' "
                                "but CMake detected '${CMAKE_CXX_COMPILER_ID}'")
        endif()

    # Avoid checks when cross compiling, apple-clang crashes because its APPLE but not apple-clang
    # Actually CMake is detecting "clang" when you are using apple-clang, only if CMP0025 is set to NEW will detect apple-clang
    elseif((CONAN_COMPILER STREQUAL "gcc" AND NOT CMAKE_CXX_COMPILER_ID MATCHES "GNU") OR
        (CONAN_COMPILER STREQUAL "apple-clang" AND NOT CROSS_BUILDING AND (NOT APPLE OR NOT CMAKE_CXX_COMPILER_ID MATCHES "Clang")) OR
        (CONAN_COMPILER STREQUAL "clang" AND NOT CMAKE_CXX_COMPILER_ID MATCHES "Clang") OR
        (CONAN_COMPILER STREQUAL "sun-cc" AND NOT CMAKE_CXX_COMPILER_ID MATCHES "SunPro") )
        message(FATAL_ERROR "Incorrect '${CONAN_COMPILER}', is not the one detected by CMake: '${CMAKE_CXX_COMPILER_ID}'")
    endif()


    if(NOT DEFINED CONAN_COMPILER_VERSION)
        conan_message(STATUS "WARN: CONAN_COMPILER_VERSION variable not set, please make sure yourself "
                             "that your compiler version matches your declared settings")
        return()
    endif()
    check_compiler_version()
endfunction()


macro(conan_set_flags build_type)
    set(CMAKE_CXX_FLAGS${build_type} "${CMAKE_CXX_FLAGS${build_type}} ${CONAN_CXX_FLAGS${build_type}}")
    set(CMAKE_C_FLAGS${build_type} "${CMAKE_C_FLAGS${build_type}} ${CONAN_C_FLAGS${build_type}}")
    set(CMAKE_SHARED_LINKER_FLAGS${build_type} "${CMAKE_SHARED_LINKER_FLAGS${build_type}} ${CONAN_SHARED_LINKER_FLAGS${build_type}}")
    set(CMAKE_EXE_LINKER_FLAGS${build_type} "${CMAKE_EXE_LINKER_FLAGS${build_type}} ${CONAN_EXE_LINKER_FLAGS${build_type}}")
endmacro()


macro(conan_global_flags)
    if(CONAN_SYSTEM_INCLUDES)
        include_directories(SYSTEM ${CONAN_INCLUDE_DIRS}
                                   "$<$<CONFIG:Release>:${CONAN_INCLUDE_DIRS_RELEASE}>"
                                   "$<$<CONFIG:RelWithDebInfo>:${CONAN_INCLUDE_DIRS_RELWITHDEBINFO}>"
                                   "$<$<CONFIG:MinSizeRel>:${CONAN_INCLUDE_DIRS_MINSIZEREL}>"
                                   "$<$<CONFIG:Debug>:${CONAN_INCLUDE_DIRS_DEBUG}>")
    else()
        include_directories(${CONAN_INCLUDE_DIRS}
                            "$<$<CONFIG:Release>:${CONAN_INCLUDE_DIRS_RELEASE}>"
                            "$<$<CONFIG:RelWithDebInfo>:${CONAN_INCLUDE_DIRS_RELWITHDEBINFO}>"
                            "$<$<CONFIG:MinSizeRel>:${CONAN_INCLUDE_DIRS_MINSIZEREL}>"
                            "$<$<CONFIG:Debug>:${CONAN_INCLUDE_DIRS_DEBUG}>")
    endif()

    link_directories(${CONAN_LIB_DIRS})

    conan_find_libraries_abs_path("${CONAN_LIBS_DEBUG}" "${CONAN_LIB_DIRS_DEBUG}"
                                  CONAN_LIBS_DEBUG)
    conan_find_libraries_abs_path("${CONAN_LIBS_RELEASE}" "${CONAN_LIB_DIRS_RELEASE}"
                                  CONAN_LIBS_RELEASE)
    conan_find_libraries_abs_path("${CONAN_LIBS_RELWITHDEBINFO}" "${CONAN_LIB_DIRS_RELWITHDEBINFO}"
                                  CONAN_LIBS_RELWITHDEBINFO)
    conan_find_libraries_abs_path("${CONAN_LIBS_MINSIZEREL}" "${CONAN_LIB_DIRS_MINSIZEREL}"
                                  CONAN_LIBS_MINSIZEREL)

    add_compile_options(${CONAN_DEFINES}
                        "$<$<CONFIG:Debug>:${CONAN_DEFINES_DEBUG}>"
                        "$<$<CONFIG:Release>:${CONAN_DEFINES_RELEASE}>"
                        "$<$<CONFIG:RelWithDebInfo>:${CONAN_DEFINES_RELWITHDEBINFO}>"
                        "$<$<CONFIG:MinSizeRel>:${CONAN_DEFINES_MINSIZEREL}>")

    conan_set_flags("")
    conan_set_flags("_RELEASE")
    conan_set_flags("_DEBUG")

endmacro()


macro(conan_target_link_libraries target)
    if(CONAN_TARGETS)
        target_link_libraries(${target} ${CONAN_TARGETS})
    else()
        target_link_libraries(${target} ${CONAN_LIBS})
        foreach(_LIB ${CONAN_LIBS_RELEASE})
            target_link_libraries(${target} optimized ${_LIB})
        endforeach()
        foreach(_LIB ${CONAN_LIBS_DEBUG})
            target_link_libraries(${target} debug ${_LIB})
        endforeach()
    endif()
endmacro()


macro(conan_include_build_modules)
    if(CMAKE_BUILD_TYPE)
        if(${CMAKE_BUILD_TYPE} MATCHES "Debug")
            set(CONAN_BUILD_MODULES_PATHS ${CONAN_BUILD_MODULES_PATHS_DEBUG} ${CONAN_BUILD_MODULES_PATHS})
        elseif(${CMAKE_BUILD_TYPE} MATCHES "Release")
            set(CONAN_BUILD_MODULES_PATHS ${CONAN_BUILD_MODULES_PATHS_RELEASE} ${CONAN_BUILD_MODULES_PATHS})
        elseif(${CMAKE_BUILD_TYPE} MATCHES "RelWithDebInfo")
            set(CONAN_BUILD_MODULES_PATHS ${CONAN_BUILD_MODULES_PATHS_RELWITHDEBINFO} ${CONAN_BUILD_MODULES_PATHS})
        elseif(${CMAKE_BUILD_TYPE} MATCHES "MinSizeRel")
            set(CONAN_BUILD_MODULES_PATHS ${CONAN_BUILD_MODULES_PATHS_MINSIZEREL} ${CONAN_BUILD_MODULES_PATHS})
        endif()
    endif()

    foreach(_BUILD_MODULE_PATH ${CONAN_BUILD_MODULES_PATHS})
        include(${_BUILD_MODULE_PATH})
    endforeach()
endmacro()


### Definition of user declared vars (user_info) ###

set(CONAN_USER_BOOST_stacktrace_addr2line_available "True")