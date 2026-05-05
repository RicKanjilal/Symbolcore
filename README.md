# ⚡ SymbolCore

**Python's ecosystem. C's speed. One language.**

SymbolCore is a compiled programming language with three syntax modes, automatic Python library auto-install, and a hybrid C+Python compiler that gives you native speed for pure functions and full Python ecosystem access for everything else.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Python 3.8+](https://img.shields.io/badge/python-3.8+-blue.svg)](https://www.python.org/downloads/)

---

## Quick Start

```bash
git clone https://github.com/RicKanjilal/Symbolcore.git
cd symbolcore
./install.sh
sym run examples/hello.sym
```

## Hello World

```
print "Hello from SymbolCore!"
let name = "World"
print "Hello, {name}!"
```

## Three Syntax Modes (all compile to the same code)

**Normal:**
```
fn fibonacci(n: int) -> int
    if n <= 1
        return n
    return fibonacci(n - 1) + fibonacci(n - 2)
```

**Compact** (`#compact`):
```
f fib(n: int) -> int
    ? n <= 1
        <- n
    <- fib(n - 1) + fib(n - 2)
```

**Symbol** (`#symbol`):
```
ƒ fib(n:ℤ) → ℤ
    ? n ≤ 1
        ← n
    ← fib(n-1) + fib(n-2)
```

## Killer Features

### 1. Use any Python library (auto-installed)
```
import py.numpy as np
import py.pandas as pd
import py.requests as req
```
Missing packages auto-install via pip → pip3 → apt → manual instructions.

### 2. Hybrid C compilation (automatic)
Pure functions compile to native C automatically. Python-dependent code stays Python. They communicate via ctypes.

**Real benchmarks:**

| Test | Python | Native C | Speedup |
|---|---|---|---|
| fib(35) | 1778ms | 29ms | **62x** |
| sum_squares(1M) | 166ms | <0.1ms | **>1000x** |
| count_primes(100K) | 228ms | 46ms | **5x** |

## Project Structure

```
symbolcore/
├── bin/sym.py              # CLI
├── compiler/               # Lexer, parser, codegens, hybrid
├── runtime/                # Built-ins
├── examples/               # 9 example programs
├── tests/                  # 19 tests
├── editor/vscode/          # VS Code extension
└── docs/                   # Full HTML documentation
```

## CLI

```bash
sym run file.sym              # Run (hybrid C+Python)
sym run file.sym -v           # Verbose
sym run file.sym --python     # Force Python mode
sym build -t native file.sym  # Compile to native binary
sym check file.sym            # Show purity analysis
sym repl                      # Interactive REPL
```

## Requirements

- **Python 3.8+** (required)
- **gcc or clang** (optional — enables C compilation)

```bash
sudo apt install python3 gcc       # Ubuntu/Pop!_OS/Debian
brew install python                 # macOS
```

## VS Code Extension

```bash
cp -r editor/vscode ~/.vscode/extensions/symbolcore-lang
```

Provides syntax highlighting, 30+ snippets, SymbolCore Dark theme, and run support.

## Documentation

Full language reference at [`docs/index.html`](docs/index.html). Open in a browser or host anywhere.

## License

MIT
