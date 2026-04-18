CC=arm-none-eabi-gcc
MACH=cortex-m4
CFLAGS= -c -mcpu=$(MACH) -mthumb -std=gnu11 -Wall -o0
LDFLAGS= -T .\stm32_ls.ld -nostdlib -Wl,-Map=final.map

# create the main out file

all : main.o led.o stm32_startup.o final.elf

# main.out: main.o led.o
# 	$(CC) ${CFLAGS} $^ -o $@

main.o : main.c
	${CC} ${CFLAGS} $^ -o $@

led.o : led.c
	${CC} ${CFLAGS} led.c -o led.o

stm32_startup.o : stm32_startup.c
	${CC} ${CFLAGS} stm32_startup.c -o stm32_startup.o

final.elf : main.o led.o stm32_startup.o
	${CC} ${LDFLAGS} $^ -o $@

clean:
	rm -rf *.o *.elf