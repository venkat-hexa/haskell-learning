# Haskell Learning

A project for learning and practicing Haskell programming through examples and exercises.

## Scaffold a Cabal project

To create a new executable project non-interactively, create or enter an empty project directory and run:

```powershell
cabal init --non-interactive --package-name=haskell-learning --exe
```

Cabal creates a package description (`haskell-learning.cabal`) and starter source files. A typical executable project layout is:

```text
haskell-learning/
├── app/
│   └── Main.hs
├── haskell-learning.cabal
└── LICENSE
```

This repository also has `chapter1/` for learning materials and `data/` for example data. The example described below is in `app/Sumlist.hs`.

## Run `Sumlist.hs`

From the project root, run the example with either Cabal or Stack:

### Cabal

```powershell
cabal exec -- runghc .\app\Sumlist.hs
```

### Stack

```powershell
stack runghc .\app\Sumlist.hs
```
