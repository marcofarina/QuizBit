\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{quizbit}[2025/11/20 Classe per Quiz scolastici]

% --- 1. Gestione Opzioni della Classe ---
\newcommand{\quiz@mode}{2} % Default: Studente (cerchi vuoti)

\DeclareOption{soluzioni}{\renewcommand{\quiz@mode}{1}}
\DeclareOption{lettere}{\renewcommand{\quiz@mode}{3}}

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax

\LoadClass[a4paper,10pt,twoside]{article}

% --- 2. Pacchetti di Layout e Lingua ---
\RequirePackage[T1]{fontenc}
\RequirePackage[utf8]{inputenc}
\RequirePackage[italian]{babel}
\RequirePackage{geometry}
\RequirePackage{graphicx}
\RequirePackage{calc}
\RequirePackage{enumitem}
\RequirePackage{ifthen}
\RequirePackage{fancyvrb}   % Fix: spostato qui da main.tex
\RequirePackage{fancyhdr}   % Fix: aggiunto per header/footer (lo spazio headheight era già riservato)

% Carichiamo il nostro pacchetto logico per le domande
\RequirePackage{quizquestions}
\setquizmode{\quiz@mode}

% --- 3. Configurazione Geometria ---
\geometry{
    top=2cm, bottom=2cm, left=2.5cm, right=2.5cm,
    headsep=0.5cm, headheight=1.5cm, footskip=1cm
}
\setlength{\parindent}{0pt}

% --- 4. Stile predefinito per i listing di codice ---
\lstset{
    basicstyle=\small\ttfamily,
    breaklines=true,
    frame=single,
    rulecolor=\color{gray!60},
    backgroundcolor=\color{gray!5},
    xleftmargin=0.5em,
    xrightmargin=0.5em,
}

% --- 5. Header e Footer ---
% Metadata del quiz (popolati da \makequizheader)
\newcommand{\quiz@headmateria}{}
\newcommand{\quiz@headtitolo}{}

\pagestyle{fancy}
\fancyhf{}
\fancyhead[L]{\small\textit{\quiz@headmateria}}
\fancyhead[R]{\small\textit{\quiz@headtitolo}}
\fancyfoot[C]{\small-- \thepage\ --}
\renewcommand{\headrulewidth}{0.4pt}

% Stile 'plain' (usato automaticamente dalla prima pagina di \section)
\fancypagestyle{plain}{%
    \fancyhf{}%
    \fancyfoot[C]{\small-- \thepage\ --}%
    \renewcommand{\headrulewidth}{0pt}%
}

% Fix: \cleardoublepage ridefinito per garantire che le pagine bianche
% inserite tra copertina e contenuto siano veramente bianche (senza header).
\def\cleardoublepage{%
    \clearpage
    \if@twoside
        \ifodd\c@page\else
            \thispagestyle{empty}\null\clearpage
        \fi
    \fi
}

% --- 6. Retro della copertina (opzionale) ---
% Per default il retro della copertina è una pagina bianca. Con \setcoverback
% il docente può inserirvi un contenuto qualsiasi: un foglio risposte a lettura
% ottica, un formulario, istruzioni aggiuntive, ecc. Per inserire un PDF esterno
% servono il pacchetto pdfpages e \setcoverback{\includepdf{file.pdf}}.
\newif\ifquizbit@coverback
\newcommand{\quizbit@coverbackcontent}{}
\newcommand{\setcoverback}[1]{%
    \quizbit@coverbacktrue
    \renewcommand{\quizbit@coverbackcontent}{#1}%
}

% --- 7. Comando Copertina ---
\newcommand{\makequizheader}[7]{%
    % Salva metadata per gli header delle pagine successive
    \renewcommand{\quiz@headmateria}{#2}%
    \renewcommand{\quiz@headtitolo}{#3}%
    \begin{titlepage}
        \centering
        \vspace*{1cm}
        % Fix: test argomento vuoto con \ifthenelse (più robusto di \ifx&#1&)
        \ifthenelse{\equal{#1}{}}{%
            % Nessun logo
        }{%
            \includegraphics[width=8cm]{#1}\par
            \vspace{1cm}
        }

        {\Huge\bfseries #2\par}   % Materia
        \vspace{1cm}
        {\Large\bfseries #3\par}  % Titolo Test
        \vspace{1.5cm}

        % Fix: rimosso \begin{center} ridondante (già dentro \centering nella titlepage)
        \begin{minipage}{\dimexpr\textwidth-2cm\relax}
            \begin{tabular}{@{}l p{8cm}@{}}
                \textbf{Nome:}     & \underline{\hspace{8cm}} \\[0.5cm]
                \textbf{Cognome:}  & \underline{\hspace{8cm}} \\[0.5cm]
                \textbf{Classe:}   & \underline{\hspace{8cm}} \\
            \end{tabular}\par
            \vspace{1cm}
            \begin{tabular}{@{}l p{8cm}@{}}
                \textbf{Data:}       & #4 \\[0.3cm]
                \textbf{Durata:}     & #5 \\[0.3cm]
                \textbf{Punteggio:} & #6 \\
            \end{tabular}
        \end{minipage}

        \vfill
        \fbox{\begin{minipage}{0.85\textwidth}
            \textbf{Istruzioni:}\par
            #7
        \end{minipage}}
        \vfill
    \end{titlepage}
    % Retro della copertina: contenuto opzionale impostato con \setcoverback;
    % altrimenti la consueta pagina bianca di verso. \cleardoublepage (ridefinito
    % sopra) gestisce correttamente la pagina bianca di verso.
    \ifquizbit@coverback
        \quizbit@coverbackcontent
    \else
        \cleardoublepage
    \fi
}
