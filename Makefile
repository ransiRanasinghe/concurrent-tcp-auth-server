CC = gcc
CFLAGS = -Wall -g
TARGET = server_2680

all: $(TARGET)

$(TARGET): server_2680.c
	$(CC) $(CFLAGS) server_2680.c -o $(TARGET)

clean:
	rm -f $(TARGET) *.log
