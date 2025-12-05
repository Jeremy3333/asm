# Default target
all: bin/main

# Debug target
debug: bin/main_debug

# Release linking
bin/main: bin/obj/ bin/obj/main.o bin/obj/file_manag.o
	ld -o bin/main bin/obj/main.o bin/obj/file_manag.o

# Debug linking (with debug symbols)
bin/main_debug: bin/obj/ bin/obj/main_debug.o bin/obj/file_manag_debug.o
	ld -o bin/main_debug bin/obj/main_debug.o bin/obj/file_manag_debug.o

# Release compilation
bin/obj/main.o: main.asm
	nasm -w+all -f elf64 -o bin/obj/main.o main.asm

bin/obj/file_manag.o: src/file_manag.asm
	nasm -w+all -f elf64 -o bin/obj/file_manag.o src/file_manag.asm

# Debug compilation (with debug symbols)
bin/obj/main_debug.o: main.asm
	nasm -w+all -f elf64 -F dwarf -g -o bin/obj/main_debug.o main.asm

bin/obj/file_manag_debug.o: src/file_manag.asm
	nasm -w+all -f elf64 -F dwarf -g -o bin/obj/file_manag_debug.o src/file_manag.asm

# Directory creation
bin/obj/:
	mkdir -p bin/obj

# Clean targets
clean:
	rm -rfv bin