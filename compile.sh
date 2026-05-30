#!/bin/bash

# Exit immediately if a command exits with a non-zero status
set -e

echo "[1/3] Copying mandatory HAL config file..."
cp STM32CubeF4/Drivers/STM32F4xx_HAL_Driver/Inc/stm32f4xx_hal_conf_template.h \
   STM32CubeF4/Drivers/STM32F4xx_HAL_Driver/Inc/stm32f4xx_hal_conf.h

echo "[2/3] Compiling HAL source files..."
# We compile ONLY the raw HAL source files.
# Because of '-c', every single function in these files is preserved!
arm-none-eabi-gcc -c STM32CubeF4/Drivers/STM32F4xx_HAL_Driver/Src/stm32f4xx_hal*.c \
    -I STM32CubeF4/Drivers/STM32F4xx_HAL_Driver/Inc \
    -I STM32CubeF4/Drivers/CMSIS/Device/ST/STM32F4xx/Include \
    -I STM32CubeF4/Drivers/CMSIS/Include \
    -D USE_HAL_DRIVER \
    -D STM32F407xx \
    -mcpu=cortex-m4 -mthumb -mfloat-abi=hard -mfpu=fpv4-sp-d16 \
    -Os \
    -ffunction-sections -fdata-sections

# Clean up template object files (ST includes duplicate "template" files that clutter signatures)
rm -f *template*.o

echo "[3/3] Packing into a static archive for IDA..."
arm-none-eabi-ar rcs flirt_signatures_Os.a *.o
rm *.o

echo "Done! Your build succeeded without errors."
echo "Run: ./pelf flirt_signatures_Os.a stm32f4_Os.pat"