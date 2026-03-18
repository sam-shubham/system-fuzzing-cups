#!/bin/bash

for f in output/*/crashes/id:*; do
    echo "Reproducing $f"
    $TARGET_BIN 1 sam test 1 "" "$f"
done
