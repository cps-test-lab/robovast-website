PYTHON ?= python3
PORT ?= 8000

.PHONY: serve preview check

serve:
	@echo "Preview: http://127.0.0.1:$(PORT)"
	$(PYTHON) -m http.server $(PORT) --bind 127.0.0.1

preview: serve

check:
	node --check script.js
	@test -s index.html
	@test -s styles.css
	@test -s favicon.svg
