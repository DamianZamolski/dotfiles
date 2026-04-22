CONFIGS := nvim zsh hypr quickshell git x
FORMAT_DIRS := quickshell nvim

.PHONY: all link bin dwm format $(CONFIGS)

all: link bin dwm

link:
	@for d in $(CONFIGS); do $(MAKE) -C $$d link || exit $$?; done

bin:
	$(MAKE) -C bin link

dwm:
	$(MAKE) -C dwm
	sudo $(MAKE) -C dwm install

format:
	@for d in $(FORMAT_DIRS); do $(MAKE) -C $$d format || exit $$?; done
