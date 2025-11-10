.PHONY: all run
all: $(ISO)
	du -csh $^
run: $(ISO)
