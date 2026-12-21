%% PJRfigure.cls -- condensed replacement for PJRthesis.cls (4972 lines), for the superconductivity timeline figure only.
%%
%% Use:  \documentclass[final,biblatex,colorlinks,showsubbibsintoc,smallbib,OldScience]{PJRfigure}
%% The original PJRthesis options may be left in the \documentclass line: only the colour options (UCPH, BrightUCPH, OldScience,
%% BrightOldScience, Science) do anything here, all other options are silently ignored. Extra options: 'charter' uses the free Charter text font instead of Lucida, 'nolucida' falls back
%% to Computer Modern (useful when the Lucida fonts are not installed - but then the text in the figure looks different!).
%%
%% Compile as before: latex -> dvips -> ps2pdf (PSTricks).
%%
%% Extra option 'table' (needed for Superconductivity_Timeline_table.tex, NOT for the figure): also sets up what the table
%% document uses from PJRthesis: biblatex (bibtex backend, same settings as PJRthesis), hyperref, longtable, colortbl, multicol,
%% datetime, pifont. Use it together with macros_min.tex, which then also defines \fullcite. Compile: latex, bibtex, latex, latex,
%% then dvips + ps2pdf. Without 'table' none of these packages are loaded, so the figure compiles as lightly as before.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{PJRfigure}[2026/12/19 Condensed class for the superconductivity timeline figure]

\RequirePackage{etoolbox}      % \ifdefstring, \providelength used by the figure file
\RequirePackage{xifthen}       % \ifthenelse (loads ifthen and calc as well)

% ---------------------------------------------------------------------------------------------------------------------------------
% Options: colour scheme (same names and meaning as in PJRthesis.cls); everything else is ignored
\newif\ifPJR@lucida \PJR@lucidatrue
\newif\ifPJR@charter \PJR@charterfalse
\newif\ifPJR@table \PJR@tablefalse
\newif\ifPJR@colorlinks \PJR@colorlinksfalse
\def\PJR@colorchoice{newgreen}                       % PJRthesis default
\DeclareOption{UCPH}{            \def\PJR@colorchoice{red}}
\DeclareOption{BrightUCPH}{      \def\PJR@colorchoice{superred}}
\DeclareOption{OldScience}{      \def\PJR@colorchoice{green}}
\DeclareOption{BrightOldScience}{\def\PJR@colorchoice{supergreen}}
\DeclareOption{Science}{         \def\PJR@colorchoice{newgreen}}
\DeclareOption{nolucida}{\PJR@lucidafalse}
\DeclareOption{charter}{\PJR@lucidafalse\PJR@chartertrue}
\DeclareOption{table}{\PJR@tabletrue}
\DeclareOption{colorlinks}{\PJR@colorlinkstrue}   % only has an effect together with 'table' (links need hyperref)
\DeclareOption*{}
\ProcessOptions\relax

% ---------------------------------------------------------------------------------------------------------------------------------
% Base class: the 'final' layout of PJRthesis uses extbook at 9pt (all font sizes in the figure are relative to this)
\LoadClass[9pt,twoside]{extbook}

