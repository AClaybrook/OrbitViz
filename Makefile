# Run all targets from the repository root.
PYTHON ?= python3.10
VENV := .venv

.PHONY: install install-dev test clean

$(VENV)/bin/python:
	$(PYTHON) -m venv $(VENV)

install: $(VENV)/bin/python
	$(VENV)/bin/pip install -r requirements.txt

install-dev: install
	$(VENV)/bin/pip install -r requirements-dev.txt

test: install-dev
	PYTHONPATH=. $(VENV)/bin/python -m pytest -q backend/tests

clean:
	rm -rf $(VENV)
