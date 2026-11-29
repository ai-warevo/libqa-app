cmake_minimum_required(VERSION 3.31)
project(MainApp LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

include(FetchContent)
FetchContent_Declare(
  libqa_util
  GIT_REPOSITORY https://github.com/ai-warevo/libqa-util.git
  GIT_TAG        main
)
FetchContent_MakeAvailable(libqa_util)

add_executable(main_app main.cpp)
target_link_libraries(main_app PRIVATE Utility::lib)
