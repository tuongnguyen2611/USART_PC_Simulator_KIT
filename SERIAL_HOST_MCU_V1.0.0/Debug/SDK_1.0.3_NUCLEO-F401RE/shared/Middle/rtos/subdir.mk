################################################################################
# Automatically-generated file. Do not edit!
# Toolchain: GNU Tools for STM32 (13.3.rel1)
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
C:/Funix/Part\ 3/Assignment/IOT303x_asm3_tuongntnFX71549@funix.edu.vn/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/rtos/eventman.c \
C:/Funix/Part\ 3/Assignment/IOT303x_asm3_tuongntnFX71549@funix.edu.vn/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/rtos/timer.c 

OBJS += \
./SDK_1.0.3_NUCLEO-F401RE/shared/Middle/rtos/eventman.o \
./SDK_1.0.3_NUCLEO-F401RE/shared/Middle/rtos/timer.o 

C_DEPS += \
./SDK_1.0.3_NUCLEO-F401RE/shared/Middle/rtos/eventman.d \
./SDK_1.0.3_NUCLEO-F401RE/shared/Middle/rtos/timer.d 


# Each subdirectory must supply rules for building sources it contributes
SDK_1.0.3_NUCLEO-F401RE/shared/Middle/rtos/eventman.o: C:/Funix/Part\ 3/Assignment/IOT303x_asm3_tuongntnFX71549@funix.edu.vn/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/rtos/eventman.c SDK_1.0.3_NUCLEO-F401RE/shared/Middle/rtos/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DSTM32 -DSTM32F401RETx -DSTM32F4 -c -I"C:/Funix/Part 3/Assignment/IOT303x_asm3_tuongntnFX71549@funix.edu.vn/SDK_1.0.3_NUCLEO-F401RE/shared/Drivers/STM32F401RE_StdPeriph_Driver/inc" -I../Inc -I"C:/Funix/Part 3/Assignment/IOT303x_asm3_tuongntnFX71549@funix.edu.vn/SDK_1.0.3_NUCLEO-F401RE/shared/Drivers/CMSIS/Include" -I"C:/Funix/Part 3/Assignment/IOT303x_asm3_tuongntnFX71549@funix.edu.vn/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/button" -I"C:/Funix/Part 3/Assignment/IOT303x_asm3_tuongntnFX71549@funix.edu.vn/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/buzzer" -I"C:/Funix/Part 3/Assignment/IOT303x_asm3_tuongntnFX71549@funix.edu.vn/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/flash" -I"C:/Funix/Part 3/Assignment/IOT303x_asm3_tuongntnFX71549@funix.edu.vn/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/led" -I"C:/Funix/Part 3/Assignment/IOT303x_asm3_tuongntnFX71549@funix.edu.vn/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/rtos" -I"C:/Funix/Part 3/Assignment/IOT303x_asm3_tuongntnFX71549@funix.edu.vn/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/sensor" -I"C:/Funix/Part 3/Assignment/IOT303x_asm3_tuongntnFX71549@funix.edu.vn/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/serial" -I"C:/Funix/Part 3/Assignment/IOT303x_asm3_tuongntnFX71549@funix.edu.vn/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/ucglib" -I"C:/Funix/Part 3/Assignment/IOT303x_asm3_tuongntnFX71549@funix.edu.vn/SDK_1.0.3_NUCLEO-F401RE/shared/Utilities" -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"
SDK_1.0.3_NUCLEO-F401RE/shared/Middle/rtos/timer.o: C:/Funix/Part\ 3/Assignment/IOT303x_asm3_tuongntnFX71549@funix.edu.vn/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/rtos/timer.c SDK_1.0.3_NUCLEO-F401RE/shared/Middle/rtos/subdir.mk
	arm-none-eabi-gcc "$<" -mcpu=cortex-m4 -std=gnu11 -g3 -DDEBUG -DSTM32 -DSTM32F401RETx -DSTM32F4 -c -I"C:/Funix/Part 3/Assignment/IOT303x_asm3_tuongntnFX71549@funix.edu.vn/SDK_1.0.3_NUCLEO-F401RE/shared/Drivers/STM32F401RE_StdPeriph_Driver/inc" -I../Inc -I"C:/Funix/Part 3/Assignment/IOT303x_asm3_tuongntnFX71549@funix.edu.vn/SDK_1.0.3_NUCLEO-F401RE/shared/Drivers/CMSIS/Include" -I"C:/Funix/Part 3/Assignment/IOT303x_asm3_tuongntnFX71549@funix.edu.vn/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/button" -I"C:/Funix/Part 3/Assignment/IOT303x_asm3_tuongntnFX71549@funix.edu.vn/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/buzzer" -I"C:/Funix/Part 3/Assignment/IOT303x_asm3_tuongntnFX71549@funix.edu.vn/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/flash" -I"C:/Funix/Part 3/Assignment/IOT303x_asm3_tuongntnFX71549@funix.edu.vn/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/led" -I"C:/Funix/Part 3/Assignment/IOT303x_asm3_tuongntnFX71549@funix.edu.vn/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/rtos" -I"C:/Funix/Part 3/Assignment/IOT303x_asm3_tuongntnFX71549@funix.edu.vn/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/sensor" -I"C:/Funix/Part 3/Assignment/IOT303x_asm3_tuongntnFX71549@funix.edu.vn/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/serial" -I"C:/Funix/Part 3/Assignment/IOT303x_asm3_tuongntnFX71549@funix.edu.vn/SDK_1.0.3_NUCLEO-F401RE/shared/Middle/ucglib" -I"C:/Funix/Part 3/Assignment/IOT303x_asm3_tuongntnFX71549@funix.edu.vn/SDK_1.0.3_NUCLEO-F401RE/shared/Utilities" -O0 -ffunction-sections -fdata-sections -Wall -fstack-usage -fcyclomatic-complexity -MMD -MP -MF"$(@:%.o=%.d)" -MT"$@" --specs=nano.specs -mfpu=fpv4-sp-d16 -mfloat-abi=hard -mthumb -o "$@"

clean: clean-SDK_1-2e-0-2e-3_NUCLEO-2d-F401RE-2f-shared-2f-Middle-2f-rtos

clean-SDK_1-2e-0-2e-3_NUCLEO-2d-F401RE-2f-shared-2f-Middle-2f-rtos:
	-$(RM) ./SDK_1.0.3_NUCLEO-F401RE/shared/Middle/rtos/eventman.cyclo ./SDK_1.0.3_NUCLEO-F401RE/shared/Middle/rtos/eventman.d ./SDK_1.0.3_NUCLEO-F401RE/shared/Middle/rtos/eventman.o ./SDK_1.0.3_NUCLEO-F401RE/shared/Middle/rtos/eventman.su ./SDK_1.0.3_NUCLEO-F401RE/shared/Middle/rtos/timer.cyclo ./SDK_1.0.3_NUCLEO-F401RE/shared/Middle/rtos/timer.d ./SDK_1.0.3_NUCLEO-F401RE/shared/Middle/rtos/timer.o ./SDK_1.0.3_NUCLEO-F401RE/shared/Middle/rtos/timer.su

.PHONY: clean-SDK_1-2e-0-2e-3_NUCLEO-2d-F401RE-2f-shared-2f-Middle-2f-rtos

