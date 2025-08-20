# I don't like CMake, and I can't be bothered to remember all picotool commands
# makefile -> Cmake -> makefile; I love software developement and Pico-SDK 

./build: cmake
./build/pico2w_blink.uf2: build

cmake: main.c
	mkdir build; cd build; cmake ..

build: ./build
	cd build; make -j4

flash: ./build/pico2w_blink.uf2
	picotool load ./build/pico2w_blink.uf2; picotool reboot;

commands: clean cmake
	cd build; bear -- make -j4; mv compile_commands.json ..

clean:
	rm -rf build compile_commands.json
