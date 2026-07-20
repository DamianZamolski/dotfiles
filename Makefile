CONFIGS := nvim zsh hypr quickshell git x
FORMAT_DIRS := quickshell nvim
TOOLS := hypr-monitor-watch

.PHONY: all link bin dwm tools format $(CONFIGS)

all: link bin dwm tools

link:
	@for d in $(CONFIGS); do $(MAKE) -C $$d link || exit $$?; done

bin:
	$(MAKE) -C bin link

dwm:
	$(MAKE) -C dwm
	sudo $(MAKE) -C dwm install

tools:
	@for d in $(TOOLS); do $(MAKE) -C $$d install || exit $$?; done

format:
	@for d in $(FORMAT_DIRS); do $(MAKE) -C $$d format || exit $$?; done
