# Makefile for compiling C/C++ programs

# Compiler
CC = g++

# Compiler flags
CFLAGS = -Wall -g

# Source files
SRCS = $(wildcard *.cpp)

# Object files
OBJS = $(SRCS:.cpp=.o)

# Executable name
EXE = output

# Default target
all: $(EXE)

# Rule to create the executable
$(EXE): $(OBJS)
	$(CC) $(CFLAGS) -o $@ $^

# Rule to create object files
%.o: %.cpp
	$(CC) $(CFLAGS) -c $<

# Clean up
clean:
	rm -f $(OBJS) $(EXE)