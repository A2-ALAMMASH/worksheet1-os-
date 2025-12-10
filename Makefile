CC = gcc
NASM = nasm
CFLAGS = -m32 -c
NASMFLAGS = -f elf

SRC_DIR = src

all: task1 task1_2 task2_name task2_array task2_range

task1: $(SRC_DIR)/driver.o $(SRC_DIR)/task1.o $(SRC_DIR)/asm_io.o
	$(CC) -m32 $^ -o $@

task1_2: $(SRC_DIR)/driver.o $(SRC_DIR)/task1.2.o $(SRC_DIR)/asm_io.o
	$(CC) -m32 $^ -o $@

task2_name: $(SRC_DIR)/driver.o $(SRC_DIR)/task2_name_loop.o $(SRC_DIR)/asm_io.o
	$(CC) -m32 $^ -o $@

task2_array: $(SRC_DIR)/driver.o $(SRC_DIR)/task2_array_sum.o $(SRC_DIR)/asm_io.o
	$(CC) -m32 $^ -o $@

task2_range: $(SRC_DIR)/driver.o $(SRC_DIR)/task2_range_sum.o $(SRC_DIR)/asm_io.o
	$(CC) -m32 $^ -o $@

$(SRC_DIR)/driver.o: $(SRC_DIR)/driver.c
	$(CC) $(CFLAGS) $< -o $@

$(SRC_DIR)/asm_io.o: $(SRC_DIR)/asm_io.asm
	$(NASM) $(NASMFLAGS) $< -o $@

$(SRC_DIR)/%.o: $(SRC_DIR)/%.asm
	$(NASM) $(NASMFLAGS) $< -o $@

clean:
	rm -f *.o $(SRC_DIR)/*.o task1 task1_2 task2_name task2_array task2_range
NASMFLAGS = -f elf -I src/
