PYTHON ?= python3
MVN ?= mvn

.PHONY: check test package prepare-release provision
check:
	$(PYTHON) scripts/registry.py check
	$(PYTHON) -m unittest discover -s tests -v
	$(MVN) -o validate

test:
	$(PYTHON) -m unittest discover -s tests -v

# Load AntRun explicitly because go-offline can miss POM-level plugin dependency overrides.
provision:
	$(MVN) dependency:go-offline
	$(MVN) antrun:help

package: check
	$(MVN) -o package

prepare-release:
	$(PYTHON) scripts/prepare_release.py
	$(MAKE) package
