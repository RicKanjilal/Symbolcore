# Push to GitHub — Step by Step

## Option A: Using GitHub CLI (easiest, ~2 minutes)

If you have `gh` installed:

```bash
cd ~/Downloads/symbolcore-repo

# Initialize git
git init
git add -A
git commit -m "SymbolCore v0.2.0 — initial public release"
git branch -M main

# Create repo and push (gh handles authentication)
gh auth login                    # one-time setup, opens browser
gh repo create symbolcore --public --source=. --remote=origin --push

# That's it. Open the URL it prints.
```

Install `gh` if you don't have it:
```bash
sudo apt install gh                                          # Ubuntu/Pop!_OS
brew install gh                                              # macOS
# Or: curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg
```

---

## Option B: Manual (using GitHub website)

### 1. Create the repo on github.com

- Go to https://github.com/new
- Repository name: `symbolcore`
- Description: `A compiled language with Python's ecosystem and C's speed`
- Public
- **Don't** initialize with README, .gitignore, or license (you already have them)
- Click "Create repository"

### 2. Push from your machine

```bash
cd ~/Downloads/symbolcore-repo

git init
git add -A
git commit -m "SymbolCore v0.2.0 — initial public release"
git branch -M main
git remote add origin https://github.com/RicKanjilal/Symbolcore.git
git push -u origin main
```

You'll be prompted for your GitHub username and a Personal Access Token (NOT your password).

### Creating a Personal Access Token (if needed)

1. Go to https://github.com/settings/tokens/new
2. Note: "SymbolCore push"
3. Scopes: check "repo"
4. Generate, copy the token
5. Use it as the password when git asks

---

## After Pushing

### 1. Update README.md

Replace `RicKanjilal` with your actual GitHub username:
```bash
sed -i 's/RicKanjilal/your-actual-username/g' README.md
git add README.md
git commit -m "Update README with username"
git push
```

### 2. Tag the first release

```bash
git tag v0.2.0
git push --tags
```

Then on GitHub:
- Go to your repo → "Releases" → "Draft a new release"
- Choose tag: `v0.2.0`
- Title: `SymbolCore v0.2.0`
- Description: Copy from README
- Click "Publish release"

### 3. Enable GitHub Pages (host the docs)

- Settings → Pages
- Source: Deploy from branch
- Branch: `main` / folder: `/docs`
- Save

In a minute, your docs will be live at:
`https://your-username.github.io/symbolcore/`

You can use this URL in your testwallah.in linkbar or as the AI documentation reference.

### 4. Add topics for discoverability

On the repo page, click the gear next to "About":
- Add topics: `programming-language`, `compiler`, `python`, `transpiler`, `dsl`, `c`, `interpreter`

---

## What's in the repo

```
symbolcore/
├── README.md              # Project overview
├── LICENSE                # MIT
├── CONTRIBUTING.md        # How to contribute
├── .gitignore             # Build artifacts excluded
├── install.sh             # One-command installer
├── sym                    # Shell launcher
├── bin/sym.py             # CLI
├── compiler/              # Lexer, parser, codegens, hybrid
├── runtime/               # Built-ins
├── examples/              # 9 example programs
├── tests/                 # 19 tests
├── editor/vscode/         # VS Code extension
├── docs/                  # HTML documentation
│   ├── index.html         # Full language reference
│   └── SHIPPING.md        # PyPI/release guide
└── .github/workflows/     # CI tests
```

---

## Promoting It

After the repo is live:

1. **Hacker News** — submit with title "Show HN: SymbolCore — a language with Python's ecosystem and C's speed"
2. **Reddit** — r/ProgrammingLanguages, r/programming, r/Python (carefully — must be useful, not spammy)
3. **Twitter/X** — post benchmarks with the GitHub link
4. **Lobste.rs** — submit if you have an invite
5. **Dev.to** — write a blog post about the architecture

The most-shared angle: "I built a Python compiler that gives you 60x speedup automatically." That's the hook that gets people to click.
