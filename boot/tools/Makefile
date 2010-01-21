CC = gcc

SRC = mkheader.c
OBJ = mkheader.o

CFLAGS =  -fno-exceptions -Wno-multichar -m32
CFLAGS += -fPIC -fmessage-length=0
CFLAGS += -W -Wall -Wno-unused -Winit-self
CFLAGS += -Wpointer-arith -O2 -g
CFLAGS += -fno-strict-aliasing

CXX = g++
CXXFLAGS = -Wl,--no-undefined -m32

mkheader-8x50 :
	$(CC) -c $(CFLAGS) $(SRC) -o $(OBJ)
	$(CXX) $(CXXFLAGS) $(OBJ) -o $@


.PHONY : clean
clean:
	rm -rf $(OBJ) mkheader-8x50
