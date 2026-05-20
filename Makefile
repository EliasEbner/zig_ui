start:
	make build run

run:
	./main

build:
	zig build-exe ./src/main.zig -lc -lSDL3 -lSDL3_ttf

