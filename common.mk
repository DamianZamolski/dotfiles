# Safe symlink helper.
# Usage: $(call link,DEST,SRC) — refuses to clobber real paths, replaces symlinks.

define link
	@if [ -e "$(1)" ] && [ ! -L "$(1)" ]; then \
		echo "Refusing to replace real path: $(1)" >&2; exit 1; \
	fi; \
	mkdir -p "$$(dirname "$(1)")"; \
	ln -sfn "$(abspath $(2))" "$(1)"; \
	echo "linked $(1) -> $(abspath $(2))"
endef
