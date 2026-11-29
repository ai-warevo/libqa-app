cmake_minimum_required(VERSION 3.31)
project(MainApp LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

# Use local libqa-util source instead of FetchContent
add_subdirectory(../libqa-util util_lib EXCLUDE_FROM_ALL)

add_executable(main_app main.cpp)
target_link_libraries(main_app PRIVATE Utility::lib)
