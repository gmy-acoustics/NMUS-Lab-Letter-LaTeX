%% =====================================================================
%%  nmusletter.cls  --  Cover-letter template for the
%%  Nonlinear & Medical Ultrasound Lab (NMUS Lab / 南信醫聲)
%%  Nanjing University of Information Science & Technology
%%
%%  Compile with XeLaTeX.
%%  Version 1.0  |  2026-12-03
%% =====================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{nmusletter}[2026/12/03 v1.0 NMUS Lab cover letter]

%% Usage
%% -----
%% \documentclass{nmusletter}
%% \letterdate{3 December 2026}   % optional
%% \begin{document}
%% \opening{Dear Editor,}
%% ... body ...
%% \closing{With kind regards,}
%% \signature{\textbf{Name}\\ Position\\ Affiliation\\ Email}
%% \end{document}

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax
\LoadClass[12pt,a4paper]{article}

%% ---------- engine ----------------------------------------------------
\RequirePackage{iftex}
\ifXeTeX\else
  \ClassError{nmusletter}%
    {This template requires XeLaTeX}%
    {Please compile with XeLaTeX.}
\fi

%% ---------- packages --------------------------------------------------
\RequirePackage{fontspec}
\RequirePackage{xeCJK}
\RequirePackage{graphicx}
\RequirePackage{xcolor}
\RequirePackage{tikz}
\RequirePackage{eso-pic}
\RequirePackage{microtype}
\RequirePackage[a4paper,left=21mm,right=21mm,top=47mm,bottom=25mm,nohead,nofoot]{geometry}
\RequirePackage[hidelinks]{hyperref}

\hypersetup{
  pdftitle={Cover Letter},
  pdfauthor={Nonlinear \& Medical Ultrasound Lab, NUIST},
  pdfsubject={Cover letter},
  pdfcreator={XeLaTeX}
}

\graphicspath{{assets/}}

%% ---------- fonts -----------------------------------------------------
\IfFontExistsTF{Times New Roman}
  {\setmainfont{Times New Roman}}
  {\setmainfont{TeX Gyre Termes}}

\IfFontExistsTF{Arial}
  {\setsansfont{Arial}}
  {\setsansfont{TeX Gyre Heros}}

\IfFontExistsTF{SimSun}
  {%
    \setCJKmainfont{SimSun}[BoldFont=SimHei, ItalicFont=KaiTi]
    \setCJKsansfont{SimHei}
    \setCJKmonofont{FangSong}
  }
  {%
    \setCJKmainfont{FandolSong-Regular}[BoldFont=FandolHei-Regular, ItalicFont=FandolKai-Regular]
    \setCJKsansfont{FandolHei-Regular}
    \setCJKmonofont{FandolFang-Regular}
  }

% Keep curly quotes in the Latin font so English quotations do not acquire
% CJK punctuation spacing (e.g. a gap before a following comma).
\xeCJKDeclareCharClass{Default}{"2018, "2019, "201C, "201D}

%% ---------- identity colours -----------------------------------------
\definecolor{nmusnavy}{HTML}{143560}   % deep navy from the lab seal
\definecolor{nmusblue}{HTML}{1A73CC}   % NUIST blue
\definecolor{nmusgray}{HTML}{5A6672}

%% ---------- letterhead geometry (all lengths are absolute) -----------
\newlength{\nmus@margin}
\setlength{\nmus@margin}{21mm}

\newcommand{\nmus@wordmarkheight}{7.3mm}
\newcommand{\nmus@sealheight}{17.2mm}
\newcommand{\nmus@ruleone}{35.8mm}     % y-distance from paper top
\newcommand{\nmus@ruletwo}{37.0mm}

