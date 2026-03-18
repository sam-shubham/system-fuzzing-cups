# System-Level Fuzzing for cups-filters

This repository provides a lightweight system-level fuzzing framework for testing media parsing components in `cups-filters` and similar projects.

Instead of targeting individual functions, this approach fuzzes entire filter pipelines using real input files (e.g., PDFs), enabling deeper coverage and more realistic bug discovery.

## 🚀 Overview

The framework uses AFL++ to fuzz external binaries (e.g., `pdftoraster`) by feeding raw media inputs.

Key idea:

```bash
PDF → pdftoraster → libcupsfilters → Poppler
```

This allows exercising multiple layers of the parsing stack rather than isolated components.

## 📁 Repository Structure

```bash
├── harness/              # Fuzz harness (C wrapper)
├── corpus/
│   ├── valid/            # Valid seed inputs
│   └── malformed/        # Corrupted / fuzzed inputs
├── scripts/
│   ├── run_fuzz.sh       # Start fuzzing
│   └── reproduce.sh      # Reproduce crashes
├── crashes/              # Saved crash samples
├── output/               # AFL output directory
```

## ⚙️ Requirements

- AFL++ (`afl-fuzz`, `afl-clang-fast`)
- Target binary built with AFL instrumentation (recommended)

## 🔧 Setup

### 1. Build target project (e.g., cups-filters):

```bash
git clone https://github.com/OpenPrinting/cups-filters
cd cups-filters
```

```bash
export CC=afl-clang-fast
export CXX=afl-clang-fast++
```

```bash
./configure
make -j$(nproc)
```

### 2. Compile the fuzz harness:

```bash
afl-clang-fast harness/fuzz_pdftoraster.c -o harness/fuzz_pdftoraster
```

### 3. Set target binary:

```bash
export TARGET_BIN=../cups-filters/pdftoraster
```

## ▶ Running Fuzzing

```bash
./scripts/run_fuzz.sh
```

This will start AFL++ with inputs from corpus/valid.

## Reproducing Crashes

```bash
./scripts/reproduce.sh
```

Or manually:

```bash
$TARGET_BIN 1 sam test 1 "" crash.pdf
```
