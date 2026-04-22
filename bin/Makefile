SCRIPTS := rofi-search-model screenshot screenshot-to-clipboard selection-screenshot selection-screenshot-to-clipboard

.PHONY: link

link:
	@for s in $(SCRIPTS); do \
		dest=/usr/bin/$$s; \
		src=$(CURDIR)/$$s; \
		if [ -e "$$dest" ] && [ ! -L "$$dest" ]; then \
			echo "Refusing to replace real path: $$dest" >&2; exit 1; \
		fi; \
		sudo ln -sfn "$$src" "$$dest" && echo "linked $$dest -> $$src"; \
	done
