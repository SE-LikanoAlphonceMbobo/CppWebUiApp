# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file Copyright.txt or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION ${CMAKE_VERSION}) # this file comes with cmake

# If CMAKE_DISABLE_SOURCE_CHANGES is set to true and the source directory is an
# existing directory in our source tree, calling file(MAKE_DIRECTORY) on it
# would cause a fatal error, even though it would be a no-op.
if(NOT EXISTS "C:/Users/Public/CLion/CppWebUiApp/cmake-build-debug/_deps/cpp-httplib-src")
  file(MAKE_DIRECTORY "C:/Users/Public/CLion/CppWebUiApp/cmake-build-debug/_deps/cpp-httplib-src")
endif()
file(MAKE_DIRECTORY
  "C:/Users/Public/CLion/CppWebUiApp/cmake-build-debug/_deps/cpp-httplib-build"
  "C:/Users/Public/CLion/CppWebUiApp/cmake-build-debug/_deps/cpp-httplib-subbuild/cpp-httplib-populate-prefix"
  "C:/Users/Public/CLion/CppWebUiApp/cmake-build-debug/_deps/cpp-httplib-subbuild/cpp-httplib-populate-prefix/tmp"
  "C:/Users/Public/CLion/CppWebUiApp/cmake-build-debug/_deps/cpp-httplib-subbuild/cpp-httplib-populate-prefix/src/cpp-httplib-populate-stamp"
  "C:/Users/Public/CLion/CppWebUiApp/cmake-build-debug/_deps/cpp-httplib-subbuild/cpp-httplib-populate-prefix/src"
  "C:/Users/Public/CLion/CppWebUiApp/cmake-build-debug/_deps/cpp-httplib-subbuild/cpp-httplib-populate-prefix/src/cpp-httplib-populate-stamp"
)

set(configSubDirs )
foreach(subDir IN LISTS configSubDirs)
    file(MAKE_DIRECTORY "C:/Users/Public/CLion/CppWebUiApp/cmake-build-debug/_deps/cpp-httplib-subbuild/cpp-httplib-populate-prefix/src/cpp-httplib-populate-stamp/${subDir}")
endforeach()
if(cfgdir)
  file(MAKE_DIRECTORY "C:/Users/Public/CLion/CppWebUiApp/cmake-build-debug/_deps/cpp-httplib-subbuild/cpp-httplib-populate-prefix/src/cpp-httplib-populate-stamp${cfgdir}") # cfgdir has leading slash
endif()
