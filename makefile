
BUILD = build

all: $(BUILD)/disk.img

$(BUILD):
	mkdir -p $(BUILD)

$(BUILD)/boot.bin: boot/boot.asm boot/disk.asm | $(BUILD)
	nasm -f bin boot/boot.asm -o $(BUILD)/boot.bin

$(BUILD)/stage2.bin: boot/stage2.asm | $(BUILD)
	nasm -f bin boot/stage2.asm -o $(BUILD)/stage2.bin

$(BUILD)/disk.img: $(BUILD)/boot.bin $(BUILD)/stage2.bin
	cat $(BUILD)/boot.bin $(BUILD)/stage2.bin > $(BUILD)/disk.img

run: all
	qemu-system-i386 -drive format=raw,file=$(BUILD)/disk.img,index=0,media=disk

clean:
	rm -rf $(BUILD)

.PHONY: all run clean
