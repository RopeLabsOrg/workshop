# Visitors

You can download the:
 - 101: [slides](bondage-workshop-101-slides.pdf) or [handout](bondage-workshop-101-handouts.pdf)
 - 102: [slides](bondage-workshop-102-slides.pdf) or [handout](bondage-workshop-102-handouts.pdf)

# Contributing

This project contains a combined presentation and handout system for the Beginner Bondage Workshops. The 101 and 102 are separate decks built from the same shared sections.

## How It Works

Each deck has its own file, `bondage-workshop-101.md` and `bondage-workshop-102.md`. Sections that are the same in both live in `shared/` and are pulled in with a line like `<!-- INCLUDE: shared/consent.md -->`.

The decks use conditional sections:

- `<!-- SLIDES:START -->` and `<!-- SLIDES:END -->` - Content for presentation slides
- `<!-- HANDOUT:START -->` and `<!-- HANDOUT:END -->` - Content for handouts

The build script processes each deck to generate separate outputs:

1. Pulls in the shared sections
2. Removes handout sections to create slides
3. Removes slides sections to create handouts
4. Applies different styling for each output

## Usage

To build the PDFs for both decks, or just one:
```bash
./build.sh
./build.sh 101
```

To edit content:
1. Open the deck, or the file in `shared/` to change both decks
2. Edit content within the appropriate conditional sections
3. Run `./build.sh` to regenerate PDFs
