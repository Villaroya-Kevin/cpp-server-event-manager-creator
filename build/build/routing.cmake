# Append to CMAKE_MODULE_PATH for finding custom modules
list(APPEND CMAKE_MODULE_PATH "${CMAKE_BINARY_DIR}")

# Find required packages
find_package(OpenSSL REQUIRED)

# Check if the library TARGET exists before linking
if(TARGET ${PROJECT_NAME})
    # Check if the static library was found before linking
    if(PROJECT_STATIC_LIB)
        message("Linking static library: ${PROJECT_STATIC_LIB}")
        target_link_libraries(${PROJECT_NAME}-static PUBLIC OpenSSL::SSL OpenSSL::Crypto ${LibOSRM_LIBRARIES} ${CONAN_LIBS})
    else()
        message("Linking dynamic library")
        target_link_libraries(${PROJECT_NAME} PUBLIC OpenSSL::SSL OpenSSL::Crypto ${LibOSRM_LIBRARIES} ${CONAN_LIBS})
    endif()
else()
    message(FATAL_ERROR "${PROJECT_NAME} target does not exist.")
endif()


if(TARGET ${PROJECT_NAME}-static)
    target_link_libraries(${PROJECT_NAME}-static PUBLIC OpenSSL::SSL OpenSSL::Crypto ${LibOSRM_LIBRARY_DIRS} ${LibOSRM_DEPENDENT_LIBRARIES} ${CONAN_LIBS})
endif()

# Handle libosrm using pkg-config
find_package(PkgConfig REQUIRED)
pkg_check_modules(OSRM REQUIRED libosrm)

include_directories(${OSRM_INCLUDE_DIRS})
include_directories(SYSTEM ${LibOSRM_INCLUDE_DIRS})

# GLPK setup
find_path(GLPK_INCLUDE_DIR glpk.h)
find_library(GLPK_LIBRARY glpk)
if(GLPK_INCLUDE_DIR AND GLPK_LIBRARY)
    if(TARGET ${PROJECT_NAME})
        target_include_directories(${PROJECT_NAME} PUBLIC ${GLPK_INCLUDE_DIR})
        target_link_libraries(${PROJECT_NAME} PUBLIC ${GLPK_LIBRARY})
        target_compile_definitions(${PROJECT_NAME} PUBLIC USE_LIBGLPK)
    endif()
    
    if(TARGET ${PROJECT_NAME}-static)
        target_include_directories(${PROJECT_NAME}-static PUBLIC ${GLPK_INCLUDE_DIR})
        target_link_libraries(${PROJECT_NAME}-static PUBLIC ${GLPK_LIBRARY})
        target_compile_definitions(${PROJECT_NAME}-static PUBLIC USE_LIBGLPK)
    endif()
endif()