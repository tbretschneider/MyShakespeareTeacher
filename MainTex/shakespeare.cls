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

\setmainfont{Garamond Premier Pro .ttf}[
  Path = ./fonts/, % directory containing the font file (optional)
  Extension = .ttf,
  UprightFont = *Regular,
  BoldFont = *Semibold,
  ItalicFont = *Italic,
  BoldItalicFont = Garamond Premier Pro Semibold Caption.otf
]

% Our font for uppercase letters
\newfontfamily\upfont[Ligatures=TeX,Color=FF0000]{Latin Modern Roman}

% Load your fonts
\newfontface\headingCapFont{Ivory-Headline-Regular-676b.otf}[
  Path=./fonts/, % adjust this if needed
  Extension = .otf,
  UprightFont = *, % optional,
  Scale = 1.4
]

\newfontface\headingBodyFont{LibreBaskerville-Regular.otf}[
  Path=./fonts/,
  Extension = .otf,
  UprightFont = *
]

\XeTeXinterchartokenstate=1
\newXeTeXintercharclass \uppercaseclass

% Assign the new class to all Latin capital letters
\@tempcnta=`\A
\loop\unless\ifnum\@tempcnta>`\Z
  \XeTeXcharclass \@tempcnta \uppercaseclass
  \advance \@tempcnta by 1
\repeat

% Setup font change

\newcommand{\EnableUppercaseEffect}{
  \XeTeXinterchartokenstate=1
  \XeTeXinterchartoks 0 \uppercaseclass = {\begingroup\headingCapFont}
  \XeTeXinterchartoks \uppercaseclass 0 = {\endgroup}
  \XeTeXinterchartoks 4095 \uppercaseclass = {\begingroup\headingCapFont}
  \XeTeXinterchartoks \uppercaseclass 4095 = {\endgroup}
}

% 2) Inactive: interchar tokens do nothing
\newcommand{\DisableUppercaseEffect}{
  \XeTeXinterchartokenstate=1
  \XeTeXinterchartoks 0 \uppercaseclass = {}
  \XeTeXinterchartoks \uppercaseclass 0 = {}
  \XeTeXinterchartoks 4095 \uppercaseclass = {}
  \XeTeXinterchartoks \uppercaseclass 4095 = {}
}

\newcommand{\headings}[1]{%
  {\EnableUppercaseEffect
    \headingBodyFont   #1%
   \DisableUppercaseEffect
  }%
}
