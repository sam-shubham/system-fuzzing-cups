#!/bin/bash

if [ -z "$TARGET_BIN" ]; then
  echo "❌ TARGET_BIN not set"
  exit 1
fi

mkdir -p output

afl-fuzz -i corpus/valid -o output \
    -- ./harness/fuzz_pdftoraster @@
