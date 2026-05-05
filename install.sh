#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SYM_PY="$SCRIPT_DIR/bin/sym.py"

echo ""
echo "  ⚡ SymbolCore v0.2.0 Installer"
echo "  ─────────────────────────────────────"
echo "  Python's ecosystem. C's speed. One language."
echo ""

# Check Python
if ! command -v python3 &> /dev/null; then
    echo "  ❌ Python 3 not found. Install: sudo apt install python3"
    exit 1
fi
PY_VER=$(python3 -c "import sys; print(f'{sys.version_info.major}.{sys.version_info.minor}')")
echo "  ✅ Python $PY_VER"

# Check C compiler
CC_FOUND=""
for cc in gcc clang cc; do
    if command -v $cc &> /dev/null; then
        CC_FOUND="$cc"
        echo "  ✅ C compiler: $cc"
        break
    fi
done
if [ -z "$CC_FOUND" ]; then
    echo "  ⚠  No C compiler. Install for speed: sudo apt install gcc"
fi

# Make files executable
chmod +x "$SYM_PY"
chmod +x "$SCRIPT_DIR/sym"

# Write the wrapper script to a temp file first, then move it
TMPWRAP=$(mktemp)
cat > "$TMPWRAP" << ENDOFWRAPPER
#!/bin/bash
exec python3 "$SYM_PY" "\$@"
ENDOFWRAPPER
chmod +x "$TMPWRAP"

# Install to /usr/local/bin
echo ""
echo "  Installing 'sym' command..."
if sudo cp "$TMPWRAP" /usr/local/bin/sym 2>/dev/null; then
    sudo chmod +x /usr/local/bin/sym
    echo "  ✅ Installed: /usr/local/bin/sym"
else
    # Fallback to ~/.local/bin
    mkdir -p "$HOME/.local/bin"
    cp "$TMPWRAP" "$HOME/.local/bin/sym"
    chmod +x "$HOME/.local/bin/sym"
    echo "  ✅ Installed: ~/.local/bin/sym"
    if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
        for rc in "$HOME/.bashrc" "$HOME/.zshrc"; do
            if [ -f "$rc" ] && ! grep -q '/.local/bin' "$rc"; then
                echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$rc"
                echo "  ✅ Added to $rc (run: source $rc)"
            fi
        done
    fi
fi
rm -f "$TMPWRAP"

echo ""
echo "  ─────────────────────────────────────"
echo "  ✅ SymbolCore v0.2.0 installed!"
echo "  ─────────────────────────────────────"
echo ""
echo "  Try:"
echo "    sym run examples/hello.sym"
echo "    sym run examples/hybrid_demo.sym -v"
echo "    sym run examples/snake.sym"
echo "    sym build -t native examples/speed_test.sym"
echo "    sym check examples/hello.sym"
echo ""
