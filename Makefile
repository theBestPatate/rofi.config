SRC := $(abspath config.rasi)
ROFI_DIR ?= $(HOME)/.config/rofi
DEST := $(abspath $(ROFI_DIR))/config.rasi
BACKUP_DIR ?= $(HOME)/.local/share/rofi/backups
TIMESTAMP := $(shell date +%Y%m%d-%H%M%S)
BACKUP := $(BACKUP_DIR)/config.rasi.$(TIMESTAMP).bak
RELOAD ?= rofi -dump-config >/dev/null && echo "Config ok; rofi reads it on next launch"

.PHONY: install backup reload

install: backup
	@if [ "$(SRC)" = "$(DEST)" ]; then \
		echo "Config already in place ($(DEST))"; \
	else \
		mkdir -p "$(ROFI_DIR)"; \
		install -m 644 "$(SRC)" "$(DEST)"; \
		echo "Installed $(DEST)"; \
	fi
	@$(RELOAD)

backup:
	@if [ -f "$(DEST)" ] && ! cmp -s "$(SRC)" "$(DEST)"; then \
		mkdir -p "$(BACKUP_DIR)"; \
		b="$(BACKUP)"; [ -e "$$b" ] && b="$$b-$$$$"; \
		cp -p "$(DEST)" "$$b"; \
		echo "Backed up existing config to $$b"; \
	else \
		echo "No existing config to back up"; \
	fi

reload:
	@$(RELOAD)
