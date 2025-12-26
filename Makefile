
all: build

build: main.s safestart.s registers.s 
	vasm -kick1hunks -Fhunkexe -o fsuae/hd/tetris -nosym main.s	

clean: 
	rm fsuae/hd/tetris

uae:
	/Applications/FS-UAE.app/Contents/MacOS/fs-uae fsuae/config.fs-uae
