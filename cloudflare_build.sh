#!/bin/bash

# Exit on error
set -e

echo "=== Setting up Flutter SDK ==="
# Clone the Flutter stable branch if it doesn't exist
if [ ! -d "flutter" ]; then
  git clone https://github.com/flutter/flutter.git -b stable --depth 1
else
  echo "Flutter folder already exists. Skipping clone."
fi

# Add Flutter to the path
export PATH="$PATH:$(pwd)/flutter/bin"

echo "=== Flutter Doctor ==="
flutter doctor

echo "=== Building Web Application ==="
flutter build web --release

echo "=== Copying Redirects file ==="
# Make sure the _redirects file is copied
cp web/_redirects build/web/_redirects 2>/dev/null || true

echo "=== Build Complete! ==="
