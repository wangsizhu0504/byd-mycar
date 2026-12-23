VERSION := $(shell sed -n 's/^versionName=//p' version.properties)
APK := release/kriszu-$(VERSION).apk
GRADLEW := ./gradlew

.PHONY: test test-unit test-layout build verify hygiene reference clean

test: test-unit test-layout

test-unit:
	$(GRADLEW) :app:testDebugUnitTest

test-layout:
	./tools/test_host.sh

build:
	$(GRADLEW) :app:assembleRelease
	mkdir -p release
	cp app/build/outputs/apk/release/app-release.apk $(APK)
	@echo "Built $(APK)"

verify:
	$(GRADLEW) :app:assembleRelease
	mkdir -p release
	cp app/build/outputs/apk/release/app-release.apk $(APK)
	python3 tools/verify_release.py $(APK) --json verification/release-check.json

hygiene:
	python3 tools/ci_hygiene.py

reference:
	./tools/export_reference.sh

clean:
	$(GRADLEW) clean
	rm -rf build release reference-source verification/release-check.json
