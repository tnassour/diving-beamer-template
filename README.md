# Underwater Beamer Theme (FFESSM / CST) — logo-matched edition

A Beamer theme package (`beamerthemeUnderwater.sty`) with a flat,
modern design (blue "underwater" gradient background, geometric sans
heading font, thin rules, a slim progress bar). The color palette is
matched to the real **FFESSM** and **CST** (Club Subaquatique
Thiernois) logos: FFESSM blue for the background, CST teal as the
main accent (headings, bullets, block headers, progress bar), and
FFESSM red used sparingly for a single highlight (the title-page
underline), echoing the red line under FFESSM's own wave logo.

## Files

- `beamerthemeUnderwater.sty` — the theme itself. This is the only file
  you need to reuse in another project (just copy it next to your `.tex`
  file, or install it in your local texmf tree).
- `main.tex` — example presentation showing how to use the theme.
- `images/ffessm-logo.png`, `images/cst-logo.png` — the real logos you
  provided. Swap these for updated versions any time; any PNG works.
- `images/make_placeholders.tex` — kept for reference only (the TikZ
  source used for the earlier generic placeholder badges — not used
  by `main.tex` anymore, safe to delete).

## Usage

```latex
\documentclass[aspectratio=169]{beamer}

% FFESSM logo only:
\usepackage{beamerthemeUnderwater}

% FFESSM logo + optional Club logo:
\usepackage[clublogo]{beamerthemeUnderwater}

% Remove white background cards behind the logos:
\usepackage[clublogo, transparentlogo]{beamerthemeUnderwater}

\ffessmlogo{images/logo_ffessm.png}
\clublogo{images/logo_cst.png}   % only read/shown if [clublogo] option is set

\title{Your title}
\subtitle{Your subtitle}
\author{Your name}
\institute{Your club / commission}
\date{\today}

\begin{document}
\begin{frame}[plain]\titlepage\end{frame}
% ... your content frames ...
\end{document}
```

Compile normally with `pdflatex main.tex` (run twice for correct page
numbers / TOC).

## Customizing

- Colors are defined near the top of the `.sty` file as `uwSurface`
  (blue/teal blend, gradient top), `uwBg` (deep FFESSM blue, gradient
  bottom / main background), `uwPanel` (block body background),
  `uwAccent` (CST teal — headings/rules/bullets/progress bar/block
  title bar), `uwAccentRed` (FFESSM red, used only for the title-page
  underline), `uwAccent2` (light aqua, bubble decorations), `uwText`
  and `uwMuted` — change the RGB values if your logos are ever updated.
- The bubbles and soft corner glows are drawn once (static, not
  per-frame) in `\setbeamertemplate{background}`, confined to the
  margins/corners so the text area stays fully clear — tweak the
  `\foreach` coordinate lists there to add/remove/move them.
- Block titles (e.g. "Loi de Boyle-Mariotte") use their own coral
  background (`fg=uwBg, bg=uwAccent`) so the header bar is always
  visually distinct from both the page background and the block body.
- Logos appear in white rounded "chips" in two places: the title page
  (large) and the footline of every slide (small). Edit
  `\setbeamertemplate{title page}` or `\setbeamertemplate{footline}` in
  the `.sty` if you want a different layout (e.g. logo only on the
  title page), or change the chip's `inner sep=` / `rounded corners=`
  in `\uw@logochip` for a different card style.
- Heading font is `\fontfamily{pag}` (Avant Garde clone, geometric) via
  `\uwheadingfont`; body text uses Helvetica-clone (`helvet`). Both come
  from standard `pdflatex`/PSNFSS — no special font installation needed.

## Requirements

Standard TeX Live / MiKTeX install: `beamer`, `tikz`, `xcolor`,
`etoolbox`, `graphicx` (all commonly bundled).
