pushd STM32CubeF4/Drivers/STM32F4xx_HAL_Driver/Inc > /dev/null

grep -hoE '\bHAL_[A-Za-z0-9_]+\b' *.h | grep -v "_CB_ID" | sort -u | awk '{print "    (void*) "$1","}' > hal_list.txt

popd > /dev/null