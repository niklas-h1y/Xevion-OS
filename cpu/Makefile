CC ?= cc
CFLAGS ?= -std=c11 -O2 -Wall -Wextra -Wpedantic
TARGET = xevion-core
all: $(TARGET)
$(TARGET): xevion.c
	$(CC) $(CFLAGS) -o $@ $<
clean:
	rm -f $(TARGET)
.PHONY: all clean
