.PHONY: validate generate
validate:
	python3 scripts/guide.py check
generate:
	python3 scripts/guide.py generate
