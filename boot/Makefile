CROSS_COMPILE=$(TOOLCHAIN)arm-none-linux-gnueabi-
CC = $(CROSS_COMPILE)gcc
AR = $(CROSS_COMPILE)ar

OBJ = board.o keypad.o panel.o

CFLAGS := -c -O2 -g -W -Wall
CFLAGS += -march=armv6
CFLAGS += -I../../legacy/include
CFLAGS += -fno-asynchronous-unwind-tables -fno-unwind-tables -fno-exceptions

%.o: %.c
	$(CC) $(CFLAGS) $< -o $@

libboot_board_qsd8250_ffa.a: $(OBJ)
	$(AR) $(ARFLAGS) $@ $^

.PHONY : clean
clean:
	rm -rf $(OBJ) libboot_board_qsd8250_ffa.a
