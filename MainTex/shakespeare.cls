\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{shakespeare}[2025/07/31 Play script class]

\LoadClass[11pt,twoside]{book}

% Packages

\RequirePackage{fontspec}

\RequirePackage{titlesec}
\RequirePackage{graphicx}
\RequirePackage{fancyhdr}
\RequirePackage{emptypage}
\RequirePackage{etoolbox}
\RequirePackage{titling}
\RequirePackage{mwe}
\RequirePackage{shakespeare} % load our custom play tools

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%% Fonts %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\setmainfont{GaramondPremierPro.ttf}[
  Path = ./fonts/, % directory containing the font file (optional)
  Extension = .ttf,
  UprightFont = *Regular,
  BoldFont = *Semibold,
  ItalicFont = *Italic,
  BoldItalicFont = GaramondPremierProSemiboldCaption.otf
]

% Our font for uppercase letters
\newfontfamily\upfont[Ligatures=TeX,Color=FF0000]{Latin Modern Roman}

% Load your fonts
\newfontface\headingCapFont{Ivory-Headline-Regular-676b.otf}[
  Path=./fonts/, % adjust this if needed
  Extension = .otf,
  UprightFont = *, % optional,
  Scale = 1.25
]

\newfontface\headingBodyFont{LibreBaskerville-Regular.otf}[
  Path=./fonts/,
  Extension = .otf,
  UprightFont = *
]

\newcommand{\Art}[1]{{\headingCapFont #1}}