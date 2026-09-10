PYTHON ?= python3
.PHONY: verify syntax test
verify: syntax test
syntax:
	$(PYTHON) -m compileall -q .
test:
	$(PYTHON) -m unittest -v test_core test_native test_acceptance test_cli_v2
