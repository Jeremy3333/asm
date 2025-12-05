# Compiler and flags
NASM = nasm
NASM_FLAGS = -f elf64
LD = ld
LD_FLAGS =

# Directories
BIN_DIR = bin
OBJ_DIR = $(BIN_DIR)/obj
SRC_DIR = src

# Targets
TARGET = $(BIN_DIR)/main
DEBUG_TARGET = $(BIN_DIR)/main_debug

# Object files
OBJS = $(OBJ_DIR)/main.o $(OBJ_DIR)/file_manag.o
DEBUG_OBJS = $(OBJ_DIR)/main_debug.o $(OBJ_DIR)/file_manag_debug.o

# Default target
all: $(TARGET)

# Debug target
debug: $(DEBUG_TARGET)

# Release linking
$(TARGET): $(OBJS)
	$(LD) $(LD_FLAGS) -o $@ $^

# Debug linking (with debug symbols)
$(DEBUG_TARGET): $(DEBUG_OBJS)
	$(LD) $(LD_FLAGS) -o $@ $^

# Release compilation
$(OBJ_DIR)/main.o: main.asm
	$(NASM) $(NASM_FLAGS) -o $@ $<

$(OBJ_DIR)/file_manag.o: $(SRC_DIR)/file_manag.asm
	$(NASM) $(NASM_FLAGS) -o $@ $<

# Debug compilation (with debug symbols)
$(OBJ_DIR)/main_debug.o: main.asm
	$(NASM) $(NASM_FLAGS) -F dwarf -g -o $@ $<

$(OBJ_DIR)/file_manag_debug.o: $(SRC_DIR)/file_manag.asm
	$(NASM) $(NASM_FLAGS) -F dwarf -g -o $@ $<

# Directory creation
$(OBJ_DIR):
	mkdir -p $(OBJ_DIR)

# Dependencies for object files (ensure directory exists)
$(OBJ_DIR)/%.o: | $(OBJ_DIR)

# Clean targets
clean:
	rm -rfv $(OBJ_DIR)/*.o $(TARGET) $(DEBUG_TARGET)

clean_debug:
	rm -rfv $(OBJ_DIR)/*_debug.o $(DEBUG_TARGET)

clean_all:
	rm -rfv $(BIN_DIR)

# Phony targets
.PHONY: all debug clean clean_debug clean_all