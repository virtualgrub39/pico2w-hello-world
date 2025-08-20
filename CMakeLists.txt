cmake_minimum_required(VERSION 3.13)

set (PICO_BOARD pico2_w)
include (pico_sdk_import.cmake)

project(pico2w_blink CXX C ASM)

pico_sdk_init()

add_executable(pico2w_blink main.c)

target_link_libraries(pico2w_blink pico_stdlib pico_cyw43_arch_none)

pico_enable_stdio_usb(pico2w_blink 1)
pico_enable_stdio_uart(pico2w_blink 0)

pico_add_extra_outputs(pico2w_blink)
