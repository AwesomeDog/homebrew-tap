# Homebrew Tap

Personal Homebrew tap for [@AwesomeDog](https://github.com/AwesomeDog)'s projects.

## Installation

Nothing to set up. Install with the fully qualified name and Homebrew handles the rest: it taps
this repository automatically and grants trust to the single item you named (no `brew tap` or
`brew trust` needed).

```bash
brew install --cask AwesomeDog/tap/maxlaunchpad
brew install AwesomeDog/tap/soma
brew install AwesomeDog/tap/dbjack
brew install AwesomeDog/tap/rapidocr
```

## Available Casks

### [maxlaunchpad](https://github.com/AwesomeDog/maxlaunchpad)

A simple, reliable launcher that makes your most-used applications instantly accessible from the keyboard

```bash
brew install --cask AwesomeDog/tap/maxlaunchpad
```

## Available Formulae

### [dbjack](https://awesomedog.github.io/dbjack/)

Self-hosted web database console and SQL GUI for 8 database engines

```bash
brew install AwesomeDog/tap/dbjack
```

### [soma](https://github.com/AwesomeDog/soma)

Local knowledge-base search engine for natural-language and keyword search

```bash
brew install AwesomeDog/tap/soma
```

### [infrss](https://awesomedog.github.io/infinite-rss-reader/)

Infinite-scrolling RSS reader for Thunderbird

```bash
brew install AwesomeDog/tap/infrss
```

### [infrss-server](https://awesomedog.github.io/infinite-rss-reader/)

Server for Infinite RSS Reader

```bash
brew install AwesomeDog/tap/infrss-server
```

### [rapidocr](https://github.com/AwesomeDog/RapidOCR-CLI)

Standalone OCR command-line tool and HTTP server with bundled ONNX models

```bash
brew install AwesomeDog/tap/rapidocr
```

After installing, `rapidocr` is on your PATH with the OCR models bundled, so you can run it
right away: `rapidocr -img photo.png` for a single image, or `rapidocr serve` for the local
OCR API and web UI. Available for Apple Silicon macOS and Linux (x86_64 and arm64).

## Updating

```bash
brew update
brew upgrade --cask AwesomeDog/tap/maxlaunchpad
brew upgrade AwesomeDog/tap/soma
brew upgrade AwesomeDog/tap/infrss
brew upgrade AwesomeDog/tap/infrss-server
brew upgrade AwesomeDog/tap/dbjack
brew upgrade AwesomeDog/tap/rapidocr
```

## Uninstalling

```bash
brew uninstall --cask maxlaunchpad
brew untap AwesomeDog/tap
```
