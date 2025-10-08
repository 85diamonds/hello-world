TARGET := HelloWorld

c:
	gcc -Wall $(TARGET).c -o $(TARGET)

cpp:
	g++ -Wall $(TARGET).cpp -o $(TARGET)

rs:
	rustc $(TARGET).rs -o $(TARGET)

asm: # assumes elf64 arch
	nasm -f elf64 $(TARGET).asm -o $(TARGET).o
	ld $(TARGET).o -o $(TARGET)
	rm -f $(TARGET).o

.PHONY: clean
clean:
	rm -f $(TARGET)