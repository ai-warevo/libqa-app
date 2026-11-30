cmake_minimum_required(VERSION 4.1.2)
set(CMAKE_EXPERIMENTAL_CXX_IMPORT_STD "451f2fe2-a8a2-47c3-bc32-94786d8fc91b")
project(MainApp LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

# Override broken libc++.modules.json relative path (Clang 22 + libc++ only)
if(CMAKE_CXX_COMPILER_ID STREQUAL "Clang" AND CMAKE_CXX_FLAGS MATCHES "libc\\+\\+")
    set(CMAKE_CXX_STDLIB_MODULES_JSON "/usr/lib/llvm-22/lib/libc++.modules.json")
endif()

# Prefer local libqa-util, fallback to FetchContent for CI
if(DEFINED ENV{LIBQA_UTIL_DIR} AND EXISTS "$ENV{LIBQA_UTIL_DIR}")
    add_subdirectory($ENV{LIBQA_UTIL_DIR} libqa-util)
elseif(EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/../libqa-util")
    add_subdirectory(../libqa-util libqa-util)
else()
    include(FetchContent)
    FetchContent_Declare(
      libqa_util
      GIT_REPOSITORY https://github.com/ai-warevo/libqa-util.git
      GIT_TAG        main
    )
    FetchContent_MakeAvailable(libqa_util)
endif()

add_executable(main_app main.cpp)
target_link_libraries(main_app PRIVATE Utility::lib)
set_target_properties(main_app PROPERTIES CXX_MODULE_STD ON)
