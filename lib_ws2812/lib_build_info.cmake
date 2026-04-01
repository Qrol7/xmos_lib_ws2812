set(LIB_NAME lib_ws2812)

set(LIB_VERSION 1.0.0)

set(LIB_INCLUDES api)

set(LIB_COMPILER_FLAGS  -Os
                        -Wall
                        -Wextra
                        -Wsign-compare
                        -Wconversion)

XMOS_REGISTER_MODULE()
