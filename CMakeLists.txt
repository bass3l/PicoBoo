cmake_minimum_required(VERSION 3.13)

set(PICO_BOARD pico2)

include(pico_sdk_import.cmake)

project(picoboo C CXX ASM)
set(CMAKE_C_STANDARD 11)

# Creates the SDK's libraries (pico_stdlib, hardware_gpio, ...) as CMake targets
pico_sdk_init()

add_executable(picoboo main.c)

target_link_libraries(picoboo pico_stdlib)

# Also produce .uf2, .bin, .hex and .dis.
pico_add_extra_outputs(picoboo)
