# CMake common options
#
# The file is to be included in the CMakeLists.txt of each algorithms 
# with the command :
#   include(${CMAKE_BINARY_DIR}/commonoptions.cmake)
# 
# This file can be retrieved from the conan package CMakeConanOptions

# Common options
# CXX Standard set by Conan
set(CMAKE_POSITION_INDEPENDENT_CODE ON)
set(CMAKE_SKIP_RPATH ON)
set(CONAN_DISABLE_CHECK_COMPILER ON)

# Depending on the compiler, the options can differs
if ("${CMAKE_CXX_COMPILER_ID}" STREQUAL "GNU") # GCC Case
   # Activate warning level
   set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -Wall -Wextra -Wundef -Wredundant-decls -Wcast-align -Wmissing-declarations -Wmissing-include-dirs -Wswitch-default -Wextra -Wall -Wformat=2")
   # No undefined reference for shared libraries
   set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -Wl,--no-undefined")
   # Ubuntu18 RUNPATH problem
   set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -Wl,--disable-new-dtags")
elseif ("${CMAKE_CXX_COMPILER_ID}" STREQUAL "MSVC") # VisualStudio case
   # Activate warning level
   set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} /W4")
else()
   message(WARNING "The compiler has not been detected, specific options are therefore not been set.")
endif()

if(DEFINED CONAN_ENDPOINT_VERSION)
    add_definitions(-DCONAN_ENDPOINT_VERSION="${CONAN_ENDPOINT_VERSION}")
endif()
if(DEFINED CONAN_ENDPOINT_BUILD_DATE)
    add_definitions(-DCONAN_ENDPOINT_BUILD_DATE="${CONAN_ENDPOINT_BUILD_DATE}")
endif()