
qemu : vectorTable_qemu.c startup.c main.c initializer_qemu.c tasks.c syncTasks.c hardFaultHandler.c heap.c uart.c link_qemu.ld
	arm-none-eabi-gcc vectorTable_qemu.c startup.c main.c initializer_qemu.c tasks.c syncTasks.c hardFaultHandler.c heap.c uart.c -T link_qemu.ld -nostdlib -ffreestanding -mcpu=cortex-m3 -mthumb -o firmware_qemu.elf
	echo "qemu build complete"

stm32 : src/stm32/vectorTable_stm32.c src/common/startup.c src/common/main.c src/stm32/initializer_stm32.c src/common/tasks.c src/common/syncTasks.c src/common/hardFaultHandler.c src/common/heap.c src/stm32/usart.c src/stm32/clock.c src/stm32/link_stm32.ld src/stm32/controlTimer.c src/stm32/encoder.c src/stm32/pwm.c src/stm32/I2C.c
	arm-none-eabi-gcc -I src/common src/common/startup.c src/common/main.c src/stm32/initializer_stm32.c src/common/tasks.c src/common/syncTasks.c src/common/hardFaultHandler.c src/common/heap.c src/stm32/usart.c src/stm32/clock.c src/stm32/controlTimer.c src/stm32/encoder.c src/stm32/pwm.c src/stm32/I2C.c -T src/stm32/link_stm32.ld -o src/stm32/firmware_stm32.elf -mcpu=cortex-m3 -mthumb -nostdlib -ffreestanding
	@echo " \n Stm32 build complete"
