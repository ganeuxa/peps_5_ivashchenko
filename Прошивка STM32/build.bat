@echo off
rem Build 4 firmwares: base 250 ms, T1 = 180 ms, T2 = 90 ms, diagnostics T2 with ARR+100.
rem Usage of :build  name  interval_ms  arr_extra
set GCC=C:\Users\genas\tools\arm-gnu-toolchain-13.3.rel1-mingw-w64-i686-arm-none-eabi\bin
set CF=-mcpu=cortex-m3 -mthumb -O1 -gdwarf-2 -gstrict-dwarf -Wall -ffunction-sections -fdata-sections -Iinc -DSTM32F103xB
set LF=-nostartfiles -Wl,--gc-sections -T stm32f103c8.ld

call :build base_250ms  250 0   || exit /b 1
call :build t1_180ms    180 0   || exit /b 1
call :build t2_90ms     90  0   || exit /b 1
call :build diag_arr100 90  100 || exit /b 1
exit /b 0

:build
"%GCC%\arm-none-eabi-gcc" %CF% -DTIMER_INTERVAL_MS=%2U -DARR_EXTRA=%3U %LF% -o %1.elf main.c startup.c || exit /b 1
"%GCC%\arm-none-eabi-objcopy" -O ihex %1.elf %1.hex
"%GCC%\arm-none-eabi-size" %1.elf
exit /b 0
