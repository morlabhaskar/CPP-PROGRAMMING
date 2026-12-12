
cmake_minimum_required(VERSION 3.16)

project(CameraDiagnostics LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Choose static or shared library
option(BUILD_SHARED_LIBS
       "Build shared libraries"
       OFF)

# Library source files
add_library(camera_core

    src/logger.cpp

    src/device_monitor.cpp
)

# Include directory
target_include_directories(camera_core
    PUBLIC
        ${PROJECT_SOURCE_DIR}/include
)

# Export symbols automatically for Windows DLL
if(WIN32 AND BUILD_SHARED_LIBS)
    set_target_properties(camera_core PROPERTIES
        WINDOWS_EXPORT_ALL_SYMBOLS ON
    )
endif()

# Application executable
add_executable(CameraApp

    src/main.cpp
)

# Link library with application
target_link_libraries(CameraApp
    PRIVATE camera_core
)