\RequirePackage{geometry}
\geometry{a4paper,twoside}
\RequirePackage[utf8]{inputenc}
\ifPJR@table
  % --- table document only: language, quotation marks, table packages (same relative order as in PJRthesis) ---
  \RequirePackage[english]{babel}
  \RequirePackage{csquotes}              % used by biblatex (\mkbibquote)
  \RequirePackage{longtable}
  \RequirePackage{colortbl}              % \rowcolor, \cellcolor (loaded before xcolor, as in PJRthesis)
  % --- biblatex and its settings: copied verbatim from PJRthesis.cls (lines 742-847, without the Danish strings) ---
  \RequirePackage[backend=bibtex,natbib=true,defernumbers=true,doi=false,urldate=long,giveninits=true,sorting=none,style=numeric-comp,maxbibnames=3,maxcitenames=1,block=ragged]{biblatex}%
      \def\newblockpunct{%
        \unspace\space
        \hskip  0.2em
        \@plus  0.1em
        \@minus 0.05em}
  \def\UrlBreaks{\do\/\do\a\do\b\do\c\do\d\do\e\do\f\do\g\do\h\do\i\do\j\do\k\do\l\do\m\do\n\do\o\do\p\do\q\do\r\do\s\do\t\do\u\do\v\do\w\do\x\do\y\do\z\do\A\do\B\do\C\do\D\do\E\do\F\do\G\do\H\do\I\do\J\do\K\do\L\do\M\do\N\do\O\do\P\do\Q\do\R\do\S\do\T\do\U\do\V\do\W\do\X\do\Y\do\Z\do0\do1\do2\do3\do4\do5\do6\do7\do8\do9\do=\do/\do.\do:}
  \setcounter{biburlnumpenalty}{9000}%
  \setcounter{biburllcpenalty}{9000}%
  \setcounter{biburlucpenalty}{9000}%
  \NewBibliographyString{available}
  \DefineBibliographyStrings{english}{available = {available at},}
  \DeclareFieldFormat{url}{\bibstring{available}\addcolon\space\url{#1}}
  \DeclareFieldFormat{urldate}{\addcomma\space\bibstring{urlseen}\space#1}
  \renewbibmacro{in:}{\ifentrytype{article}{}{\printtext{\bibstring{in}\intitlepunct}}}
  \DeclareFieldFormat{issn}{}
  \AtEveryBibitem{%
    \clearfield{issn}%
    \clearfield{archivePrefix}%
    \clearfield{pmid}%
    \clearfield{eprint}%
    \ifentrytype{book}{\clearfield{doi}}{}%
  }
  \DeclareFieldFormat[phdthesis]{title}{\mkbibquote{#1}}
  \DeclareFieldFormat[report]{title}{\mkbibquote{#1}}
  \DeclareFieldFormat[techreport]{title}{\mkbibquote{#1}}
  \DeclareFieldFormat[book]{title}{%
    \iffieldequalstr{keywords}{master_report}%
    {\mkbibquote{#1}}%
    {\mkbibemph{#1}}%
  }
  \DefineBibliographyStrings{english}{techreport = {Experimental report}}
  \DeclareFieldFormat[misc]{title}{%
    \iffieldequalstr{keywords}{master_personalcomm}%
      {\mkbibemph{#1}}%
      {%
        \iffieldequalstr{keywords}{master_website}%
          {\mkbibemph{#1}}%
          {%
            \iffieldequalstr{keywords}{master_manual}%
            {\mkbibemph{#1}}%
            {\mkbibquote{#1}}%
          }%
      }%
  }
  \DefineBibliographyStrings{english}{andothers={\etal}}
  \renewbibmacro*{volume+number+eid}{%
    {\bfseries\printfield{volume}}%
    \setunit*{\addcolon}
    \printfield{number}%
    \setunit{\addcomma\space}%
    \printfield{eid}}
  \DeclareFieldFormat{pages}{\mkfirstpage[{\mkpageprefix[bookpagination]}]{#1}}
  \newcommand{\etal}{{\itshape et~al.}}    % used for 'and others' in the bibliography (from PJRthesis.cls line 3777)
\fi
\RequirePackage[dvipsnames]{xcolor}     % must come before pstricks
\RequirePackage{calc}
\RequirePackage[version=3]{mhchem}      % \ce{} in the point labels (version=3 syntax, as in PJRthesis)
\RequirePackage[final]{microtype}       % the main file calls \DisableLigatures
\RequirePackage{graphicx}               % \scalebox
\RequirePackage{setspaceenhanced}
\RequirePackage{fancyhdr}               % main file calls \fancyhf{} and \headrulewidth
\RequirePackage{subdepth}               % changes the depth of subscripts -> affects labels like La$_3$Ni$_2$O$_7$
\RequirePackage{amsfonts}
\RequirePackage{amsmath}
\RequirePackage{amssymb}
\RequirePackage{pstricks}
\RequirePackage{pst-poly}               % \PstPolygon (pentagon/star markers)
\RequirePackage{pst-text}               % \pscharpath (white contour round labels)  [see note in answer: check this one]
\RequirePackage{pstricks-add}           % opacity keys, loads multido and pst-math
\RequirePackage{multido}
\RequirePackage{relsize}                % \smaller[n]
\ifPJR@table
  \RequirePackage{multicol}              % multicols for the list of all references
  \RequirePackage{pifont}                % \ding (check mark in the status cell)
  \RequirePackage{keyval}                % key=value interface of \SCpoint
  \PassOptionsToPackage{final}{hyperref}
  \PassOptionsToPackage{hyphens}{url}    % lets the DOI links break (hyperref loads url)
  \RequirePackage[breaklinks,pageanchor,pdfpagelayout=TwoPageRight,hypertexnames=false]{hyperref}
  \RequirePackage{breakurl}
  \RequirePackage{datetime}              % \newdateformat, \monthname
  \RequirePackage[hyphenation,lastparline]{impnattypo}   % affects the line breaking inside the table cells
  \RequirePackage[defaultlines=2,all]{nowidow}
\fi
\RequirePackage{expl3}                  % \fpeval (as in PJRthesis; on old TeX Live also add \RequirePackage{xfp})
\RequirePackage{xparse}

% \providelength is used by the figure file; PJRthesis gets it from the 'moredefs' package (which is not otherwise needed)
\providecommand*\providelength[1]{\ifdef{#1}{}{\newlength{#1}}}

% ---------------------------------------------------------------------------------------------------------------------------------
% Font: PJRthesis 'final' layout uses Lucida for everything
\ifPJR@lucida
  \RequirePackage[T1]{fontenc}
  \RequirePackage[altbullet,expert]{lucidabr}
  \RequirePackage{textcomp}
  \DeclareEncodingSubset{TS1}{hlh}{1}
\else
  \RequirePackage[T1]{fontenc}            % fallback (option 'nolucida'): Computer Modern, but still T1-encoded as in the Lucida setup
  \ifPJR@charter\RequirePackage{charter}\fi   % option 'charter': Bitstream Charter as a free, Lucida-like text font (part of psnfss)
\fi
\linespread{1.2}                         % line spacing of the final layout (affects the two-line tabular in the note box)

% Table row spacing of PJRthesis (lines 870-871 there). The two-line entries in the note box are tabulars, and this extra row
% height is what gives them their line distance: without it the two lines of such an entry are far too close together.
\RequirePackage{array}
\renewcommand{\arraystretch}{1.0}
\setlength\extrarowheight{4.7pt}

% PJRthesis starts in the 'fancy' page style (\normalfancystyle, line 4074 there). The main file's \fancyhf{} only clears
% the header/footer of that style: without this line the default 'headings' style puts a page number top right.
\pagestyle{fancy}

% ---------------------------------------------------------------------------------------------------------------------------------
% Colours (copied from PJRthesis.cls)
\ifthenelse{\equal{\PJR@colorchoice}{red}}{%
  \definecolor{KUcolor}{cmyk}{0.29,0.9,0.84,0.3}%
}{\ifthenelse{\equal{\PJR@colorchoice}{superred}}{%
  \definecolor{KUcolor}{cmyk}{0.16,1,1,0.08}%
}{\ifthenelse{\equal{\PJR@colorchoice}{green}}{%
  \definecolor{KUcolor}{cmyk}{0.78,0.4,0.82,0.35}%
}{\ifthenelse{\equal{\PJR@colorchoice}{supergreen}}{%
  \definecolor{KUcolor}{cmyk}{0.85,0.29,1,0.17}%
}{%
  \definecolor{KUcolor}{cmyk}{0.73,0.28,0.98,0.13}%   % newgreen
}}}}

\colorlet{figurecolor0}{Black}
\colorlet{figurecolor1}{KUcolor}
\definecolor{KUcolorred}{cmyk}{0.29,0.9,0.84,0.3}
\ifthenelse{\equal{\PJR@colorchoice}{red}\OR\equal{\PJR@colorchoice}{superred}}{%
  \definecolor{GreenKUcolor}{cmyk}{0.73,0.28,0.98,0.13}%
  \colorlet{figurecolor2}{CornflowerBlue}
  \colorlet{figurecolor3}{Dandelion}
  \colorlet{figurecolor4}{GreenKUcolor}
  \colorlet{figurecolor5}{Purple}
  \colorlet{figurecolor6}{LimeGreen}
  \colorlet{figurecolor7}{Periwinkle}
  \colorlet{figurecolor8}{RubineRed}
  \colorlet{figurecolor9}{Black!80!White}
}{%
  \colorlet{figurecolor2}{CornflowerBlue}
  \colorlet{figurecolor3}{Dandelion}
  \colorlet{figurecolor4}{LimeGreen!70!Yellow}
  \colorlet{figurecolor5}{Purple}
  \colorlet{figurecolor6}{KUcolorred}
  \colorlet{figurecolor7}{Periwinkle}
  \colorlet{figurecolor8}{RubineRed}
  \colorlet{figurecolor9}{Black!80!White}
}
\newcommand\PJR@mkcolors[1]{%
  \colorlet{figurecolor#1dark}{figurecolor#1!40!Black!50!figurecolor#1}%
  \colorlet{figurecolor#1light}{figurecolor#1!40!White}%
}
\PJR@mkcolors{1}\PJR@mkcolors{2}\PJR@mkcolors{3}\PJR@mkcolors{4}\PJR@mkcolors{5}
\PJR@mkcolors{6}\PJR@mkcolors{7}\PJR@mkcolors{8}\PJR@mkcolors{9}
\ifPJR@table\ifPJR@colorlinks
  \hypersetup{colorlinks=true,linktoc=page,linkcolor=KUcolor,citecolor=KUcolor,urlcolor=KUcolor}
\fi\fi

% ---------------------------------------------------------------------------------------------------------------------------------
% PSTricks figure helpers (copied from PJRthesis.cls)

% Frame round PSTricks figures: only drawn in draft modes, so it is empty in the final layout
\newcommand{\PSTricksFigureFrame}[2]{}

% linewidths
\newcommand{\psaxeslinewidth}{0.5pt}
\newcommand{\psaxeslinewidthPLUS}{0.6pt}
\newcommand{\standardLWsmall}{0.5pt}
\newcommand{\standardLW}{1.2pt}
\newcommand{\standardLWbig}{1.5pt}

% GLOBAL PSTricks defaults: the figure never names these, but its look depends on them (dash patterns, dotted grids, arrow heads,
% default line width)
\newcommand{\standarddash}{4pt 3pt}
\psset{dash=\standarddash}
\newcommand{\standardgriddot}{2pt}
\psset{dotsep=\standardgriddot}
\newcommand{\psarrowinset}{0.2}
\newcommand{\psarrowsize}{2pt 2.5}
\newcommand{\psarrowlength}{1.2}
\psset{arrowinset=\psarrowinset,arrowsize=\psarrowsize,arrowlength=\psarrowlength}
\psset{linewidth=\standardLW}

% axis ticks
\def\ticksize{3.5pt}
\newcommand\xTick[1][Black]{      \psline[linewidth=\psaxeslinewidth,linecolor=#1](0pt,0pt)(0pt,\ticksize) }
\newcommand\xTickminus[1][Black]{ \psline[linewidth=\psaxeslinewidth,linecolor=#1](0pt,0pt)(0pt,-\ticksize) }
\newcommand\yTick[1][Black]{      \psline[linewidth=\psaxeslinewidth,linecolor=#1](0pt,0pt)(\ticksize,0pt) }
\newcommand\yTickminus[1][Black]{ \psline[linewidth=\psaxeslinewidth,linecolor=#1](0pt,0pt)(-\ticksize,0pt) }
\endinput