%% ---------- first-page letterhead ------------------------------------
\newcommand{\nmus@letterhead}{%
  \begin{tikzpicture}[remember picture, overlay]
    % University lock-up (emblem + Chinese/English name)
    \node[anchor=north west, inner sep=0pt]
      at ([xshift=\nmus@margin, yshift=-15mm]current page.north west)
      {\includegraphics[width=62mm]{nuist-lockup.png}};

    % Lab lock-up: seal on the left, wordmark + English name on the right
    \node[anchor=east, inner sep=0pt]
      at ([xshift=-\nmus@margin, yshift=-23.3mm]current page.north east)
      {%
        \begin{tabular}{@{}c@{\hspace{2.5mm}}c@{}}
          \begin{minipage}[c]{17.4mm}\centering
            \includegraphics[height=\nmus@sealheight]{nmus-seal.png}
          \end{minipage} &
          \begin{minipage}[c]{42mm}\centering
            \includegraphics[height=\nmus@wordmarkheight]{nmus-wordmark.png}\par
            \vspace{0.1mm}
            {\fontsize{6.6}{8}\selectfont\color{nmusnavy}%
             \textls[80]{NUIST NONLINEAR \& MEDICAL}\par}
            \vspace{-0.2mm}
            {\fontsize{6.6}{8}\selectfont\color{nmusnavy}%
             \textls[80]{ULTRASOUND LAB}\par}
          \end{minipage}
        \end{tabular}%
      };

    % Double rule
    \draw[color=nmusnavy, line width=2.2pt, line cap=butt]
      ([xshift=\nmus@margin, yshift=-\nmus@ruleone]current page.north west) --
      ([xshift=-\nmus@margin, yshift=-\nmus@ruleone]current page.north east);
    \draw[color=nmusblue, line width=0.55pt, line cap=butt]
      ([xshift=\nmus@margin, yshift=-\nmus@ruletwo]current page.north west) --
      ([xshift=-\nmus@margin, yshift=-\nmus@ruletwo]current page.north east);
  \end{tikzpicture}%
}

%% ---------- footer on every page -------------------------------------
\newcommand{\nmus@footer}{%
  \begin{tikzpicture}[remember picture, overlay]
    \node[anchor=north, inner sep=0pt]
      at ([yshift=13mm]current page.south)
      {\fontsize{6.4}{7.8}\selectfont\color{nmusgray}%
       NUIST Nonlinear \& Medical Ultrasound Lab
       \enspace\textperiodcentered\enspace
       Nanjing University of Information Science \& Technology
       \enspace\textperiodcentered\enspace
       No.~219 Ningliu Road, Nanjing 210044, China%
       \ifnum\value{page}>1\relax
         \enspace\textperiodcentered\enspace\thepage
       \fi};
    \fill[color=nmusnavy]
      ([xshift=\nmus@margin, yshift=16mm]current page.south west) rectangle
      ([xshift=-\nmus@margin, yshift=17.1mm]current page.south east);
  \end{tikzpicture}%
}

\AddToShipoutPictureBG*{\nmus@letterhead}
\AddToShipoutPictureBG{\nmus@footer}

%% ---------- letter commands ------------------------------------------
\newcommand{\nmus@date}{}
\newcommand{\letterdate}[1]{\gdef\nmus@date{#1}}

\newcommand{\opening}[1]{%
  \begingroup
    \ifx\nmus@date\@empty\else
      {\raggedleft\small\color{nmusgray}\nmus@date\par}%
      \vspace{2.6mm}%
    \fi
  \endgroup
  \noindent #1\par
  \vspace{2.4mm}%
}

\newcommand{\closing}[1]{%
  \par\vspace{4mm}%
  \noindent #1\par
  \vspace{6mm}%
}

\newcommand{\signature}[1]{%
  \noindent
  \begin{minipage}{\textwidth}
    \setlength{\parindent}{0pt}%
    \setlength{\parskip}{0pt}%
    \linespread{1.0}\selectfont
    #1%
  \end{minipage}\par
}

%% Optional scanned/written signature: \signatureimage[width]{file}
\newcommand{\signatureimage}[2][34mm]{%
  \includegraphics[width=#1]{#2}\\[-1.5mm]%
}

%% ---------- typography ------------------------------------------------
\setlength{\parindent}{0pt}
\setlength{\parskip}{6.4pt plus 2pt minus 1pt}
\linespread{1.05}
\setlength{\emergencystretch}{1.5em}
\pagestyle{empty}
\raggedbottom
\widowpenalty=10000
\clubpenalty=10000

\endinput
