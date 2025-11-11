.PHONY: all run
all: $(ISO)
	du -csh $^
run: $(ISO)

$(ISO): iso/README.html
	sudo mount -t overlay overlay -o lowerdir=iso,upperdir=etc,workdir=tmp root

iso/README.html: $(NETINST)
	sudo mount -o loop $< iso
