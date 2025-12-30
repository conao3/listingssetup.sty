# listingssetup.sty

A LaTeX package that provides sensible default configurations for the [listings](https://ctan.org/pkg/listings) package, giving you beautifully formatted code blocks out of the box.

## Overview

`listingssetup.sty` eliminates the need to manually configure the listings package for every document. It provides a carefully chosen set of defaults that work well for most use cases, including proper styling, line numbers, and frame formatting.

## Features

- Clean typography with small monospace fonts
- Italic comments and bold keywords for syntax clarity
- Shadowbox frames with automatic line breaking
- Left-side line numbers for easy reference
- Japanese localization for listing captions

## Installation

Copy `listingssetup.sty` to your LaTeX project directory, or install it to your local texmf tree:

```
~/texmf/tex/latex/listingssetup/listingssetup.sty
```

Then run `texhash` if installed to the texmf tree.

## Usage

Simply include the package in your document preamble:

```latex
\usepackage{listings}
\usepackage{listingssetup}
```

The package automatically applies its configuration. You can then use listings as usual:

```latex
\begin{lstlisting}[language=Python]
def hello():
    print("Hello, World!")
\end{lstlisting}
```

## Configuration Details

The package sets the following defaults:

| Setting | Value |
|---------|-------|
| Basic style | Small monospace |
| Comment style | Small italic |
| Keyword style | Small bold |
| Frame | Shadowbox |
| Line numbers | Left side |
| Line breaking | Enabled |

## Requirements

- LaTeX2e
- listings package

## License

This project is licensed under the GNU General Public License v3.0. See the [LICENSE](LICENSE) file for details.

## Author

conao3
