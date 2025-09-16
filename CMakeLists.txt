cmake_minimum_required(VERSION 3.13)

set(PICO_SDK_PATH "./pico-sdk")
set(PICO_BOARD pico2_w)
include(${PICO_SDK_PATH}/pico_sdk_init.cmake)

project(main)
pico_sdk_init()

add_executable(main main.c)
target_link_libraries(main pico_stdlib)
pico_enable_stdio_usb(main 1)
pico_add_extra_outputs(main)