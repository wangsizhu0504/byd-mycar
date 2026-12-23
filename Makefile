PYTHON ?= python3
VERSION := $(shell sed -n 's/^versionName=//p' version.properties)
APK := release/kriszu-$(VERSION).apk

.PHONY: test test-host hygiene build verify reference version clean

test: test-host

test-host:
	./tools/test_maintained.sh
	$(PYTHON) -m unittest discover -s tools -p 'test_*.py'

version:
	$(PYTHON) tools/sync_version.py

hygiene: version
	$(PYTHON) tools/ci_hygiene.py

build:
	./tools/build.py

verify:
	$(PYTHON) tools/verify_release.py $(APK) --json verification/release-check.json

reference:
	./tools/export_reference.sh

clean:
	rm -rf build maintained/generated reference-source
