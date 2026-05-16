# QuizBit

A LaTeX class for creating professional multiple-choice quizzes and school tests. QuizBit handles layout, cover page, headers, and answer rendering — so you can focus on writing questions.

## Features

- **Three output modes** selectable via class option:
  - Default (no option): student version with empty circles
  - `[lettere]`: A) B) C) D) labels instead of circles
  - `[soluzioni]`: filled circle marks the correct answer
- **Automatic headers and footers** with subject name, test title, and page number
- **Smart cover page** with optional logo, student data fields, and instructions box
- **Question environment** with compile-time error if options are missing
- **Full support** for math formulas, code blocks, and inline code in both questions and answers
- **Blank page handling** for two-sided printing: pages inserted by `\cleardoublepage` are guaranteed to have no header or footer

## Requirements

Any modern TeX distribution (TeX Live 2020+, MiKTeX, MacTeX) with the following packages (all included in standard distributions):

`geometry`, `graphicx`, `enumitem`, `fancyhdr`, `fancyvrb`, `listings`, `amsmath`, `xcolor`, `ifthen`, `needspace`, `calc`, `babel` (italian), `fontenc`, `inputenc`

## File Structure

```
QuizBit/
├── template/
│   ├── quizbit.cls          # Main class — layout, cover page, headers
│   ├── quizquestions.sty    # Question logic — modes, answer rendering
│   ├── main.tex             # Example document
│   ├── domande.tex          # Example questions (included by main.tex)
│   └── logo.png             # Optional logo for the cover page
├── .gitignore
├── LICENSE
└── README.md
```

## Usage

### Compilation

```bash
pdflatex main.tex
```

> **Note:** this template is designed for **pdfLaTeX**. If you use LuaLaTeX or XeLaTeX, remove `\usepackage[T1]{fontenc}` and `\usepackage[utf8]{inputenc}` from the class file.

### Class Options

```latex
\documentclass{quizbit}           % student version (empty circles)
\documentclass[lettere]{quizbit}  % A) B) C) D) labels
\documentclass[soluzioni]{quizbit} % filled circle on correct answer
```

You can combine with standard `article` options:

```latex
\documentclass[soluzioni,12pt]{quizbit}
```

## Cover Page

The `\makequizheader` command generates the cover page. It takes 7 arguments:

```latex
\makequizheader
  {logo.png}        % 1. Logo file path (leave empty {} for no logo)
  {Subject name}    % 2. Subject (shown large at the top)
  {Test title}      % 3. Title (shown below subject)
  {Month Year}      % 4. Date
  {60 minutes}      % 5. Duration
  {30 points total} % 6. Score info
  {Instructions...} % 7. Instructions box content (supports full LaTeX)
```

### Back of the Cover Page

By default the back of the cover page is left blank (for two-sided printing).
Use `\setcoverback` in the preamble to place arbitrary content there instead —
an optical-mark answer sheet, a formula sheet, extra instructions, and so on:

```latex
\setcoverback{Any LaTeX content here}
```

To insert an external PDF (e.g. a scannable answer sheet), load `pdfpages`:

```latex
\usepackage{pdfpages}
\setcoverback{\includepdf[pages=1]{answer-sheet.pdf}}
```

If `\setcoverback` is never called, the behaviour is unchanged (blank back page).

## Writing Questions

All questions go inside an `enumerate` environment in the main document:

```latex
\begin{enumerate}[leftmargin=*, label=\textbf{\arabic*.}, itemsep=1em]
    \input{domande.tex}
\end{enumerate}
```

### Basic Question

```latex
\begin{question}
    Question text goes here.
    \setoptions
        {First option}   % A
        {Second option}  % B
        {Third option}   % C
        {Fourth option}  % D
        {2}              % correct answer: 1=A, 2=B, 3=C, 4=D
\end{question}
```

### Question with Inline Code

```latex
\begin{question}
    What does \texttt{chmod +x script.sh} do?
    \setoptions
        {...}
        {...}
        {Adds execute permission to the file}
        {...}
        {3}
\end{question}
```

### Question with a Code Block

```latex
\begin{question}
    Examine the following script:
    \begin{lstlisting}[language=bash]
#!/bin/bash
echo "Hello, $USER"
    \end{lstlisting}
    What does this script print?
    \setoptions{...}{...}{...}{...}{N}
\end{question}
```

### Question with Math

```latex
\begin{question}
    How many usable host addresses does a \( /28 \) subnet provide?
    (Formula: \( 2^{32-n} - 2 \))
    \setoptions{12}{14}{16}{30}{2}
\end{question}
```

### Math or Code in Answers

Math formulas and `\texttt{...}` work directly inside `\setoptions` arguments:

```latex
\setoptions
    {\( 11001000_2 \)}
    {\( 11000100_2 \)}
    {\( 10101000_2 \)}
    {\( 11010000_2 \)}
    {1}
```

> **Note:** `\verb` and verbatim environments do **not** work inside `\setoptions` arguments (LaTeX limitation). Use `\texttt{...}` or `\lstinline{...}` for inline code in answers.

## Code Listing Style

A default listing style is set in the class. You can override it in your document with `\lstset{...}` after `\begin{document}`:

```latex
\lstset{
    language=Python,
    numbers=left,
    numberstyle=\tiny,
}
```

## License

MIT License — feel free to use, modify, and distribute.
