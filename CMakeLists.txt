cmake_minimum_required(VERSION 3.21)

# Use vcpkg by default
if (EXISTS "$ENV{VCPKG_ROOT}/scripts/buildsystems/vcpkg.cmake")
set(CMAKE_TOOLCHAIN_FILE "$ENV{VCPKG_ROOT}/scripts/buildsystems/vcpkg.cmake"
CACHE STRING "Vcpkg toolchain file")
set(VCPKG_TARGET_TRIPLET "x64-windows"
CACHE STRING "default vcpkg triplet")
endif ()
set(VCPKG_OVERLAY_PORTS "${CMAKE_CURRENT_SOURCE_DIR}/ports")

project(dk_project_template LANGUAGES CXX)

set_property(GLOBAL PROPERTY USE_FOLDERS ON)

# Set Compile Options
set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
add_compile_options(/std:c++latest)
add_compile_options(/bigobj)
add_compile_options(/Zc:preprocessor)

# Setup sources
set(SOURCES src/main.cpp)
source_group("src" FILES ${SOURCES})

# Create executable
add_executable(${PROJECT_NAME} ${SOURCES})
target_include_directories(${PROJECT_NAME} PRIVATE
    $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/src>
)

# Find dependencies
find_package(devkit REQUIRED)

# Link dependencies
target_link_libraries(${PROJECT_NAME} PUBLIC devkit::devkit)
#target_include_directories(main PRIVATE ${DEVKIT_INCLUDE_DIRS})

# Set compile options
target_compile_options(${PROJECT_NAME} PRIVATE "/MP")
