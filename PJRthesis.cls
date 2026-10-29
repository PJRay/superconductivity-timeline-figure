%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% 
%%  Document class PJRthesis
%%  ====================================================================================================================================================
%% 
%%  This class was made to get a nice looking thesis following the logic of a typical master's or PhD thesis at the University of Copenhagen, in 
%%  particular the Faculty of Science. I made it for my own master's thesis, and followed their guideline for the front page, which is automatically
%%  generated for the final/preprint looks of the document, given the input of the writer in the needed commands (shown below).
%% 
%% 
%%  Overview of class options
%%  ----------------------------------------------------------------------------------------------------------------------------------------------------
%% 
%%  For a nice looking thesis that behaves differently depending on the document draft state:
%% 
%%    draft:  
%%      The document is in full draft mode, compiling with simple settings, a simple front page, and using standard fonts and layout. This compiles
%%      faster, and is fine to read through when doing initial work. Labels and references are shown in the text, to help the writer proof-read and
%%      work on the document efficiently. Included figures are only shown as outlines, making the compile and PDF conversion quicker - if a figure is
%%      to be shown even in draft mode, include draft=false as an option in your \includegraphis command for that specific figure.
%% 
%%    papersave:  
%%      The document is in full draft mode like above, but margins and font sizes are smaller in order to print on less paper. This is not good for 
%%      doing figures, since sizes are not to spec - but for writing and reading through text this is fine. 
%% 
%%    preprint:
%%      The document uses the final layout including the final front page and the right fonts, but all of the draft behavior is still there: Labels 
%%      and references are shown, and included figures are shown with outlines.
%% 
%%    final (DEFAULT):
%%      The document is in the final version, where labels and references are hidden and all figures are included. Compiling this might take a little 
%%      while, but then the document is ready for print!
%% 
%%  Other options for the class, all optional:
%% 
%%    UCPH / BrightUCPH / OldScience / BrightOldScience / Science (DEFAULT):
%%      Sets the main color of the document and uses the corresponding correct UCPH logo on the front page of the thesis. The new Science logo is the
%%      Science option, while the UCPH/OldScience are the old standard logos (all of UCPH and old Science logo), while BrightUCPH/BrightOldScience 
%%      are enhanced color versions of those.
%% 
%%    KUwomen:
%%      If called, the '150 years of women at UCPH' logo will be placed on the page behind the front page. This is only implemented for the English
%%      language logo, but there also exists a Danish one, if you really need it (then implement it by searching for KVINDER_150-WOMEN_150-graphics)
%% 
%%    english (DEFAULT) / danish:
%%      Sets the language used in the thesis - making hyphenation, chapter names, the front page, etc. the right language. 
%% 
%%    utf8 (DEFAULT) / latin1 / applemac / all the other standard encodings listed in http://texdoc.net/texmf-dist/doc/latex/base/inputenc.pdf:
%%      Sets the input encoding of the document, sent directly to the inputenc package.
%% 
%%    shortrefs (DEFAULT) / longrefs:
%%      Use short or long names for pages, chapters, sections, figures, etc. when cross referencing with automatic naming using \cref{} etc. Words at 
%%      the beginning of sentences (done with \Cref{} etc.) will always be fully written in the long format.
%% 
%%    upperrefs (DEFAULT) / lowerrefs:
%%      Use upper-case or lower-case names for chapters, sections, figures, etc. when cross referencing with automatic naming using \cref{} etc. Pages
%%      (done with \cpageref{} and \Cpageref{}) will always be written in lower case. 
%% 
%%    showlayout:
%%      The layout (margins, header/footer height, etc.) are shown as simple lines on the background of each page. This option works for all draft/
%%      preprint/final versions.
%% 
%%    highlightrefs:
%%      All references, set with \ref, \eqref, \cref, \vref, etc. are highlighted with colored boxes underneath them, to allow for easy checking of
%%      formatting, automated naming and placement referencing, etc. This is for double checking things, and should be turned off on the final runs.
%% 
%%    showfxnotes:
%%      Show fxnotes from the fixme package in margins, even if the final mode has been set.
%%   
%%    frontmatterintoc (DEFAULT) / nofrontmatterintoc:
%%      Should the frontmatter parts (ToC,LoF,Lot,LoA) be shown in the table of contents?
%%   
%%    smallbib:
%%      Set the font size of references in the bibliography list to be small instead of normal (is only done for the final layout).
%%   
%%    natbib (DEFAULT) / biblatex (DOES NOT WORK AUTOMATICALLY YET! KEYWORD SECTIONS ARE MANUAL..!):
%%      Use natbib or bibLaTeX for reference handling.
%%
%%    colorlinks:
%%      Always have links be colored (not only in preprint/draft/papersave)
%%
%%    showsubsubsectionsintoc:
%%      The default is to only show part, chapters, sections, and subsections in the table of contents, if this is set the subsubsections will also
%%      be shown!
%%
%%    showsubbibsintoc:
%%      Show sections of the bibliography in the table of contents! Note that this is still super duper manual, and the names and such are manually
%%      defined in this cls file somewhere! It also only works when using biblatex, not natbib.
%%
%%    thumbindexes:
%%      Use thumb indexes in the document (this feature is still semi-manual in here in the class file!! - search for \overviewR and \overviewL) to
%%      do the settings correct!
%%
%%    draftfigures:
%%      Send the draft setting to the graphicx package, no matter the other settings of the document. This can be useful for faster compiles temporarily.
%%      This also calls \figuremode{draft}, since there is no need to look at the larger vector versions of figures just to get a bounding box.
%%
%%    movemarginsin:
%%      This is related to thumbindexes. If your printer can't print to the margin, the standard thumb indexes might be cut off. This setting moves
%%      the content of all pages inwards (so: right on left pages, and left on right pages), such that the printer will print the thumb index blobs in
%%      the margin, and you can then manually cut off part of the page to get to the edge with the print.
%% 
%% 
%%  Overview of defined commands used in the class
%%  ----------------------------------------------------------------------------------------------------------------------------------------------------
%% 
%%  Used for the \makefrontpage and \makefrontmatter commands, which automatically create the front page and back side of the front page with signature
%%  lines and information about the thesis. 
%%  
%%  Some of these values are also set in the PDF info, so make sure to use \texorpdfstring{for text}{for PDF} when using special characters and math!
%%  
%%      \bibliographyfilename{}      filename of bibliography file, assuming extension .bib
%%      \author{}                    author
%%      \title{}                     title
%%      \subtitle{}                  subtitle
%%      \submissiondate{}{}{}        submission date (format {dd}{mm}{yyyy})
%%      \advisors{}{}                advisor(s) (format {advisor name(s)}{number of advisors})
%%      \university{}                university (University of Copenhagen or Københavns Universitet)
%%      \faculty{}                   faculty
%%      \institute{}                 institute
%%      \thesislocation{}            location
%%      \thesistype{}                thesis type (master or phd)
%%      \thesissubject{}             thesis subject/field
%%      \thesislink{}                thesis link/url (can be left empty and will then be ignored)
%%      \KUgridcolor{}               the KU circle grid on top of the front page image; none, grey, dark, or light
%%      \frontpageimage{}            front page image, set to argument to none if there is no image yet 
%%      \frontpagedescription{}      optional short description of the front page image
%%  
%%  Used for the \makecontentspages command which creates the table of contents, list of figures, tables, and abbreviations:
%%      
%%      \ToCintro{}    text before table of contents
%%      \LoFintro{}    text before list of figures
%%      \LoTintro{}    text before list of tables
%%      \LoAintro{}    text before list of abbreviations
%%      \Pubintro{}    text before list of publications
%%      \Bibintro{}    text before bibliography
%%  
%%  Commands and functions used through the document
%%  
%%      \frontmatterintoc{yes/no}     set whether or not to show ToC,LoF,LoT,LoA in the ToC  (alternative to the frontmatterintoc/nofrontmatterintoc package option)
%%      \makefrontpage                create the front page
%%      \makefrontmatter              create the front matter page
%%      \makecontentspages            create the contents pages
%%      \makebibpages                 create the bibliography with the bibtex file bibfile.bib
%%      
%%      \makepreface{txt}             create the preface with text fetched from "txt.tex" 
%%      \makeabstractUK{txt}          create English languaged abstract with text fetched from "txt.tex"
%%      \makeabstractDK{txt}          create Danish languaged abstract with text fetched from "txt.tex" - not mandatory unless thesis written in Danish!
%%      \makepublicationoverview{txt} create a list of publications that the thesis is based on, so they can be referred to easily
%%      
%%      \partwrapper{name}{label}[quote][author][where]  
%%                                    make a new part with the part page and a fitting label for referencing, with the optional quote (and optional author as well) to put on the blank page after the part page
%%      
%%      \frontmatter                  run this before creating any content (before \makefrontpage) - changes page numbering 
%%      \mainmatter                   run this before inputting normal chapters - changes page numbering 
%%      \appendixes                   run this before inputting appendix chapters - changes page and chapter numbering 
%%      \publicationmatters           run this before inserting the pdf files of publications that the thesis is based on
%%      \backmatters                  run this before inputting bibliography as the last pages of the document
%%      
%%      \typeouttolog{text}           write something as a mark in the compile log (good for debugging)
%%
%%      \publicationref{name}         refer to a given publication with a hyperlink to the page where it is included
%%      
%%      \loa{abbr.}{explanation}      add abbreviation to the list of abbreviations
%%  
%%  
%%  Example of a typical use
%%  ----------------------------------------------------------------------------------------------------------------------------------------------------
%%  
%%    ...
%%    
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{PJRthesis}[2017/11/10 Nice looking thesis that divides draft, preprint, and final versions]



%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Start up the automated settings used throughout the class code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% ======================================================================================================================================================
% Defining \ifdef{\mymacro}{YES}{NO} to check if the macro is defined or not and \ifdefempty{\mymacro}{YES}{NO} to check if a macro is empty or not 

\RequirePackage{etoolbox}


% ======================================================================================================================================================
% Removing specific warnings from the compile output

\RequirePackage[immediate,debrief]{silence} %the immediate option turns on all filters below without calling them first
  \ErrorFilter[filesonSdrive]{latex}{Cannot determine size of graphic in S:/phd/work/xraylab} %files that are only placed on the S drive don't need one error and two warnings per file...
  \WarningFilter[sectstywarnings]{latex}{Command \underbar  has changed.}           %silence this warning from sectsty, which does not matter
  \WarningFilter[sectstywarnings]{latex}{Command \underline  has changed.}          % -
  \ErrorFilter{sectsty}{The sectsty package doesn't work with}
  \WarningFilter[commandwarnings]{latex}{Command \r invalid in math mode}           %this warning appears in some figures, but seems like it works fine anyway
  \WarningFilter[floatwarnings]{latex}{Float too large for page by}                 %don't mind floats that are a bit too large - I visually inspect myself instead
  \WarningFilter[footmarkwarnings]{latex}{Command \@footnotemark  has changed.}     %not sure where this came from, but it works fine, so ignore
  \WarningFilter[footmarkwarnings]{microtype}{Unable to apply patch `footnote'}     %might be related to the above
  \WarningFilter[bibtexwarnings]{biblatex}{Using fall-back bibtex backend}          %doesn't matter, bibtex (instead of biber) works for what's needed here
  \WarningFilter[bibtexwarnings]{biblatex}{Load 'inputenc' before biblatex}         %
  \WarningFilter[hyperrefwarnings]{hyperref}{You have enabled option `breaklinks'}  %the breakurl package fixes the problem, so this can be safely ignored
  \WarningFilter[fancyhdrwarnings]{fancyhdr}{\fancyhead's `E' option without twoside option is useless} %... I am using twoside, not sure why this shows up repeatedly
  \WarningFilter[relsizewarnings]{relsize}{Font size 4.62962pt is too small}        %it just uses 5pt instead, looks fine, don't care
  \WarningFilter[relsizewarnings]{relsize}{Font size 4.34029pt is too small}        % -
  \WarningFilter[relsizewarnings]{relsize}{Font size 3.85802pt is too small}        % -
  \WarningFilter[scrextendwarnings]{scrextend}{odd/even page label number}          %a \firstcite command inside of a caption will make this warning, but work correct anyway


% ======================================================================================================================================================
% Defining \ifthenelse{expression}{TRUE}{FALSE} used for working with boolean variables and expressions/tests

\RequirePackage{xifthen} 
  
  \newboolean{@draft}                   %will be set to true if in draft mode
  \newboolean{@papersave}               %will be set to true if in papersave mode
  \newboolean{@preprint}                %will be set to true if in preprint mode
  \newboolean{@final}                   %will be set to true if in final mode
  
  \newboolean{@useFinalLayout}          %will be set to true if using final layout (preprint and final modes)
  \newboolean{@useDraftLayout}          %will be set to true if using draft layout (draft mode)
  \newboolean{@usePapersaveLayout}      %will be set to true if using papersave layout (papersave mode)
  
  \newboolean{@english}                 %will be set to true if thesis is in English
  \newboolean{@danish}                  %will be set to true if thesis is in Danish
  
  \newboolean{@showlayout}              %will be set to true if showing layout lines in output document
  
  \newboolean{@highlightrefs}           %will be set to true if highlighting references in output document
  
  \newboolean{@showfxnotes}             %will be set to true if the showfxnotes flag is set (and fxnotes should be shown even in final mode)
  
  \newboolean{@draftfigures}            %will be set to true if graphicx should use the draft option no matter what
  
  \newboolean{@usecolorUCPH}            %will be set to true if using UCPH color option
  \newboolean{@usecolorBrightUCPH}      %will be set to true if using BrightUCPH color option
  \newboolean{@usecolorOldScience}      %will be set to true if using OldScience color option
  \newboolean{@usecolorBrightOldScience}%will be set to true if using BrightOldScience color option
  \newboolean{@usecolorScience}         %will be set to true if using Science color option
  
  \newboolean{@useKUwomenLogo}          %will be set to true if placing the UCPH 150 years women logo
  
  \newboolean{@encoding}                %will be set to true if the input encoding has been set
  
  \newboolean{@shortxrefs}              %will be set to true if using short cross-reference names
  \newboolean{@longxrefs}               %will be set to true if using long cross-reference names
  \newboolean{@lowerxrefs}              %will be set to true if using lower-case cross-reference names
  \newboolean{@upperxrefs}              %will be set to true if using upper-case cross-reference names
  
  \newboolean{@frontmatterintoc}        %will be set to true if showing the front matter sections in the table of contents
  
  \newboolean{@smallbib}                %will be set to true if printing bibliography with smaller font in final layout
  
  \newboolean{@natbib}                  %will be set to true using natbib for the bibliography handling
  \newboolean{@biblatex}                %will be set to true using biblatex for the bibliography handling
  
  \newboolean{@alwayscoloredlinks}      %will be set to true if always printing links in colors (not just in draft/preprint/papersave)
  
  \newboolean{@showsubsubsectionsintoc} %will be set to true if subsubsections should also be shown in the ToC (not just up to subsections)
  
  \newboolean{@showsubbibsintoc}        %will be set to true if wanting to show bibliography sections in the ToC
  
  \newboolean{@usethumbindexes}         %will be set to true if wanting to use thumb indexes in the manuscript
  \newboolean{@showthumbstuff}          %will be used if thumbindexes are used and we are in any kind of preprint mode, to show more info on the thumbindex pages
  \newboolean{@usemovemarginsin}        %will be set to true if wanting to move margins inward for printers that can't print to the edge


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Main class options for draft / preprint / final mode
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% ======================================================================================================================================================
% Set if fxnotes should show even in final mode

\DeclareOption{showfxnotes}{ \setboolean{@showfxnotes}{true} }

% ======================================================================================================================================================
% For a draft of the document, make sure that the class draft/final option is set to draft, and that the draft layout is used

\DeclareOption{draft}{%

  \setboolean{@draft}{true}%
  %\setboolean{@papersave}{false}%
  %\setboolean{@preprint}{false}%
  %\setboolean{@final}{false}%
  
  \setboolean{@useDraftLayout}{true}%
  %\setboolean{@usePapersaveLayout}{false}%
  %\setboolean{@useFinalLayout}{false}%
  
  \PassOptionsToClass{draft}{extbook}      %make sure that the underlying class knows we are in draft mode
 %\PassOptionsToClass{openany}{extbook}    %tell the underlying class that all pages should be used, not starting things forcefully on the right side
  \PassOptionsToPackage{draft}{showkeys}   %make sure that reference keys are shown in the margin
  \PassOptionsToPackage{draft}{fixme}      %make sure that fixme notes are written in the margin
  \PassOptionsToPackage{final}{hyperref}   %make sure that links are on
  \PassOptionsToPackage{final}{microtype}  %make sure that any typographical things are always done
}


% ======================================================================================================================================================
% For a papersave draft of the document, make sure that the class draft/final option is set to draft, and that the papersave layout is used on top of
% the draft layout

\DeclareOption{papersave}{%

  \setboolean{@draft}{true}%
  \setboolean{@papersave}{true}%
  %\setboolean{@preprint}{false}%
  %\setboolean{@final}{false}%
  
  \setboolean{@useDraftLayout}{true}%
  \setboolean{@usePapersaveLayout}{true}%
  %\setboolean{@useFinalLayout}{false}%
  
  \PassOptionsToClass{draft}{extbook}      %make sure that the underlying class knows we are in draft mode
 %\PassOptionsToClass{openany}{extbook}    %tell the underlying class that all pages should be used, not starting things forcefully on the right side
  \PassOptionsToPackage{draft}{showkeys}   %make sure that reference keys are shown in the margin
  \PassOptionsToPackage{draft}{fixme}      %make sure that fixme notes are written in the margin
  \PassOptionsToPackage{final}{hyperref}   %make sure that links are on
  \PassOptionsToPackage{final}{microtype}  %make sure that any typographical things are always done
}


% ======================================================================================================================================================
% For a preprint of the document, make sure that the class draft/final option is set to draft, and that the final layout is used

\DeclareOption{preprint}{%

  %\setboolean{@draft}{false}%
  %\setboolean{@papersave}{false}%
  \setboolean{@preprint}{true}%
  %\setboolean{@final}{false}%
  
  %\setboolean{@useDraftLayout}{false}%
  %\setboolean{@usePapersaveLayout}{false}%
  \setboolean{@useFinalLayout}{true}%
  
  \PassOptionsToClass{draft}{extbook}      %make sure that the underlying class knows we are in draft mode
  \PassOptionsToPackage{draft}{showkeys}   %make sure that reference keys are shown in the margin
  \PassOptionsToPackage{draft}{fixme}      %make sure that fixme notes are written in the margin
  \PassOptionsToPackage{final}{hyperref}   %make sure that links are on
  \PassOptionsToPackage{final}{microtype}  %make sure that any typographical things are always done
}


% ======================================================================================================================================================
% For a final version of the document, make sure that the class draft/final option is set to final, and that the final layout is used

\DeclareOption{final}{%

  %\setboolean{@draft}{false}%
  %\setboolean{@papersave}{false}%
  %\setboolean{@preprint}{false}%
  \setboolean{@final}{true}%
  
  %\setboolean{@useDraftLayout}{false}%
  %\setboolean{@usePapersaveLayout}{false}%
  \setboolean{@useFinalLayout}{true}%
  
  \PassOptionsToClass{final}{extbook}      %make sure that the underlying class knows we are in final mode
  \PassOptionsToPackage{final}{showkeys}   %make sure that reference keys are hidden
  \PassOptionsToPackage{final}{hyperref}   %make sure that links are on
  \PassOptionsToPackage{final}{microtype}  %make sure that any typographical things are always done
  
  \ifthenelse{\boolean{@showfxnotes}}{%
    \PassOptionsToPackage{draft}{fixme}    %show fixme notes if showfxnotes is set
  }{%
    \PassOptionsToPackage{final}{fixme}    %hide fixme notes otherwise
  }%
}



%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Other class options
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% ======================================================================================================================================================
% Get the color choice for the main colors and UCPH logo (Science is set as the default later in the code)

\DeclareOption{UCPH}{             \def\colorchoice{red}        \setboolean{@usecolorUCPH}{true}             }
\DeclareOption{BrightUCPH}{       \def\colorchoice{superred}   \setboolean{@usecolorBrightUCPH}{true}       }
\DeclareOption{OldScience}{       \def\colorchoice{green}      \setboolean{@usecolorOldScience}{true}       }
\DeclareOption{BrightOldScience}{ \def\colorchoice{supergreen} \setboolean{@usecolorBrightOldScience}{true} }
\DeclareOption{Science}{          \def\colorchoice{newgreen}   \setboolean{@usecolorScience}{true}          }

% ======================================================================================================================================================
% Get the language choice (english is set as the default later in the code)

\DeclareOption{english}{%
  \PassOptionsToPackage{danish,\CurrentOption}{babel}%
  \setboolean{@english}{true}%
  %\setboolean{@danish}{false}%
}

\DeclareOption{danish}{%
  \PassOptionsToPackage{english,\CurrentOption}{babel}%
  %\setboolean{@english}{false}%
  \setboolean{@danish}{true}%
}


% ======================================================================================================================================================
% Set the input encoding (utf8 is set as the default later in the code)

\DeclareOption{ascii}{    \setboolean{@encoding}{true}  \PassOptionsToPackage{\CurrentOption}{inputenc} }
\DeclareOption{latin1}{   \setboolean{@encoding}{true}  \PassOptionsToPackage{\CurrentOption}{inputenc} }
\DeclareOption{latin2}{   \setboolean{@encoding}{true}  \PassOptionsToPackage{\CurrentOption}{inputenc} }
\DeclareOption{latin3}{   \setboolean{@encoding}{true}  \PassOptionsToPackage{\CurrentOption}{inputenc} }
\DeclareOption{latin4}{   \setboolean{@encoding}{true}  \PassOptionsToPackage{\CurrentOption}{inputenc} }
\DeclareOption{latin5}{   \setboolean{@encoding}{true}  \PassOptionsToPackage{\CurrentOption}{inputenc} }
\DeclareOption{latin9}{   \setboolean{@encoding}{true}  \PassOptionsToPackage{\CurrentOption}{inputenc} }
\DeclareOption{latin10}{  \setboolean{@encoding}{true}  \PassOptionsToPackage{\CurrentOption}{inputenc} }
\DeclareOption{decmult}{  \setboolean{@encoding}{true}  \PassOptionsToPackage{\CurrentOption}{inputenc} }
\DeclareOption{cp850}{    \setboolean{@encoding}{true}  \PassOptionsToPackage{\CurrentOption}{inputenc} }
\DeclareOption{cp852}{    \setboolean{@encoding}{true}  \PassOptionsToPackage{\CurrentOption}{inputenc} }
\DeclareOption{cp858}{    \setboolean{@encoding}{true}  \PassOptionsToPackage{\CurrentOption}{inputenc} }
\DeclareOption{cp437}{    \setboolean{@encoding}{true}  \PassOptionsToPackage{\CurrentOption}{inputenc} }
\DeclareOption{cp437de}{  \setboolean{@encoding}{true}  \PassOptionsToPackage{\CurrentOption}{inputenc} }
\DeclareOption{cp865}{    \setboolean{@encoding}{true}  \PassOptionsToPackage{\CurrentOption}{inputenc} }
\DeclareOption{applemac}{ \setboolean{@encoding}{true}  \PassOptionsToPackage{\CurrentOption}{inputenc} }
\DeclareOption{macce}{    \setboolean{@encoding}{true}  \PassOptionsToPackage{\CurrentOption}{inputenc} }
\DeclareOption{next}{     \setboolean{@encoding}{true}  \PassOptionsToPackage{\CurrentOption}{inputenc} }
\DeclareOption{cp1250}{   \setboolean{@encoding}{true}  \PassOptionsToPackage{\CurrentOption}{inputenc} }
\DeclareOption{cp1252}{   \setboolean{@encoding}{true}  \PassOptionsToPackage{\CurrentOption}{inputenc} }
\DeclareOption{cp1257}{   \setboolean{@encoding}{true}  \PassOptionsToPackage{\CurrentOption}{inputenc} }
\DeclareOption{ansinew}{  \setboolean{@encoding}{true}  \PassOptionsToPackage{\CurrentOption}{inputenc} }
\DeclareOption{utf8}{     \setboolean{@encoding}{true}  \PassOptionsToPackage{\CurrentOption}{inputenc} }


% ======================================================================================================================================================
% Set if the layout lines should be shown 

\DeclareOption{showlayout}{ \setboolean{@showlayout}{true} }


% ======================================================================================================================================================
% Set if references should be highlighted

\DeclareOption{highlightrefs}{ \setboolean{@highlightrefs}{true} }


% ======================================================================================================================================================
% Set if graphicx should consider figures in draft mode at all times

\DeclareOption{draftfigures}{ \setboolean{@draftfigures}{true} }


% ======================================================================================================================================================
% Set the options for naming of cross references

\DeclareOption{shortrefs}{ \setboolean{@shortxrefs}{true}                                              }
\DeclareOption{longrefs}{  \setboolean{@longxrefs}{true}   \PassOptionsToPackage{noabbrev}{cleveref}   }

\DeclareOption{lowerrefs}{ \setboolean{@lowerxrefs}{true}                                              }
\DeclareOption{upperrefs}{ \setboolean{@upperxrefs}{true}  \PassOptionsToPackage{capitalise}{cleveref} }


% ======================================================================================================================================================
% Set if the layout lines should be shown 

\DeclareOption{frontmatterintoc}{   \setboolean{@frontmatterintoc}{true}  }
\DeclareOption{nofrontmatterintoc}{ \setboolean{@frontmatterintoc}{false} }


% ======================================================================================================================================================
% Set if the layout lines should be shown 

\DeclareOption{smallbib}{ \setboolean{@smallbib}{true} }


% ======================================================================================================================================================
% Set which bibliography type to use

\DeclareOption{natbib}{   \setboolean{@natbib}{true}   }
\DeclareOption{biblatex}{ \setboolean{@biblatex}{true} }


% ======================================================================================================================================================
% Set if links should always be printed in color (not just in draft/preprint/papersave)

\DeclareOption{colorlinks}{ \setboolean{@alwayscoloredlinks}{true} }


% ======================================================================================================================================================
% Set if showing subsubsections in ToC

\DeclareOption{showsubsubsectionsintoc}{ \setboolean{@showsubsubsectionsintoc}{true} }


% ======================================================================================================================================================
% Set if showing bibliography sections in ToC

\DeclareOption{showsubbibsintoc}{ \setboolean{@showsubbibsintoc}{true} }


% ======================================================================================================================================================
% Set if the thumb indexes are to be used

\DeclareOption{thumbindexes}{ \setboolean{@usethumbindexes}{true} }


% ======================================================================================================================================================
% Set if the margins are to be moved in, for printing problems

\DeclareOption{movemarginsin}{ \setboolean{@usemovemarginsin}{true} }


% ======================================================================================================================================================
% And should the UCPH women logo be placed?
\DeclareOption{KUwomen}{\setboolean{@useKUwomenLogo}{true}}



%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Final class option settings
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% ======================================================================================================================================================
% Custom class options

%\DeclareOption{9pt}{
  %\PassOptionsToClass{\CurrentOption}{extbook}
%}


% ======================================================================================================================================================
% Custom package options

%\DeclareOption{english}{
  %\PassOptionsToPackage{\CurrentOption}{babel}
%}


% ======================================================================================================================================================
% Fallback to complain about class options that are not defined

\DeclareOption*{
  \ClassError{PJRthesis}{Unknown option '\CurrentOption'}
}



%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Run defaults and go through all the set options before moving on to making the document
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% ======================================================================================================================================================
% Execute default options (has to be run BEFORE \ProcessOptions, assuming that any really set options will overwrite these options if they are run instead)

%\ExecuteOptions{final,english,newgreen}
\ExecuteOptions{frontmatterintoc}


% ======================================================================================================================================================
% Process given options

\ProcessOptions\relax



%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Set defaults manually (alternative to \ExecuteOptions{})
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% ======================================================================================================================================================
% The default is to act like the final setting if none of the draft / preprint / final options are given

\ifthenelse{\NOT\boolean{@draft} \AND \NOT\boolean{@preprint} \AND \NOT\boolean{@final}}{%
  \setboolean{@final}{true}%
  \setboolean{@useFinalLayout}{true}%
  
  \PassOptionsToClass{final}{extbook}      %make sure that the underlying class knows we are in final mode
  \PassOptionsToPackage{final}{showkeys}   %make sure that reference keys are hidden
  \PassOptionsToPackage{final}{fixme}      %make sure that fixme notes are hidden
  \PassOptionsToPackage{final}{hyperref}   %make sure that links are on
  \PassOptionsToPackage{final}{microtype}  %make sure that any typographical things are always done
}{}


% ======================================================================================================================================================
% The default is to use the newgreen setting if none of the color options are given

\ifdef{\colorchoice}{\relax}{%
  \def\colorchoice{newgreen}%
}


% ======================================================================================================================================================
% The default is to use the english language if no language has been set

\ifthenelse{\NOT\boolean{@english} \AND \NOT\boolean{@danish}}{%
  \PassOptionsToPackage{danish,english}{babel}%
  \setboolean{@english}{true}%
}{}


% ======================================================================================================================================================
% The default is to use utf8 input encoding if no manual encoding has been set

\ifthenelse{\NOT\boolean{@encoding}}{%
  \PassOptionsToPackage{utf8}{inputenc}%
  \setboolean{@encoding}{true}%
}{}


% ======================================================================================================================================================
% The default is to use short and upper-case cross reference names if no option has been set

\ifthenelse{\NOT\boolean{@shortxrefs} \AND \NOT\boolean{@longxrefs}}{%
  \setboolean{@shortxrefs}{true}%
}{}

\ifthenelse{\NOT\boolean{@lowerxrefs} \AND \NOT\boolean{@upperxrefs}}{%
  \setboolean{@upperxrefs}{true}%
  \PassOptionsToPackage{capitalise}{cleveref}%
}{}


% ======================================================================================================================================================
% The default is to use natbib for reference handling

\ifthenelse{\NOT\boolean{@natbib} \AND \NOT\boolean{@biblatex}}{%
  \setboolean{@natbib}{true}%
}{}


% ======================================================================================================================================================
% The default is to only show part, chapters, sections, and subsections in the table of contents (tocdepth=2)

\ifthenelse{\boolean{@showsubsubsectionsintoc}}{%
  \def\tocdepthSETTING{3}%
  \def\secdepthSETTING{3}%  set one higher to still have the subsubsections be numbered, but not appear in ToC
}{
  \def\tocdepthSETTING{2}%
  \def\secdepthSETTING{2}%  set one higher to still have the subsections be numbered, but not appear in ToC
}


% ======================================================================================================================================================
% The default is to not use thumb indexes

\ifthenelse{\NOT\boolean{@usethumbindexes}}{%
  \setboolean{@usethumbindexes}{false}%
}{}

% and the default is to not show any info in tables on the thumbindex pages - will be set to true later, if needed
\setboolean{@showthumbstuff}{false} 



%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Define the layout for the draft and final layouts
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% ======================================================================================================================================================
% Layout options for draft look, except when using the papersave mode

\ifthenelse{\boolean{@useDraftLayout} \AND\NOT \boolean{@usePapersaveLayout}}{%
  \def\fontfamilyoption{normal}%
  \PassOptionsToClass{10pt}{extbook}%
}{\relax}


% ======================================================================================================================================================
% Layout options for papersave look

\ifthenelse{\boolean{@usePapersaveLayout}}{%
  \def\fontfamilyoption{normal}%
  \PassOptionsToClass{9pt}{extbook}%
}{\relax}


% ======================================================================================================================================================
% Layout options for final look

\ifthenelse{\boolean{@useFinalLayout}}{%
  \def\fontfamilyoption{lucida}%             %Lucida family for everything
  %\def\fontfamilyoption{lucidahelvetica}%    %Lucida for serif fonts, Helvetica for sans-serif fonts
  %\def\fontfamilyoption{palatinohelvetica}%  %Palatino for serif fonts, Helvetica for sans-serif fonts
  \PassOptionsToClass{9pt}{extbook}%
  %\PassOptionsToClass{10pt}{extbook}%
}{\relax}


% ======================================================================================================================================================
% The default is to not move margins around, but if wanted (for example because the thumb indexes are not printed fully), this will do it

\ifthenelse{\NOT\boolean{@usemovemarginsin}}{%
  \setboolean{@usemovemarginsin}{false}%
}{}



%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Load base class
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% ======================================================================================================================================================
% Settings for the class load (that haven't already been decided in the DeclareOptions above)

%\PassOptionsToClass{10pt}{extbook}       %different for draft/preprint/final because of different font choice
%\PassOptionsToClass{onecolumn}{extbook}  %default for class anyway
%\PassOptionsToClass{twoside}{extbook}    %default for class anyway
%\PassOptionsToClass{openright}{extbook}  %default for class anyway
%\PassOptionsToClass{a4paper}{extbook}    %controlled by geometry package instead


% ======================================================================================================================================================
% Load the base class

\LoadClass{extbook}



%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Set up the reference/bibliography handling
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% ======================================================================================================================================================
% If using natbib

\ifthenelse{\boolean{@natbib}}{%

  % Load the package and the wanted settings
  \RequirePackage[square,comma,numbers,sort&compress]{natbib} %natbib pakken
    \bibliographystyle{PJRbst} %style-fil, kan være plainnat, abbrvnat (shorten author names) eller unsrtnat (sort with appearance), PJRbst
  
}{\relax}


% ======================================================================================================================================================
% If using biblatex

\ifthenelse{\boolean{@biblatex}}{%

  % Load the package and the wanted settings
  %\RequirePackage[backend=bibtex,natbib=true,defernumbers=true,doi=false,urldate=long,firstinits=true,sorting=none,style=numeric-comp,maxbibnames=3,maxcitenames=1]{biblatex}  %PJR CHANGED defernumbers BECAUSE OF ODD ERROR! THIS SHOULD BE THE FINAL SETTING THOUGH, LOOK AT THE MESS IN THE BIB PAGES!!!!!
  %\RequirePackage[backend=bibtex,natbib=true,defernumbers=true,doi=false,urldate=long,firstinits=true,sorting=none,style=numeric-comp,maxbibnames=3,maxcitenames=1]{biblatex}  
  %\RequirePackage[backend=bibtex,natbib=true,defernumbers=true,doi=false,urldate=long,giveninits=true,sorting=none,style=numeric-comp,maxbibnames=3,maxcitenames=1]{biblatex}    %firstinits is deprecated, was told to use giveninits instead
  \RequirePackage[backend=bibtex,natbib=true,defernumbers=true,doi=false,urldate=long,giveninits=true,sorting=none,style=numeric-comp,maxbibnames=3,maxcitenames=1,block=ragged]{biblatex}    %making the bibliography ragged right, with a small negative penalty for linebreaking between blocks
    % setting the spacing between blocks manually, to not have linebreaks TOO often... also, I have no clue why I need to encase this in {}, but if I don't, I get major errors
    %{\makeatletter \def\newblockpunct{\unspace\space\hskip 2em\@plus 1em\@minus 1em}  \makeatother}
    %{\makeatletter
      \def\newblockpunct{%
        \unspace\space
        %\hskip  0.11em
        %\@plus  0.33em
        %\@minus 0.07em}
        \hskip  0.2em
        \@plus  0.1em
        \@minus 0.05em}
        %\hskip  0.25em}
    %\makeatother}
  %\RequirePackage[backend=biber,natbib=true,defernumbers=true,doi=false,urldate=long,giveninits=true,sorting=none,style=numeric-comp,maxbibnames=3,maxcitenames=1]{biblatex}    %removing the "package biblatex warning: using fall-back bibtex" backend error, but giving other errors when using biber, so skip this
  
  % Fixing problems with URL hyphenation, following http://tex.stackexchange.com/questions/117179/another-problem-with-url-hyphenation-in-bibliography
  \def\UrlBreaks{\do\/\do\a\do\b\do\c\do\d\do\e\do\f\do\g\do\h\do\i\do\j\do\k\do\l\do\m\do\n\do\o\do\p\do\q\do\r\do\s\do\t\do\u\do\v\do\w\do\x\do\y\do\z\do\A\do\B\do\C\do\D\do\E\do\F\do\G\do\H\do\I\do\J\do\K\do\L\do\M\do\N\do\O\do\P\do\Q\do\R\do\S\do\T\do\U\do\V\do\W\do\X\do\Y\do\Z\do0\do1\do2\do3\do4\do5\do6\do7\do8\do9\do=\do/\do.\do:}
  \setcounter{biburlnumpenalty}{9000}  %allow breaking URL at numbers
  \setcounter{biburllcpenalty}{9000}   %allow breaking URL at lower case letters
  \setcounter{biburlucpenalty}{9000}   %allow breaking URL at UPPER CASE letters
  
  % Show URLs with "Available at [], visited on []." instead of "URL: []. (Visited on [])", following http://tex.stackexchange.com/questions/51194/two-questions-on-biblatex-remove-parentheses-on-urldate-and-change-url-label
  \NewBibliographyString{available}
  \DefineBibliographyStrings{english}{available = {available at},}
  \DefineBibliographyStrings{danish}{available = {findes p\aa{}},}
  \DeclareFieldFormat{url}{\bibstring{available}\addcolon\space\url{#1}}
  \DeclareFieldFormat{urldate}{\addcomma\space\bibstring{urlseen}\space#1}
  
  % Remove the "In: " before journal names
  \renewbibmacro{in:}{\ifentrytype{article}{}{\printtext{\bibstring{in}\intitlepunct}}}
  
  % Remove ISSN numbers 
  \DeclareFieldFormat{issn}{}
  
  % Remove some unwanted entries from the bibliography (code grabbed from the KAObook style)
  \AtEveryBibitem{%
    \clearfield{issn}%
    %\clearfield{isbn}%
    \clearfield{archivePrefix}%
    %\clearfield{arxivId}%
    \clearfield{pmid}%
    \clearfield{eprint}%
    \ifentrytype{book}{\clearfield{doi}}{}%
  }
  
  % Format thesis and report/techreport titles in italics (\mkbibemph) or in quotation marks (\mkbibquote)        ARE THESE SETTINGS BEING IGNORED?????????????
  % Also if a book entry is really a report (marked as such with the master_report keyword), format it like a report (using quotation marks), otherwise do the standard book thing of using italics
  \DeclareFieldFormat[phdthesis]{title}{\mkbibquote{#1}}
  \DeclareFieldFormat[report]{title}{\mkbibquote{#1}}
  \DeclareFieldFormat[techreport]{title}{\mkbibquote{#1}}
  \DeclareFieldFormat[book]{title}{%
    \iffieldequalstr{keywords}{master_report}%
    {\mkbibquote{#1}}%
    {\mkbibemph{#1}}%
  }
  
  % actually, let's just keep the titles of theses and reports in italics...
  %\DeclareFieldFormat[phdthesis]{title}{\mkbibemph{#1}}
  %\DeclareFieldFormat[report]{title}{\mkbibemph{#1}}
  %\DeclareFieldFormat[techreport]{title}{\mkbibemph{#1}}
  %\DeclareFieldFormat{title}{%
  %  \iffieldequalstr{keywords}{master_thesis}%
  %  {\mkbibemph{#1}}%
  %  {\mkbibquote{#1}}%
  %}
  
  % Also change the "Tech. rep." text into "Report." instead
  \DefineBibliographyStrings{english}{techreport = {Experimental report}}
  \DefineBibliographyStrings{danish}{techreport = {Eksperimentel rapport}}
  
  % Make it so personal communication entries (those are misc with keyword master_personalcomm) 
  % or websites (those are misc with keyword master_website)
  % or manuals (those are misc with keyword master_manual, when they are not instead added as a book)
  % use italics for titles instead of the quotation marks that are otherwise used for that entry type 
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
  
  % Rename the "et al" to the document standard
  \DefineBibliographyStrings{english}{andothers={\etal}}
  \DefineBibliographyStrings{danish}{andothers={\etal}}
  
  % Make the volume.number written as volume(number) for articles, following http://tex.stackexchange.com/questions/81569/biblatex-parentheses-around-the-volume-number-of-an-article
  \renewbibmacro*{volume+number+eid}{%
    {\bfseries\printfield{volume}}%
    %\setunit*{\adddot}% DELETED
    \setunit*{\addcolon}
    %\setunit*{\addnbspace}% NEW (optional); there's also \addnbthinspace
    \printfield{number}%
    \setunit{\addcomma\space}%
    \printfield{eid}}
  %\DeclareFieldFormat[article]{number}{\mkbibparens{#1}}
  
  % Make the pages only show as the first page always, following http://tex.stackexchange.com/questions/33565/displaying-only-the-starting-page-of-a-page-range-in-bibliographies
  \DeclareFieldFormat{pages}{\mkfirstpage[{\mkpageprefix[bookpagination]}]{#1}}
  
}{\relax}



%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Load normal packages including simple options for these
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\RequirePackage{babel} %chapters etc. get the correct names for the given language
\RequirePackage{inputenc} %danske bogstaver kan bruges, ansinew for windows - latin1 for linux
\RequirePackage{csquotes} %recommended by biblatex
\RequirePackage{ifdraft} %defines \ifdraft{Do in draft}{Do in final}, used for figure frames
\RequirePackage{geometry} %to set the page layout
\RequirePackage{longtable} %til at kunne lave tabeller der strækker sig over flere sider
\RequirePackage{multirow} %til at lade celler spænde sig over flere rækker
\RequirePackage{booktabs} %til at kunne lave bedre spacing i tabeller med brøker
\RequirePackage{tabularx} %provides the tabularx environment, where the X column type fills in to a width (http://tex.stackexchange.com/questions/10535/how-to-force-a-table-into-page-width)
  \newcolumntype{Y}{>{\centering\arraybackslash}X}  %new columntype Y to center the cells in a tabularxenvironment (https://tex.stackexchange.com/questions/89166/centering-in-tabularx-and-x-columns)
\RequirePackage{colortbl} %provides \rowcolor to color tables
  \setlength{\aboverulesep}{0pt} %for colored cells to work with booktabs lines, 
  \setlength{\belowrulesep}{0pt} %following the stackexchange question on
  \renewcommand{\arraystretch}{1.0}   %set line spacing in tables: \arraystretch multiplies the height and depth of the "strut" used to space out table rows
  \setlength\extrarowheight{4.7pt}    % - : parameter added by the array package which adds a specified length to the height of the strut used for padding table rows
  %\setlength{\extrarowheight}{.75ex} %http://tex.stackexchange.com/questions/11198/coloring-columns-in-a-table-with-colortbl-and-booktabs
  \let\oldbottomrule\bottomrule
  \renewcommand{\bottomrule}{\addlinespace[.3em]\oldbottomrule}
\RequirePackage[math]{cellspace} %til at fikse spacing af farver i tabeller (og med math option, også automatisk spacing i matricer fra AMSmath), følgende https://tex.stackexchange.com/questions/365685/row-colour-gaps-in-tabularx-with-aboverulesep-and
  \setlength\cellspacetoplimit{5pt}
  \setlength\cellspacebottomlimit{5pt}
\RequirePackage[usestackEOL]{stackengine}
  %macro to insert more than one line of text in a header line in a table, having a nice line spacing
  \newcommand{\tableheadertwoline}[1]{\addstackgap{\shortstack[l]{\strut#1\strut}}}  %\addstackgap adds some spacing above, so this is good to use in table headers! multicolumn saves this from siunitx S columns
  \newcommand{\tableheadertwolineprotected}[1]{\multicolumn{1}{l}{\tableheadertwoline{#1}}}
  \newcommand{\tableheadertwolineprotectedTWO}[1]{\multicolumn{2}{l}{\tableheadertwoline{#1}}}
  \newcommand{\tableheadertwolinecentered}[1]{\addstackgap{\shortstack[c]{\strut#1\strut}}}
  \newcommand{\tableheaderoneline}[1]{\tableheadertwoline{#1}}  %for now, used for single-line header lines, which adds a little spacing after them, but it's just the same 
\RequirePackage{siunitx} %til at kunne skrive enheder og tal pænt
  \DeclareSIUnit\rlu{r.l.u.} %"reciprocal lattice units" unit
  \DeclareSIUnit\au{a.u.}    %"arbitrary unit" unit
  \newcommand{\Angstrom}{\textup{\AA}}  %Å unit that doesn't result in "command \r invalid in math mode" (https://tex.stackexchange.com/questions/24255/angstrom-not-working)
  \DeclareSIUnit\angstrom{\text{\AA}}  %removes the one-time warning about this unit being depreceated
  %\sisetup{valuesep={\text{~}}}  %should be \sisetup{units/output/number-unit separator={\text{~}}} for never versions of siunitx...?
  \sisetup{per-mode=fraction, fraction-function=\nicefrac}   %after 2023 new laptop, getting errors with the setup above, using hints from https://tex.stackexchange.com/questions/672946/latex3-error-the-key-siunitx-per-is-unknown-and-is-being-ignored
\RequirePackage[titles]{tocloft} %til at kunne ændre i layout for toc/tof/tot
\RequirePackage[dvipsnames]{xcolor} %til at kunne bruge farver
\RequirePackage{calc} %for calculating things
\RequirePackage{fp} %for calculating more things
\RequirePackage{enumerate} %mere avancerede lister
\RequirePackage[version=3]{mhchem} %til at kunne skrive kemiske formler med \ce{}
\RequirePackage{microtype} %to make things look better (read more at http://www.khirevich.com/latex/microtype/)
\RequirePackage{soul} %to make text pieces with a different letter spacing (tracking) on the front page (http://tex.stackexchange.com/questions/62346/enlarging-tracking-letter-spacing)
\RequirePackage{keyval}
\RequirePackage{graphicx} %til at kunne indsætte figurer
  \ifthenelse{\boolean{@draftfigures}}{%
    \setkeys{Gin}{draft}%  set graphicx to draft no matter what, if draftfigures is an option in the class call
    \AtBeginDocument{\figuremode{draft}}%  also tell any \VectorGraphicsOrRasterized[]{}{} uses to simply use the draft version, no need to read in huge files for this mode
    }{}  
\RequirePackage{subfig} %til at kunne lave flere figurer ved siden af hinanden
\RequirePackage{setspaceenhanced}% to control line spacing accurately with \setstretch
  %\setstretch{1.1} %main document line spacing  (done later with \linespread instead)
  % the following fixes the problem of setspace breaking stretch and shrink spaces before/after equations (https://tex.stackexchange.com/questions/523439/setspace-package-changes-behavior-of-abovedisplayskip)
  \newcommand{\addstretchshrink}[1]{%
    \if\relax\displayskipstretch\relax
      % there is no factor, don't add plus and minus
    \else
      plus \displayskipstretch\gluestretch#1
      minus \displayskipstretch\glueshrink#1
    \fi
  }
  \def\fix#1\abovedisplayskip#2\displayskipstretch\belowdisplayshortskip#3\fix{%
    \everydisplay{#1#3
      \abovedisplayskip = \displayskipstretch\abovedisplayskip \addstretchshrink\abovedisplayskip
      \belowdisplayskip = \displayskipstretch\belowdisplayskip \addstretchshrink\belowdisplayskip
      \abovedisplayshortskip = \displayskipstretch\abovedisplayshortskip \addstretchshrink\abovedisplayshortskip
      \belowdisplayshortskip = \displayskipstretch\belowdisplayshortskip \addstretchshrink\belowdisplayshortskip
    }%
  }
  \expandafter\fix\the\everydisplay\fix
\RequirePackage{caption} %formatting captions, and also providing the \captionof command, that I use sometimes to combine several floats together into one
\RequirePackage{sectsty} %pakke til at formatere sektionsoverskrifter mm. 
\RequirePackage[bottom,symbol,perpage]{footmisc} %control footnotes better: bottom makes sure that no floats end up underneath the footnotes, and when \raggedbottom is used, the excess space (if any) goes above the footnotes. perpage resets counter for each page
  \renewcommand{\footnotelayout}{\setstretch{1.1}} %setting the linespacing in footnotes, using a command from the setspace/setspaceenhanced package
  %\addtolength{\skip\footins}{2pt} %vertical space between rule and main text
  %\setlength{\footnotesep}{12pt} %vertical space between footnotes
%\RequirePackage{perpage}  %I had some problems with footnote numbers resetting on the same page, having the first symbol used twice on one page - this package replaces the perpage option for footmisc, as an alternative (but this also causes other problems)
  %\MakePerPage{footnote}
\RequirePackage{fancyhdr} %sidehoved og sidefod
\RequirePackage{mathtools} %pakke til ændring af equation-numre med mindre
\RequirePackage{subdepth} %til at lave højden af subscripts pæn (http://tex.stackexchange.com/questions/51678/subscript-vertical-position-dependent-on-presence-of-superscript-how-to-change)
\RequirePackage[normalem]{ulem} %to be able to do strikethrough text with \sout{}
\RequirePackage{amsfonts} %ams-pakker til matematik
\RequirePackage{amsmath} 
\RequirePackage{amssymb} 
\RequirePackage{amsfonts} 
\RequirePackage{pstricks} %PSTricks pakker til grafik
%\RequirePackage{auto-pst-pdf} %TUGBOAT 38:3 p. 43, to automatically compile things from PSTricks so they still work with pdflatex!
\RequirePackage{pst-grad} 
\RequirePackage{pst-coil} 
\RequirePackage{pst-node} 
\RequirePackage{pst-circ} 
\RequirePackage{pst-plot} 
\RequirePackage{pst-poly} 
\RequirePackage{pst-text}
\RequirePackage{pst-3dplot} 
%\RequirePackage{pst-infixplot} 
\RequirePackage{pstricks-add} 
\RequirePackage{pst-math} 
\RequirePackage{pst-slpe} 
\RequirePackage{pst-func} 
\RequirePackage{pst-xkey} 
\RequirePackage[outline]{contour}  %used to create outlines around, e.g. text on top of figures
  \contournumber{27}
  \contourlength{0.1em}
%\RequirePackage{layouts} %used to be able to print layout values in meaningful units
\RequirePackage{moresize} %adds \HUGE and \ssmall (the latter fills the gap between \scriptsize and \tiny)
\RequirePackage{pifont} %for \ding symbols
\RequirePackage{marvosym} %for \Radioactivity etc. symbols
%\RequirePackage[hyphens]{url} %så man kan skrive URL'er uden at skulle skrive specialtegn om
\PassOptionsToPackage{hyphens}{url} %hyperref actually loads url, with a clash, so I do this instead!
\RequirePackage[explicit]{titlesec}                 %part heading formatting (was actually called way later, but needed to be included BEFORE hyperref to avoid some problems)
\RequirePackage{varioref} %for smart references of page numbers after a normal reference with \vref (loading this BEFORE cleveref, so it can overwrite some of the features, and they work in synergy!)
\RequirePackage[breaklinks,pageanchor,pdfpagelayout=TwoPageRight,hypertexnames=false]{hyperref} %to get active links in the final document (good for on-screen reading) - needs to be loaded after a lot of things, so I put it here
\RequirePackage{breakurl} %to hyphenate URLs if they are too long for the lines (they do correct without the hyperref package, but with it, this is needed - especially when compiling via DVI instead of directly to PDF)
\RequirePackage{bookmark}  %replace the standard hyperref PDF bookmarks with a better alternative
    \newif\ifboldPDFchapters
    \bookmarksetup{numbered,
        addtohook={%
            \ifnum\bookmarkget{level}=-1 %-1=part,0=chapter,1=section       color set manually here, for now!
              %\bookmarksetup{open,bold,color=[rgb]{0.271,0.51,0.2}}%          KU green
              %\bookmarksetup{open,bold,color=[rgb]{0.553,0.18,0.165}}%        KU red (might be too dark for dark mode PDF readers...)
              \bookmarksetup{open,bold,color=[rgb]{0.8313,0.686,0.65098}}%     KU red, but lighter like thumb-blobs
            \fi
            \ifnum\bookmarkget{level}=-2 %-2 is the overall frontmatter/mainmatter/backmatter ones!
              %\bookmarksetup{open,italic}
              \bookmarksetup{open,bold,color=[rgb]{0.553,0.18,0.165}}%  %KU red
            \fi
            \ifboldPDFchapters
              \ifnum\bookmarkget{level}=0 %-1=part,0=chapter,1=section
                \bookmarksetup{bold}%
              \fi
            \fi
          }%
        }
\RequirePackage{datetime} %to format dates - used on front page and in frontmatter
\RequirePackage{moredefs} %used for fig2texPS MATLAB export figures
\RequirePackage[hyphenation,lastparline]{impnattypo} %hyphenation: discourages hyphenation at page ends and on two consecutive lines; lastparline: last line of paragraph must have width at least double of the next paragraph indent
\RequirePackage[defaultlines=2,all]{nowidow} %control widows
%\RequirePackage{varioref} %MUST BE LOADED BEFORE hyperref, according to the cleveref manual (must be loaded in the following order: varioref, hyperref, cleveref)! So, moved up a bit
\RequirePackage{cleveref} %for automatic fancy references with \cref and \Cref (last one is for start of sentences)    capitalise
  \newcommand{\refwithsubfig}[2]{\ref{#1}\subcaptioninside{#2}}
  \newcommand{\crefwithsubfig}[2]{\cref{#1}\subcaptioninside{#2}}
  \newcommand{\Crefwithsubfig}[2]{\Cref{#1}\subcaptioninside{#2}}
  \newcommand{\vrefwithsubfig}[2]{\cref{#1}\subcaptioninside{#2}\kern0.3em\vpageref[\kern-0.3em]{#1}}  % the [] to \vpageref makes sure that nothing is said if it's on the same page as the referenced item
  \newcommand{\Vrefwithsubfig}[2]{\Cref{#1}\subcaptioninside{#2}\kern0.3em\vpageref[\kern-0.3em]{#1}}  %  -
\RequirePackage{relsize} %pakke til at ændre fontstørrelser relativt
  \renewcommand\RSlargest{50pt} %to not get a warning about too large font settings
\RequirePackage[color]{showkeys} %hvis aktiv vises labels i margin - bør kun anvendes i draft     options are notref, notcite, color
  \definecolor{refkey}{cmyk}{0,0.66,1,0} %farve for referencer
  \definecolor{labelkey}{cmyk}{0.72,0.39,0,0} %farve for labels
  \renewcommand\showkeyslabelformat[1]{\scalebox{0.7}{{\setlength{\fboxsep}{0.2em}\fbox{\normalfont\tiny\ttfamily#1}}}} %formatering af margin-labels
  \ifthenelse{\boolean{@final}}{}{ %don't do this in final mode, where showkeys isn't used!
    \makeatletter %fix the varioref and cleveref commands to work with showkeys, following http://tex.stackexchange.com/questions/139698/using-showkeys-and-cleveref-together
      %\SK@def\Cref#1{\SK@\SK@@ref{#1}\SK@Cref{#1}}%
      %\SK@def\cref#1{\SK@\SK@@ref{#1}\SK@cref{#1}}%  %below, making the labels slightly smaller, and moved up a bit, plus adding more commands to fix:
      %\SK@def\ref#1{\raisebox{0.45em}{\scalebox{0.65}{\SK@\SK@@ref{#1}}}\SK@ref{#1}}%
      %\SK@def\pageref#1{\raisebox{0.45em}{\scalebox{0.05}{\SK@\SK@@ref{#1}}}\SK@pageref{#1}}%
      \SK@def\Vref#1{\raisebox{0.45em}{\scalebox{0.65}{\SK@\SK@@ref{#1}}}\SK@Vref{#1}}%  
      \SK@def\vref#1{\raisebox{0.45em}{\scalebox{0.65}{\SK@\SK@@ref{#1}}}\SK@vref{#1}}%
      %\SK@def\vpageref#1{\raisebox{0.45em}{\scalebox{0.05}{\SK@\SK@@ref{#1}}}\SK@vpageref{#1}}%
      \SK@def\Cref#1{\raisebox{0.45em}{\scalebox{0.65}{\SK@\SK@@ref{#1}}}\SK@Cref{#1}}%  
      \SK@def\cref#1{\raisebox{0.45em}{\scalebox{0.65}{\SK@\SK@@ref{#1}}}\SK@cref{#1}}%
      %\SK@def\cpageref#1{\raisebox{0.45em}{\scalebox{0.05}{\SK@\SK@@ref{#1}}}\SK@cpageref{#1}}%
      %\SK@def\cite#1{\raisebox{0.45em}{\scalebox{0.65}{\SK@\SK@@cite{#1}}}\SK@cite{#1}}%  doesn't work... breaks things, never mind
    \makeatother
  }
\RequirePackage{marginnote} %pakke til at indsætte noter i margenen med \marginnote - used by the \firstcite command, and also by my own macros to insert footnote symbols in the margin by a line with a footnote
\RequirePackage[layout={margin,noinline},innerlayout={layout={marginnote}}]{fixme} %pakke til at lave kommentarer i dokumentet
  \fxsetface{margin}{\tiny}  %\fxsetface{margin}{\color{NeedFixColor}\tiny}
  \fxsetup{mode=multiuser}  %so you can add authors to comments, like \fxnote[author=Linda]{comment}
  \renewcommand\fixmelogo{PJR}  %change the 'FixMe' text to something else, if you want (when an author is added, this is replaced with the name you set with author=name)
  \makeatletter
    \renewcommand*\@fxtextstd[3]{\ignorespaces\color{NeedFixColor!50!Red}\ding{125}#3 \fxnotename{#1}: #2\ding{126}}  %adding a little icon before the note, and also changing color of the whole thing
    \renewcommand*\FXLayoutMargin[3]{{\reversemarginpar\marginnote{\raggedright\@fxuseface{margin}\@fxtextstd{#1}{#2}{#3}}}}   %fixing the notes into being placed on the inner margin (instead of the standard outer)
  \makeatother
\RequirePackage[refpage]{nomencl} 
  \makenomenclature
  \renewcommand{\nomname}{List of abbreviations}
  \makeatletter  
    % I set the layout of the list of abbreviations to look like the toc/lof/lot: http://tex.stackexchange.com/questions/85335/how-to-change-dot-spacing-in-dotfill
    \newcommand \tocDotfill {\leavevmode \cleaders \hb@xt@ \cftdotsepforLoA{\hss \cftdot\hss }\hfill \kern \z@}
    % Format the page numbers right... man, this is giving me some trouble
    %\def\pagedeclaration#1{\tocDotfill\nobreakspace\makebox[\tocpagenumboxwidth][r]{#1}} %change the way the page numbers are written out
    %\def\pagedeclaration#1{\tocDotfill\nobreakspace\makebox[\tocpagenumboxwidth][r]{\hyperlink{page.#1}{#1}}} %... now as hyperlinks to the page! http://tex.stackexchange.com/questions/197166/how-to-make-page-numbers-in-a-nomenclature-hyperref-links   (but this one links to PDF pages, not actual pages that the page numbers linked are!!!)
    \def\pagedeclaration#1{\tocDotfill\nobreakspace\makebox[\tocpagenumboxwidth][r]{\textcolor{KUcolor}{\hyperref[nompage.#1]{#1}}}}  %<- my definition of \loa{}{} now defines a page label directly, we use that to get the right page linked!
  \makeatother
  \setlength{\nomitemsep}{-.5\parsep} %change linespacing in LoA following http://www.latex-community.org/forum/viewtopic.php?f=47&t=17893
  \renewcommand{\nomgroup}[1]{{\par\vspace{1.5ex}}} %spacing between lists (this is between groups of start-letter, with how I define \loa{}{} further down)
  % adding some more settings, to make long lines line break in a nice looking way
  %\setlength{\nomlabelwidth}{2.5cm}
  %\renewcommand{\nomlabel}[1]{#1\hfil}
  %\setlength{\nomwidth}{0.78\textwidth}
  % ... I don't think any of those helped, never mind
\RequirePackage{framed}
\RequirePackage{mdframed} 
  \newmdenv[linecolor=KUcolor,backgroundcolor=KUcolor!20!White,frametitle=Might be removed later]{might_be_removed_later}
\RequirePackage{xargs} %defining \newcommandx to be used for commands with optional arguments
\RequirePackage{multicol} %defining the multicols environment for multiple column text
\RequirePackage{placeins} %defining the \FloatBarrier command to force floats to get placed
\RequirePackage{lscape}  %defines a landscape environment
\RequirePackage{excludeonly}  %defines an \excludeonly command, which is (in effect) the opposite of \includeonly
\RequirePackage{listofitems}  %defines \readlist macro to get out all arguments of a function into a long string
\RequirePackage{rotating}  %defines sideways, turn, and rotate environments, as well as sidewaysfigure and sidewaystable
\RequirePackage{eso-pic}  %defines \AddToShipoutPictureFG and \AddToShipoutPictureBG to put things floating on a page 
\RequirePackage{afterpage}  %defines \afterpage, to run code after the page has been set
\RequirePackage{qrcode}  %defines \qrcode to input QR codes
%\RequirePackage{upgreek}  %defines \upmu, etc. for non-italic Greek letters    (actually, when needing \upmu, it's often because I need to do a micro-unit.. use \unit{\micro} instead for these, the font matches better!!!
\RequirePackage{listings}  %to include code in a nice way
  \lstset{
      basicstyle=\ttfamily\footnotesize,
      keywordstyle=\color{figurecolor1},
      commentstyle=\color{figurecolor4},
      stringstyle=\color{figurecolor2},
      backgroundcolor=\color{Black!5},
      frame=single,
      rulecolor=\color{Black!5},
      breaklines=true,
      showstringspaces=false,
      tabsize=4,
      captionpos=t,
      sensitive=true,
      framextopmargin=0.1em,
      framexbottommargin=0.1em,
      framexleftmargin=0.2em,   %distance from main box (where code text starts) and out left
      framexrightmargin=0.2em,  %distance from main box (where code text starts) and out right
      xleftmargin=0.7em,        %distance from main box (where code text starts) actual page margin on the left
      xrightmargin=0.7em,       %distance from main box (where code text starts) actual page margin on the right
      numbers=left,
      numberstyle=\tiny\color{Gray},
      stepnumber=1,
      numbersep=9pt,            %distance from main box (where code text starts) and to the small line numbers
      morekeywords={linspace, plot, title, xlabel, ylabel, switch, case, otherwise},
      literate={\\AA}{{\smash{\AA}}}1 {\\times}{{\smash{\(\times\)}}}1
  }
\RequirePackage[scale=0.8]{ccicons}  %defines icons for Creative Commons licences
\RequirePackage{utfsym}  %for more symbols using \usym{N}
%\RequirePackage{typicons} %for more symbols 


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Function definitions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% ======================================================================================================================================================
% Define command for changing the font temporarily following:
% http://tex.stackexchange.com/questions/25249/how-do-i-use-a-particular-font-for-a-small-section-of-text-in-my-document
\newcommand{\selectfontGARAMOND}{\fontfamily{mdugm}\selectfont}
\newcommand{\selectfontHELVETICA}{\fontfamily{phv}\selectfont}
\newcommand{\selectfontPALATINO}{\usefont{OT1}{pzc}{m}{n}\selectfont}


% ======================================================================================================================================================
% Function to set the wanted font scheme for the document, depending on a string from the usercall.
% 
% This function should be called with a string that is either lucida, palatinohelvetica, or normal (or anything else for this one), corresponding to 
% the wanted font scheme.
% 
% Example:   \choosedocumentfont{lucida}

\newcommand{\choosedocumentfont}[1]{%
  
  % Check for the wanted font scheme
  \ifthenelse{ \equal{#1}{lucida} }
  {
    % The Lucida package
    \usepackage[T1]{fontenc}                   % have to change the font encoding for Lucida.
    \usepackage[altbullet,expert]{lucidabr}    %
    \usepackage{textcomp}                      % needed for something, was in the Lucida guide
      \DeclareEncodingSubset{TS1}{hlh}{1}      % including \oldstylenums
  }
  {
    \ifthenelse{ \equal{#1}{palatinohelvetica} }
    {
      % Use Palatino for serif and Helvetica for sans serif
      %\usepackage{exscale}                  % may be needed by the mathpazo package
      \usepackage[osf]{mathpazo}             % uses Palatino for serif font + math, with old-style-figures for numbers ([osf] only used in text, not math)
      \usepackage{helvet}                    % uses Helvetica for sans serif font
    }
    {
      
      
      \ifthenelse{ \equal{#1}{lucidahelvetica} }
      {
        % The Lucida package
        \usepackage[T1]{fontenc}                   % have to change the font encoding for Lucida.
        \usepackage[altbullet,expert]{lucidabr}    %
        \usepackage{textcomp}                      % needed for something, was in the Lucida guide
          \DeclareEncodingSubset{TS1}{hlh}{1}      % including \oldstylenums
        \usepackage{helvet}                        % uses Helvetica for sans serif font
      }
      {        
        % If nothing is set, simply use the normal Computer Modern settings
        %
      }
    }
  }
  
}


% ======================================================================================================================================================
% Used to have easier debugging by outputting the location of the command run directly into the logfile

\newcommand{\typeouttolog}[1]{\typeout{ }\typeout{ }\typeout{ }\typeout{  <------ #1}\typeout{ }\typeout{ }\typeout{ }}


% ======================================================================================================================================================
% Functions to define the different components used for the automatically generated parts. Some of these also save info into the PDF info fields.

% Bibliography file
\newcommand\bibliographyfilename[1]{%
  \def\INPUTbibliographyfilename{#1}
  \ifthenelse{\boolean{@biblatex}}{
    \addbibresource{\INPUTbibliographyfilename.bib}
  }{}
}

% Author
\renewcommand{\author}[1]      {\def\INPUTAuthor{#1}\hypersetup{pdfinfo={Author=\INPUTAuthor}}}

% Titles
\renewcommand{\title}[1]       {\def\INPUTTitle{#1}\hypersetup{pdfinfo={Title=\INPUTTitle}}}
\newcommand{\subtitle}[1]      {\def\INPUTSubtitle{#1}\hypersetup{pdfinfo={SubTitle=\INPUTSubtitle}}}

% Front page image
\newcommand{\frontpageimage}[1]{\def\INPUTFrontPageImage{#1}}
\newcommand{\frontpagedescription}[1]{\def\INPUTFrontPageDescription{#1}}
\newcommand{\KUgridcolor}[1]{\def\INPUTKUGridColor{#1}}

% Submission date
\newcommand{\submissiondate}[3]{%
    \newdate{subdate}{#1}{#2}{#3}   
    \def\INPUTFrontPageDate{\getdateday{subdate} \monthname[#2] #3}
    \def\PDFINPUTFrontPageDate{\getdateday{subdate} \getdatemonth{subdate} #3}  %\INPUTFrontPageDate gives a PDF token error, so defining it with a number for the month here, instead
    \def\INPUTFrontMatterDate{\monthname[#2] #3}}

% Project advisor(s)
\newcommand{\advisors}[2]      {\def\INPUTAdvisors{#1}\def\INPUTnumAdvisors{#2}}

% Information about the place
\newcommand{\university}[1]    {\def\INPUTUniversity{#1}\hypersetup{pdfinfo={University=\INPUTUniversity}}}
\newcommand{\faculty}[1]       {\def\INPUTFaculty{#1}\hypersetup{pdfinfo={Faculty=\INPUTFaculty}}}
\newcommand{\institute}[1]     {\def\INPUTInstitute{#1}\hypersetup{pdfinfo={Institute=\INPUTInstitute}}}
\newcommand{\thesislocation}[1]{\def\INPUTLocation{#1}\hypersetup{pdfinfo={Location=\INPUTLocation}}}
\newcommand{\school}[1]        {\def\INPUTSchool{#1}\hypersetup{pdfinfo={School=\INPUTSchool}}}

% Information about the subject and level
\newcommand{\thesistype}[1]    {\def\INPUTThesisType{#1}}
\newcommand{\thesissubject}[1] {\def\INPUTSubject{#1}\hypersetup{pdfinfo={Subject=\INPUTSubject}}}

% Info about further information about the thesis online
\newcommand{\thesislink}[1]    {\def\INPUTThesisLink{#1}}

% Text pieces in front of ToC, LoF, etc.
\newcommand{\ToCintro}[1]      {\def\INPUTBeforeToCText{{#1}\par}}
\newcommand{\LoFintro}[1]      {\def\INPUTBeforeLoFText{{#1}\par}}
\newcommand{\LoTintro}[1]      {\def\INPUTBeforeLoTText{{#1}\par}}
\newcommand{\LoAintro}[1]      {\def\INPUTBeforeLoAText{{#1}\par}}
\newcommand{\Pubintro}[1]      {\def\INPUTBeforePubText{{#1}\par}}
\newcommand{\Bibintro}[1]      {\def\INPUTBeforeBibText{{#1}\label{bibliography}\par}}



% ======================================================================================================================================================
% Functions to define the different components used for the automatically generated parts of publications in the back of the thesis.

% ------------------------------------------------------------------------------------------------------------------------------------------------------
% Function to input publications for the publication list in the end of the thesis, as well as in the List of Publications in the frontmatter of the
% thesis. This basically defines the individual publication information as commands with the publication name in them. 
%
% This follows one of the solutions on https://tex.stackexchange.com/questions/126114/defining-a-command-with-arbitrary-number-of-parameters
%
% Example:    \definepublication{name}{header}{title}{authorlist}{journal}{volume}{year}{page}{shorttitle}

\newcommand\definepublicationOLD[9]
{%
  \expandafter\def\csname #1header\endcsname{#2}       % #2 header, e.g. VI (will automatically be pre-pended with "Publication" where needed)
  \expandafter\def\csname #1title\endcsname{#3}        % #3 title, e.g. Investigation of cheese wheels using X-ray spectroscopy with applied field
  \expandafter\def\csname #1authorlist\endcsname{#4}   % #4 authorlist, e.g. Hans Gruber, Walla Onion, Pete Pall, and Winny Pooh
  \expandafter\def\csname #1journal\endcsname{#5}      % #5 journal, e.g. Journal of American Cheeses
  \expandafter\def\csname #1volume\endcsname{#6}       % #6 volume, e.g. 42
  \expandafter\def\csname #1year\endcsname{#7}         % #7 year, e.g. 1965
  \expandafter\def\csname #1page\endcsname{#8}         % #8 page, e.g. p.~33215
  \expandafter\def\csname #1shorttitle\endcsname{#9}   % #9 shorttitle, e.g. Investigation of cheese wheels
}


% ------------------------------------------------------------------------------------------------------------------------------------------------------
% Function to input publications for the publication list in the end of the thesis, as well as in the List of Publications in the frontmatter of the
% thesis. This basically defines the individual publication information as commands with the publication name in them. 
%
% Example (remember to encapsulate with {} if there are commas!:    
%  \definepublication{
%    name            = testarticle,
%    header          = VI,
%    title           = title-of-article,
%    shorttitle      = shorttitle-for-headers,
%    shorttitlebold  = foreced-bold-shorttitle,
%    authorlist      = all-of-the-authors,
%    journal         = Journal-name,
%    volume          = volume,
%    year            = year,
%    page            = p.~pagenumber,
%    doi             = doi-reference,
%    authorstatement = what-you-did,
%    secondpageextra = any-content-for-the-backside-page
%  }

\RequirePackage{xparse}
\RequirePackage{expl3}

\ExplSyntaxOn

  % Define key-value structure for storing publication properties
  \keys_define:nn { mypub }
  {
    name            .tl_set:N = \l_mypub_name_tl,                            % Short name for the article, e.g., "paper1"
    header          .tl_set:N = \l_mypub_header_tl,                          % Header, e.g., "VI"
    title           .tl_set:N = \l_mypub_title_tl,                           % Full article title
    shorttitle      .tl_set:N = \l_mypub_shorttitle_tl,                      % Shortened title for headers
    shorttitlebold  .tl_set:N = \l_mypub_shorttitlebold_tl,                  % Shortened title with manually bolded math where necessary
    authorlist      .tl_set:N = \l_mypub_authorlist_tl,                      % List of authors
    journal         .tl_set:N = \l_mypub_journal_tl,                         % Journal name
    volume          .tl_set:N = \l_mypub_volume_tl,                          % Volume number
    year            .tl_set:N = \l_mypub_year_tl,                            % Publication year
    page            .tl_set:N = \l_mypub_page_tl,                            % Page number, e.g., "p.~33215"
    doi             .tl_set:N = \l_mypub_doi_tl, .initial:n = {},            % DOI (optional)
    authorstatement .tl_set:N = \l_mypub_authorstatement_tl, .initial:n = {},% Contribution statement (optional)
    secondpageextra .tl_set:N = \l_mypub_secondpageextra_tl, .initial:n = {} % Extra stuff to place on the following page (optional)
  }

  % Define a publication using key-value arguments
  \NewDocumentCommand{\definepublication}{m}
  {
    \begingroup  % Begin a local group to prevent overwriting temporary variables

      % Parse input key-value list and assign values to corresponding temporary variables
      \keys_set:nn { mypub } { #1 }

      % Store the name in a fully expanded control sequence
      \edef\mypubname{\l_mypub_name_tl}

      % Ensure that publication properties are stored globally
      \expandafter\global\expandafter\let\csname \mypubname header\endcsname          \l_mypub_header_tl
      \expandafter\global\expandafter\let\csname \mypubname title\endcsname           \l_mypub_title_tl
      \expandafter\global\expandafter\let\csname \mypubname shorttitle\endcsname      \l_mypub_shorttitle_tl
      \expandafter\global\expandafter\let\csname \mypubname shorttitlebold\endcsname  \l_mypub_shorttitlebold_tl
      \expandafter\global\expandafter\let\csname \mypubname authorlist\endcsname      \l_mypub_authorlist_tl
      \expandafter\global\expandafter\let\csname \mypubname journal\endcsname         \l_mypub_journal_tl
      \expandafter\global\expandafter\let\csname \mypubname volume\endcsname          \l_mypub_volume_tl
      \expandafter\global\expandafter\let\csname \mypubname year\endcsname            \l_mypub_year_tl
      \expandafter\global\expandafter\let\csname \mypubname page\endcsname            \l_mypub_page_tl
      \expandafter\global\expandafter\let\csname \mypubname doi\endcsname             \l_mypub_doi_tl
      \expandafter\global\expandafter\let\csname \mypubname authorstatement\endcsname \l_mypub_authorstatement_tl
      \expandafter\global\expandafter\let\csname \mypubname secondpageextra\endcsname \l_mypub_secondpageextra_tl

    \endgroup  % End the local group (temporary variables are discarded)
  }

\ExplSyntaxOff



% ------------------------------------------------------------------------------------------------------------------------------------------------------
% Inclusion of DOI numbers as a hyperlink that works correctly, linking to doi.org, but only showing the ID as the link

\RequirePackage{xstring}

\newcommand{\DOIinput}[1]{%
  DOI:~{\ttfamily\href{https://doi.org/#1}{#1}}%
}






% ------------------------------------------------------------------------------------------------------------------------------------------------------
% Function to take in the individual articles defined with \definepublication and output either a header, short-format, or long-format output of one.
% 
% \publicationlist{name}{header/text/shorttext}

\newcommand{\publicationlist}[2]%
{%
%  
  % Maybe check if the given article is even defined, and give an error if it is not? TODO!
%  
  % Get the information for the named publication 
  \def\pubheader{\csname #1header\endcsname}%
  \def\pubtitle{\csname #1title\endcsname}%
  \def\pubshorttitle{\csname #1shorttitle\endcsname}%
  \def\pubshorttitlebold{\csname #1shorttitlebold\endcsname}%
  \def\pubauthors{\csname #1authorlist\endcsname}%
  \def\pubjournal{\csname #1journal\endcsname}%
  \def\pubvolume{\csname #1volume\endcsname}%
  \def\pubyear{\csname #1year\endcsname}%
  \def\pubpages{\csname #1page\endcsname}%
  \def\pubdoi{\csname #1doi\endcsname}%
  \def\pubauthorstatement{\csname #1authorstatement\endcsname}%
  \def\pubsecondpageextra{\csname #1secondpageextra\endcsname}%
%  
  % Output what is needed in the form that it should have
  \ifthenelse{ \equal{#2}{header} }%
    {%
      % This is the header for each publication, used inside of the list of publications in the frontmatter (like the contents list, list of tables, etc.)
      \pubheader%
    }{}%
  %  
  \ifthenelse{ \equal{#2}{text} }%
    {% Longer text about the publication, used in the page before the included publication
      \section*{\pubshorttitlebold} %
      \pubauthors \\[2.5mm] 
      ``\pubtitle'' \\[2.5mm] 
      \pubjournal, {\bfseries \pubvolume} (\pubyear), \pubpages. 
      \IfBlankTF{\pubdoi}{}{\\[2.5mm]\noindent\DOIinput{\pubdoi}}
      \IfBlankTF{\pubauthorstatement}{}{\\[2.5mm]\paragraph{Coauthor statement and comments:}\pubauthorstatement}
    }{}%
  %  
  \ifthenelse{ \equal{#2}{shorttext} }% 
    {% Very short text about the publication, used in the individual entries of the List of Publications
      % Original condensed look:
      \pubauthors. %
      ``\pubtitle''. %  
      \pubjournal, {\bfseries \pubvolume} (\pubyear), \pubpages.  %
      % New more spaced out look:
      %{\bfseries Authors:}~~\pubauthors.\\[2mm] %
      %{\bfseries Title:}~~``\pubtitle''.\\[2mm] %  
      %{\bfseries Published in:}~~\pubjournal, {\bfseries \pubvolume} (\pubyear), \pubpages.  %
    }{}%
  %  
  \ifthenelse{ \equal{#2}{doi} }% 
    {% Only the DOI as an output, used in the headers in the List of Publications
      \IfBlankTF{\pubdoi}{}{\DOIinput{\pubdoi}}
    }{}%
  %
  \ifthenelse{ \equal{#2}{secondpage} }% 
    {% Only the second page extra information, which will be placed in the center of the foreground of the page
      \IfBlankTF{\pubsecondpageextra}{}{%
        \clearpage
        \null
        \vfill
        \begin{center}
          \pubsecondpageextra
        \end{center}
        \vfill
      }
    }{}%
  %
}


% ------------------------------------------------------------------------------------------------------------------------------------------------------
% Function to list up the publications with the short text, as the list of publications
%
% This uses the \readlist\arg{} described in https://tex.stackexchange.com/questions/2132/how-to-define-a-command-that-takes-more-than-9-arguments
% 
% Example:    \listofpublications{publicationname1, publicationname2, publicationname3}

\newcounter{pubindex}
\newcommand{\listofpublications}[1]
{%
  % get out each of the publications from the comma-separated list
  \setsepchar{,}  %define the delimiter
  \readlist\pubnamelist{#1}  %read the input list of publication names
  
  % if in papersave layout mode, the list of publications will be in two-column mode
  \ifthenelse{\boolean{@usePapersaveLayout}}{%
    \def\listofpublicationswidth{0.48\textwidth}
    \def\doicontentforlist{}
  }{%
    \def\listofpublicationswidth{\textwidth}
    \def\doicontentforlist{\hfill{\rmfamily\normalsize\mdseries\smaller\publicationlist{\pubname}{doi}}}
  }
  
  % loop over the publications in the list of names, and write out for each
  \setcounter{pubindex}{0}   
  \whiledo{\value{pubindex} < \pubnamelistlen{}}
    {%
      \stepcounter{pubindex}%
      \def\pubname{\pubnamelist[\value{pubindex}]}%
      
      %\vspace{15pt}  %add some vertical space between sections
      \addvspace{20pt}  %add flexible vertical space between sections
      
      \noindent  %prevent indentation of the minipage
      \begin{minipage}{\listofpublicationswidth}  %ensure no page breaks within this section
        \section*{%
          {\PartTOCHeadFont Publication~\publicationlist{\pubname}{header}} 
          \hspace{7mm} 
          %{\PartTOCNumFont\smaller[1]\pageref{publication:\pubnamelist[\value{pubindex}]}}%
          {\PartTOCNumFont\smaller[1]\pagerefNoHighlight{publication:\pubnamelist[\value{pubindex}]}}%  %don't highlight the use of this pageref (if the highlightrefs flag has been set)
          \doicontentforlist
        }%
        \strut\par\nopagebreak\vspace{-8mm}\hrule\vspace{3.5mm}
        \nopagebreak\noindent\publicationlist{\pubname}{shorttext}
      \end{minipage}
      
      %\vspace{10pt}  %add some vertical space between sections
    }%
}


% ------------------------------------------------------------------------------------------------------------------------------------------------------
% Function to list up the publication with the longer text, for the front page of each included pdf file
% 
% Example:    \publicationfrontpage{publication name}

\newcommand{\publicationfrontpage}[1]
{%
  \gdef\pubchaptername{\publicationlist{#1}{header}}%
  \phantomsection %needed for PDF bookmarks to point the right place
  
  % Temporarily make LaTeX shut up about the underfull box on every publication front page 
  \begingroup
    \hbadness=10000 
  
    \chapter*{Publication~\pubchaptername}%
    \phantomsection %needed for PDF bookmarks to point the right place
    \label{publication:#1}
    \ifthenelse{\boolean{@papersave}}{%
    
      \addcontentsline{toc}{section}{\hspace{-1.6em}Publication: {\ttfamily #1 }} 
      
      Text for publication: {\ttfamily #1 }
    }{%
      
      
      % This adds the content line in the table of contents   
      \ifthenelse{ \equal{\csname #1shorttitle\endcsname}{} }%
        {%If the shorttitle is empty, just write the "Publication X" text and nothing else
          %\addcontentsline{toc}{section}{\hspace{-1.6em}\pubchaptername}             %doesn't work..!
          %\addcontentsline{toc}{section}{\hspace{-1.6em}\testarticleheader}          %manual works..!
          %\addcontentsline{toc}{section}{\hspace{-1.6em}LALALALALA}                  %very very manual works..!
          \addcontentsline{toc}{section}{\hspace{-1.6em}Publication~\csname #1header\endcsname}   %slightly less manual, but odd ...  I asked on http://latex.org/forum/viewtopic.php?f=5&t=30309
          \def\Pubtitle{}
          \typeouttolog{publication shorttitle not set for #1, resulting in empty headers on odd pages}
        }
        {%If a shorttitle is set, write both the "Publication X" and the shorttitle
          %\addcontentsline{toc}{section}{\hspace{-1.6em}\csname #1header\endcsname\ -- \csname #1shorttitle\endcsname}   %version with the shorttitle added too, just for the table of contents
          %\addcontentsline{toc}{section}{\hspace{-1.6em}Publication~\csname #1header\endcsname : \csname #1shorttitle\endcsname}   %version with the shorttitle added too, just for the table of contents
          \addcontentsline{toc}{section}{\texorpdfstring{\hspace{-1.6em}\makebox[7.5em][l]{Publication~\csname #1header\endcsname :} \csname #1shorttitle\endcsname}{Publication~\csname #1header\endcsname : \csname #1shorttitle\endcsname}}   %version where the shorttitles are aligned, too (but not in the PDF bookmark)
          \def\Pubtitle{\csname #1shorttitle\endcsname}
        }
    
      % Set names of contents sections and set the headers right
      \ifthenelse{\boolean{@english}}{%   %English
        \def\Pubname{Publication~\csname #1header\endcsname}}{}
      \ifthenelse{\boolean{@danish}}{%    %Danish
        \def\Pubname{Publikation~\csname #1header\endcsname}}{}
      
      \markboth{\Pubtitle}{\Pubname}
      
      % This is the actual text describing the publication on the page
      \publicationlist{#1}{text}
    }
  \endgroup
}


% ------------------------------------------------------------------------------------------------------------------------------------------------------
% Function to include the publication as a number of EPS pages
%
%    scale for A4 paper: {0.83}          scale for letter paper: {0.775}
% 
% Example:    \includepublication{location of files}{number of pages}{scale}{optional move to the side}

\newcounter{iindex}
\NewDocumentCommand{\includepublication}{m m m o}{%
  \cleardoublepage
  \setcounter{iindex}{0}
  % Loop over the wanted number of pages
  \whiledo{\value{iindex} < #2}{%
    \stepcounter{iindex}
    % Insert the page as a page-of-floats-only figure
    \begin{figure}[p]
      \vspace*{-1cm}%
      \makebox[\linewidth]{%
        % Check if optional argument exists, and apply the offset if so
        \IfNoValueTF{#4}{}{\hspace{#4}}%
        % Include the actual page
        \includegraphics[scale=#3]{#1_p\theiindex.eps}
      }
    \end{figure}
  }
}


% ------------------------------------------------------------------------------------------------------------------------------------------------------
% Function to refer to a publication in-text, by writing it as "Publication XX", with "XX" being the publication header number, formatted as a hyperlink 
% to the page where the publication is included
% 
% Example:    \publicationref{publication name}

\newcommand{\publicationref}[1]
{%
  \gdef\pubchaptername{\publicationlist{#1}{header}}%
  %Publication \pubchaptername%
  %\hyperref[label]{text}%
  Publication~\hyperref[publication:#1]{\pubchaptername}%
}%


% ======================================================================================================================================================
% Make an environment that makes sure that the front page and front matter uses the right font size no matter what, following 
% http://tex.stackexchange.com/questions/4139/how-to-change-font-size-mid-document

\newenvironment{localsize}[1]
{%
  \clearpage
  \let\orignewcommand\newcommand
  \let\newcommand\renewcommand
  \makeatletter
  \input{bk#1.clo}%
  \makeatother
  \let\newcommand\orignewcommand
}
{%
  \clearpage
}


% ======================================================================================================================================================
% Function to create a front page that follows the KU style guide a little. The page is rendered using PSTricks, so the document will have to be 
% compiled with LaTeX (as opposed to PDFtex) before being converted to PDF.
%
% The function also requires that \INPUTFaculty, \INPUTUniversity, \INPUTAuthor, \INPUTTitle, \INPUTSubtitle, \INPUTFrontPageDate, \INPUTThesisType, and 
% \INPUTAdvisors are set.
% 
% Example:  \makefrontpage

\newboolean{@EmptyThesisType}

% Macro to place the KU logo grid on top of the front page figure, clipped to the frame size used later, or fully in the background with the same placement, and no clipping
\NewDocumentCommand{\KUlinesPSTricksVersionColorChoice}{mo}{%
  \def\rotation{0}%      default for front pages is 0
  \def\unitsize{9.35mm}% default for front pages is 9.35mm
  \def\xmove{0}%         default for front pages is 0
  \def\ymove{0}%         default for front pages is 0
  \IfValueTF{#2}{% If optional arg is given: no clipping
    \rput(\xmove,\ymove){%
      \rput{\rotation}(20.35,5.3){%
        \rput(-8.725,1.888){%
          \psset{unit=\unitsize,linewidth=1.5pt,linecolor=#1}%
          \pscircle(8.73,4.4){5.09}%
          \pscircle(2.54,-3.03){2.4}%
          \pscircle(8.73,-8.18){1.27}%
          \psline(8.73,4.4)(2.54,-3.03)(8.73,-8.18)(8.73,4.4)(2.54,-3.03)%
          \pscircle(8.725,-1.888){6.33}%
        }%
      }%
    }%
  }{% If optional arg is not given: apply clipping, and fill one/some of the circle(s)
    \begin{psclip}{\psframe[linestyle=none](1.8,4.5)(19.2,15.5)}%
      \rput(\xmove,\ymove){%
        \rput{\rotation}(20.35,5.3){%
          \rput(-8.725,1.888){%
            \psset{unit=\unitsize,linewidth=1.5pt,linecolor=#1}%
            \pscircle[fillstyle=solid,fillcolor=#1!50!Gray,opacity=0.1](8.73,4.4){5.09}%
            \pscircle[fillstyle=solid,fillcolor=#1!50!Gray,opacity=0.1](2.54,-3.03){2.4}%
            \pscircle(8.73,-8.18){1.27}%
            \psline(8.73,4.4)(2.54,-3.03)(8.73,-8.18)(8.73,4.4)(2.54,-3.03)%
            \pscircle(8.725,-1.888){6.33}%
          }%
        }%
      }%
    \end{psclip}%
  }%
}%


\newcommand{\makefrontpage}{%

  % Check if Master's thesis or PhD thesis
  \ifthenelse{\isundefined{\INPUTThesisType}}{%
    \setboolean{@EmptyThesisType}{true}
  }{%
    \ifthenelse{\equal{\INPUTThesisType}{master}}{%
      \ifthenelse{\boolean{@english}}{\def\INPUTThesisTypeText{Master's thesis}\hypersetup{pdfinfo={ThesisType=Master's thesis}}}{\relax}  %English
      \ifthenelse{\boolean{@danish}}{\def\INPUTThesisTypeText{Kandidatspeciale}\hypersetup{pdfinfo={AfhandlingsType=Kandidatspeciale}}}{\relax}  %Danish
    }{%
      \ifthenelse{\equal{\INPUTThesisType}{phd}}{%
        \ifthenelse{\boolean{@english}}{\def\INPUTThesisTypeText{PhD thesis}\hypersetup{pdfinfo={ThesisType=PhD thesis}}}{\relax}    %English
        \ifthenelse{\boolean{@danish}}{\def\INPUTThesisTypeText{PhD afhandling}\hypersetup{pdfinfo={AfhandlingsType=PhD afhandling}}}{\relax} %Danish
      }{%
        \setboolean{@EmptyThesisType}{true}
      }
    }
  }
  \ifthenelse{\boolean{@EmptyThesisType}}{
    \ClassWarningNoLine{PJRthesis}{%
      The thesis type (set with the \protect\thesistype{} command and used by \protect\makefrontpage) should be\MessageBreak
      either master or phd! The field is now hidden on your front page!\MessageBreak
      Simply input e.g. \protect\thesistype{master} in your preamble or start of document}
    \def\INPUTThesisType{}
    \ifthenelse{\boolean{@english}}{\def\INPUTThesisTypeText{}}{\relax} %English
    \ifthenelse{\boolean{@danish}}{\def\INPUTThesisTypeText{}}{\relax}  %Danish
  }{}
    
  % Check if other things have been set correctly
  \ifthenelse{\isundefined{\INPUTFaculty} \OR \equal{\INPUTFaculty}{}}{%
    \ClassWarningNoLine{PJRthesis}{%
      The faculty (set with the \protect\faculty{} command and used by \protect\makefrontpage)\MessageBreak
      should be set! The field is now hidden on your front page!\MessageBreak
      Simply input e.g. \protect\faculty{Faculty of Science} in your preamble or start of document
    }
    \def\INPUTFaculty{}
  }{}
  \ifthenelse{\isundefined{\INPUTUniversity} \OR \equal{\INPUTUniversity}{}}{%
    \ClassWarningNoLine{PJRthesis}{%
      The university (set with the \protect\university{} command and used by \protect\makefrontpage)\MessageBreak
      should be set! The field is now hidden on your front page!\MessageBreak
      Simply input e.g. \protect\university{University of Copenhagen} in your preamble or start of document
    }
    \def\INPUTUniversity{}
  }{}
  \ifthenelse{\isundefined{\INPUTAuthor} \OR \equal{\INPUTAuthor}{}}{%
    \ClassWarningNoLine{PJRthesis}{%
      The author (set with the \protect\author{} command and used by \protect\makefrontpage) should\MessageBreak
      be set! The field is now hidden on your front page!\MessageBreak
      Simply input e.g. \protect\author{John Doe} in your preamble or start of document
    }
    \def\INPUTAuthor{}
  }{}
  \ifthenelse{\isundefined{\INPUTTitle} \OR \equal{\INPUTTitle}{}}{%
    \ClassWarningNoLine{PJRthesis}{%
      The thesis title (set with the \protect\title{} command and used by \protect\makefrontpage)\MessageBreak
      should be set! The field is now hidden on your front page!\MessageBreak
      Simply input e.g. \protect\title{Something} in your preamble or start of document
    }
    \def\INPUTTitle{}
  }{}
  \ifthenelse{\isundefined{\INPUTSubtitle} \OR \equal{\INPUTSubtitle}{}}{%
    \ClassWarningNoLine{PJRthesis}{%
      The thesis subtitle (set with the \protect\subtitle{} command and used by \protect\makefrontpage)\MessageBreak
      should be set! The field is now hidden on your front page!\MessageBreak
      Simply input e.g. \protect\subtitle{Something} in your preamble or start of document
    }
    \def\INPUTSubtitle{}
  }{}
  \ifthenelse{\isundefined{\INPUTFrontPageDate}}{%
    \ClassWarningNoLine{PJRthesis}{%
      The submission date (set with the \protect\submissiondate{}{}{} command and used by \protect\makefrontpage)\MessageBreak
      should be set! The date has simply set to \protect\today!\MessageBreak
      Simply input e.g. \protect\submissiondate{10}{11}{2015} in your preamble or start of document
    }
    \def\INPUTFrontPageDate{\today}
  }{}
  \ifthenelse{\isundefined{\INPUTAdvisors} \OR \equal{\INPUTAdvisors}{}}{%
    \ClassWarningNoLine{PJRthesis}{%
      The thesis advisor(s) (set with the \protect\advisors{}{} command and used by \protect\makefrontpage)\MessageBreak
      should be set! The field is now hidden on your front page!\MessageBreak
      Simply input e.g. \protect\advisors{John Doe}{1} in your preamble or start of document
    }
    \def\INPUTAdvisors{}
    \def\INPUTnumAdvisors{0}
  }{}
    
  % Initialize the page
  \thispagestyle{emptynothumb}  %make sure that there is just a page number on this page
  
  \begin{localsize}{10}
  
    % If in draft layout mode, make a very simple front page
    \ifthenelse{\boolean{@useDraftLayout}}{
      \strut\vspace{5cm}                       %filling space
      \begin{center}                           %make an area with centered text
        \Huge\bfseries\INPUTThesisTypeText\\[2mm]   %title of front page (e.g. "Master's thesis")
        \Large\bfseries\INPUTAuthor\\[1cm]          %name on front page (e.g. "Hans Jensen")
        \psset{unit=1cm}                       %creating a pretty little KU-like line to split the front page up
        \begin{pspicture}(0,-0.01)(8.6,0.01)
          \psline[linecolor=KUcolor,linewidth=0.5mm](-0.5,0)(9.1,0)
          \pscircle[linecolor=KUcolor,fillstyle=solid,fillcolor=KUcolor!70!White](8.25,0.00){1.2mm}
          \pscircle[linecolor=KUcolor,fillstyle=solid,fillcolor=KUcolor!70!White](7.85,0.32){1.8mm}
          \pscircle[linecolor=KUcolor,fillstyle=solid,fillcolor=KUcolor!70!White](8.25,0.90){4.0mm}
        \end{pspicture}\\[0.1cm]
        \normalfont\small\scshape \ifthenelse{\boolean{@usePapersaveLayout}}{Papersave}{Draft} version of \today, \currenttime %a little text saying that this is a preprint version, and the compile time
        \ifthenelse{\boolean{@usePapersaveLayout}}{\PlaceClassLegend[10cm]}{} %add highlight legend overlay on the front page for the papersave layout (only place there is room with this document look)
      \end{center}
      \vfill
    }{\relax}
    
    % If in final layout mode, make the full front page
    \ifthenelse{\boolean{@useFinalLayout}}{
      % Initialize the page
      \markboth{}{}                %make sure that header fields are empty
      \newgeometry{margin=0cm}     %let the margin be zero to have no cut-offs

      % Make the whole page in a PSTricks environment
      \psset{unit=1cm}             %set the main unit to 1 cm, to make placings easy
      \noindent
      \begin{pspicture}(21.0,29.7) %standard A4 paper size
        
        %\psframe(1,1)(20.0,28.7)                                                                 %frame to check centering
        
        \rput[lt](1.8,28.2){\selectfontGARAMOND {\large        \so{\MakeUppercase{\INPUTFaculty}}}}    %faculty name, note manual setting of Garamond font, this
        \rput[lt](1.8,27.5){\selectfontGARAMOND {\footnotesize \so{\MakeUppercase{\INPUTUniversity}}}} %is from the university logo choice!
        
        \psline[linecolor=KUcolor](0.0,23.2)(21.0,23.2)                                           %KU logo and horizontal line through bottom dot
        \rput[rt](19.0,27.3){\includegraphics[height=1.74in]{\KUlogo}}
        
        \rput[lt](1.8,21.0){\sffamily {\huge\bfseries \INPUTThesisTypeText}}                           %thesis title
        \rput[lt](1.8,19.8){\sffamily {\Large         \INPUTAuthor}}
        \rput[lt](1.8,18.0){\sffamily {\Huge          \INPUTTitle}}
        \rput[lt](1.8,17.0){\sffamily {\Large         \INPUTSubtitle}}
        
        \ifthenelse{ \equal{\INPUTFrontPageImage}{none} }{
            %\KUlinesPSTricksVersionColorChoice{figurecolor1light!50!White}[noclip]%  the KU logo grid in the background, showing the whole thing
            \psframe[linecolor=Gray,fillstyle=solid,fillcolor=KUcolor!20!White](1.8,15.5)(19.2,4.5)   %front page image     
            
            \ifthenelse{ \equal{\INPUTKUGridColor}{dark} }%
              {% KU grid on top of the image (black for bright images)
                \KUlinesPSTricksVersionColorChoice{Black}%  %\rput[c]{0}(15.45,10.0){\includegraphics[scale=1.09,trim=0cm 5.6cm 5.9cm 0.5cm,clip]{layout_images/LOGOGRID_black_thick.eps}}
              }{% 
                \ifthenelse{ \equal{\INPUTKUGridColor}{light} }%
                  {% KU grid on top of the image (white for dark images)
                    \KUlinesPSTricksVersionColorChoice{White}%  %\rput[c]{0}(15.45,10.0){\includegraphics[scale=1.09,trim=0cm 5.6cm 5.9cm 0.5cm,clip]{layout_images/LOGOGRID_white_thick.eps}}
                  }{% 
                    \ifthenelse{ \equal{\INPUTKUGridColor}{grey} }%
                      {% KU grid on top of the image (grey for dark-ish images)
                        \KUlinesPSTricksVersionColorChoice{chap_part_framecolor}%  %\rput[c]{0}(15.45,10.0){\includegraphics[scale=1.09,trim=0cm 5.6cm 5.9cm 0.5cm,clip]{layout_images/LOGOGRID_grey_thick.eps}}
                      }{}% Error or none, so just put nothing
                  }%
              }%
              
            % Front page image frame    
            \psline[linecolor=chap_part_framecolor,linewidth=3mm](1.95,15.5)(1.95,4.5)                                                
            \psline[linecolor=chap_part_framecolor,linewidth=3mm](19.05,15.5)(19.05,4.5)
            \psline[linecolor=chap_part_framecolor,linewidth=3mm](1.8,15.35)(19.2,15.35)
            \psline[linecolor=chap_part_framecolor,linewidth=3mm](1.8,4.65)(19.2,4.65)
            
          }{%
            %\KUlinesPSTricksVersionColorChoice{figurecolor1light!50!White}[noclip]%  the KU logo grid in the background, showing the whole thing
            \rput[c](10.5,10.0){\includegraphics[width=17.30cm,height=10.90cm]{\INPUTFrontPageImage}}  %front page image     
            
            \ifthenelse{ \equal{\INPUTKUGridColor}{dark} }%
              {% KU grid on top of the image (black for bright images)
                \KUlinesPSTricksVersionColorChoice{Black}%  %\rput[c]{0}(15.45,10.0){\includegraphics[scale=1.1,trim=0cm 5.6cm 5.9cm 0.5cm,clip]{layout_images/LOGOGRID_black_thick.eps}}
              }{% 
                \ifthenelse{ \equal{\INPUTKUGridColor}{light} }%
                  {% KU grid on top of the image (white for dark images)
                    \KUlinesPSTricksVersionColorChoice{White}%  %\rput[c]{0}(15.45,10.0){\includegraphics[scale=1.1,trim=0cm 5.6cm 5.9cm 0.5cm,clip]{layout_images/LOGOGRID_white_thick.eps}}
                  }{% 
                    \ifthenelse{ \equal{\INPUTKUGridColor}{grey} }%
                      {% KU grid on top of the image (grey for dark-ish images)
                        \KUlinesPSTricksVersionColorChoice{chap_part_framecolor}%  %\rput[c]{0}(15.45,10.0){\includegraphics[scale=1.1,trim=0cm 5.6cm 5.9cm 0.5cm,clip]{layout_images/LOGOGRID_grey_thick.eps}}
                      }{}% Error or none, so just put nothing
                  }%
              }%
            
            % Front page image frame    
            \psline[linecolor=chap_part_framecolor,linewidth=1mm](1.85,15.5)(1.85,4.5)                                                
            \psline[linecolor=chap_part_framecolor,linewidth=1mm](19.15,15.5)(19.15,4.5)
            \psline[linecolor=chap_part_framecolor,linewidth=1mm](1.8,15.45)(19.2,15.45)
            \psline[linecolor=chap_part_framecolor,linewidth=1mm](1.8,4.55)(19.2,4.55)
            
          }%
        
        % A new-ish requirement says that the FRONT PAGE also needs the 'This thesis has been submitted to the PhD School of The Faculty of Science, University of Copenhagen' text 
        % for a PhD thesis, not just the similar thing that's already placed on the page behind the front page - so making that happen here
        \def\bottomtextscaling{0.897}%scaling of both this text, and the advisor and hand-in date texts, too
        \ifthenelse{\equal{\INPUTThesisType}{phd}}{%
          \rput[lt](1.8,3.5){{\sffamily\large% height is at the bottom: 2.25
            \ifthenelse{\boolean{@english}}{\parbox{17.4cm}{\scalebox{\bottomtextscaling}{This thesis has been submitted to the \INPUTSchool\ of The \INPUTFaculty, \INPUTUniversity}}}{\relax}  %English
            \ifthenelse{\boolean{@danish}}{\parbox{17.4cm}{\scalebox{\bottomtextscaling}{Denne Ph.d.-afhandling er indleveret til \INPUTSchool\ ved Det \INPUTFaculty, \INPUTUniversity}}}{\relax}  %Danish
          }}
        }{\relax}
        
        % Advisor text
        \ifthenelse{\INPUTnumAdvisors>1}
        {%
          \ifthenelse{\boolean{@english}}{\def\AdvisorFront{Academic advisors}\hypersetup{pdfinfo={Advisors=\INPUTAdvisors}}}{\relax}  %English
          \ifthenelse{\boolean{@danish}}{\def\AdvisorFront{Vejledere}\hypersetup{pdfinfo={Vejledere=\INPUTAdvisors}}}{\relax}           %Danish
        }{%
          \ifthenelse{\boolean{@english}}{\def\AdvisorFront{Academic advisor}\hypersetup{pdfinfo={Advisor=\INPUTAdvisors}}}{\relax}  %English
          \ifthenelse{\boolean{@danish}}{\def\AdvisorFront{Vejleder}\hypersetup{pdfinfo={Vejleder=\INPUTAdvisors}}}{\relax}           %Danish
        }
        \ifthenelse{\equal{\INPUTThesisType}{phd}}%height depending on whether we need the 'This thesis has been submitted to...' line
          {\def\height{2.75}}%3.75
          {\def\height{3.5}}%
        \rput[lt](1.8,\height){\sffamily {\large \scalebox{\bottomtextscaling}{\AdvisorFront:~~\INPUTAdvisors}}} 
        
        % Hand-in time text
        \ifthenelse{\equal{\INPUTThesisType}{phd}}%height depending on whether we need the 'This thesis has been submitted to...' line
          {\def\height{2.0}}%3
          {\def\height{2.5}}%
        \rput[lt](1.8,\height){\sffamily {\large %
          \ifthenelse{\boolean{@english}}{\scalebox{\bottomtextscaling}{Submitted:\hypersetup{pdfinfo={SubmissionDate=\PDFINPUTFrontPageDate}}}}{\relax}  %English
          \ifthenelse{\boolean{@danish}}{\scalebox{\bottomtextscaling}{Afleveret:\hypersetup{pdfinfo={AfleveringsDato=\PDFINPUTFrontPageDate}}}}{\relax}   %Danish
          \scalebox{\bottomtextscaling}{\INPUTFrontPageDate}}} 
        
        % Insert the draft text if in preprint mode 
        \ifthenelse{\boolean{@preprint}}{%
          \rput[c]{55}(10.5,14.9){\sffamily\bfseries\color{KUcolor!50!White}\fontsize{40}{50}\selectfont draft of \today, \currenttime}
        }{}
        
      \end{pspicture}
    
    % Finalize
    \restoregeometry   %reset the margin to normal for following pages
    \clearpage         %make sure that a new page is started
  }{\relax}
  
  \end{localsize}
  
}


% ======================================================================================================================================================
% Function to create a frontmatter page for signing the hand-in.
% 
% The function requires that \INPUTFaculty, \INPUTUniversity, \INPUTAuthor, \Date, \INPUTLocation, \INPUTThesisType and \INPUTSubject are set.
% 
% The function will also use \INPUTThesisLink if it is set, and create a link in text and in a QR code on the page, to link the reader to a website with
% further information if wanted.
%
% Example:  \makefrontmatter

\newcommand{\makefrontmatter}{%
  
  % Only make the front matter page if in final layout mode
  \ifthenelse{\boolean{@useFinalLayout}}{%
  
    % Check if things have been set correctly (this is only testing the link variable, since everything else is tested under the \makefrontpage instead!)
    \ifthenelse{\isundefined{\INPUTThesisLink} \OR \equal{\INPUTThesisLink}{}}{%
      \ClassWarningNoLine{PJRthesis}{%
        The thesis URL link (set with the \protect\thesislink{} command and used\MessageBreak
        by \protect\makefrontmatter) should be set! The field is now hidden on your front matter page!\MessageBreak
        Simply input e.g. \protect\thesislink{www.link.com} in your preamble or start of document
      }
      \def\INPUTThesisLink{}
    }{}
    
    % Check if Master's thesis or PhD thesis
    \ifthenelse{ \equal{\INPUTThesisType}{master} }
      {
        \ifthenelse{\boolean{@english}}{\def\Degree{Master of Science}}{\relax}    %English
        \ifthenelse{\boolean{@danish}}{\def\Degree{Kandidat}}{\relax}              %Danish
      }
      {
        \ifthenelse{ \equal{\INPUTThesisType}{phd} }
          {
            \def\Degree{PhD}
          }
          {
            \errmessage{The thesis type (first argument of the createfrontpage macro) should be either master or phd!}
          }
      }
    
    % Initialize the page
    \thispagestyle{emptynothumb} %make sure that there is just a page number on this page
    \markboth{}{}                  %make sure that header fields are empty
    
    % Add highlight legend overlay (does not affect layout)
    \ifthenelse{\boolean{@usethumbindexes}}{}{\PlaceClassLegend}  %only place the legend on this page if not using thumbindexes (because if we do, we place it on the thumbindex overview page instead!)
    
    %\begin{localsize}{10}
    
      % Make some room
      {\color{White}\tiny buffer}
      {\centering\scshape\large
      
      % In case a QR code is wanted to link to an online version of the thesis, it is input here!
      \ifthenelse{\equal{\INPUTThesisLink}{}}{%
        % do nothing but make some room, because nothing is set
        \vfill\vfill\vfill\vfill
      }{
        % make some room, but also input the link as text and a QR code
        \vfill
      
        % insert the link as a QR code
        {\color{figurecolor1}\qrcode[height=2cm]{\INPUTThesisLink}}
        \vspace{5mm}
        
        % insert the link as a text version
        {\smaller\smaller%
          for a digital version of this thesis, and further information, \\
          scan the qr code or go to the following url: \\
          {\color{figurecolor1}\normalfont{\smaller\url{\INPUTThesisLink}}}
        }
        
        \vspace{-3.55cm}
        
        \vfill\vfill\vfill
      }
      
      
      % Fill in the University
      \noindent
      \INPUTUniversity
      \vfill
      
      % Fill in the text about what this is
      \noindent
        %English
        \ifthenelse{\boolean{@english}}{
          % Text from Science PhD School requirements for the FRONT PAGE now: 
          % This thesis has been submitted to the PhD School of The Faculty of Science, University of Copenhagen
          A thesis \\
          submitted to the \INPUTFaculty\\
          in partial fulfilment of the requirements for the \\
          degree of \Degree\ in \INPUTSubject
        }{\relax}    
        %Danish
        \ifthenelse{\boolean{@danish}}{
          % Text from Science PhD School requirements for the FRONT PAGE now: 
          % Denne Ph.d.-afhandling er indleveret til Ph.d.-skolen ved Det Natur- og Biovidenskabelige Fakultet, Københavns Universitet
          En afhandling \\
          afleveret til \INPUTFaculty\\
          for delvis opfyldning af kravene for \\
          graden \Degree\ i \INPUTSubject
        }{\relax}              
      \vfill
      
      % Fill in the text about where this has been done
      \noindent
      \INPUTInstitute \\
      \INPUTLocation \\
      \INPUTFrontMatterDate
      \vfill\vfill
      
      % Make an area for signing the page
      \noindent
      \begin{tabular}{p{1mm}  p{2.55cm}  p{2mm}  p{3.95cm}  p{2mm}  p{3.75cm}  p{1mm}}
        &  &      &  &            &  &            \\\cline{2-2}\cline{4-4}\cline{6-6}
        &  
          \ifthenelse{\boolean{@english}}{Date}{\relax} %English
          \ifthenelse{\boolean{@danish}}{Dato}{\relax}  %Danish
        &  &  
          CPR 
          \ifthenelse{\boolean{@english}}{number}{\relax} %English
          \ifthenelse{\boolean{@danish}}{nummer}{\relax}  %Danish
        &  &  \INPUTAuthor&  \\
      \end{tabular}
      \vfill\vfill\vfill\vfill
      }
      
      % Insert description of the front page image, if it is not empty
      \sbox0{\INPUTFrontPageDescription}%
      {\noindent\footnotesize
        \ifdim\wd0=0pt
          \color{White} Front page image: No front page image description set
        \else
          \ifthenelse{\boolean{@english}}{Front page image:}{\relax} %English
          \ifthenelse{\boolean{@danish}}{Forsidebillede:}{\relax}  %Danish
          \INPUTFrontPageDescription
        \fi
      }
      
      % Insert the KU Women 150 years celebration logo if wanted (doesn't shift around anything else on the page, using tikz placement)
      \ifthenelse{\boolean{@useKUwomenLogo}}{%
        \ifthenelse{\boolean{@english}}{
          \begin{tikzpicture}[remember picture,overlay]
            \node at ([xshift=2mm,yshift=2.5cm]current page.south) {%
              \includegraphics[height=1.5cm]{layout_images/KVINDER_150-WOMEN_150-graphics-11inv.eps}%
            };
          \end{tikzpicture}%
        }{\relax}%
        \ifthenelse{\boolean{@danish}}{
          \begin{tikzpicture}[remember picture,overlay]
            \node at ([xshift=2mm,yshift=2.5cm]current page.south) {%
              \includegraphics[height=1.5cm]{layout_images/KVINDER_150-WOMEN_150-graphics-11inv.eps}%   this is just the English logo for now! a Danish one exists, somewhere...
            };
          \end{tikzpicture}%
        }{\relax}  
      }{\relax}%
      
      \vfill
    
    %\end{localsize}
    
    % Finalize
    \clearpage   %make sure that a new page is started                   
  
  }
  {
    %\strut
    %\clearpage
    
    % Add highlight legend overlay (does not affect layout)
    \ifthenelse{\NOT\boolean{@usePapersaveLayout}}{\PlaceClassLegend[15cm]}{}
  }
}


% ======================================================================================================================================================
% Make sure that the \frontmatter command makes the pagenumbering with lower-case Roman numerals instead of upper-case, which is used in the backmatter

\let\oldfrontmatter\frontmatter
\def\frontmatter{%
  \pdfbookmark[-2]{Frontmatter}{PDFbookmark:frontmatter}  %PDF bookmark so items can be folded/unfolded: invisible, no ToC entry, no new page
  \oldfrontmatter\pagenumbering{roman}% %
  %\normalfancystylecolored%             %this is currently used in the headers, to color the page numbers in frontmatter and backmatter
  \thumbindexfancystyle
  \boldPDFchaptersfalse%                %make sure that the contents pages (if shown in ToC) are not bolded as level=0 items, since they are not really chapters!
}


% ======================================================================================================================================================
% Make sure that the \mainmatter command clears out any possible hangers

\let\oldmainmatter\mainmatter
\def\mainmatter{%
  \cleardoublepage\oldmainmatter% %  %
  \pagenumbering{arabic}
  %\normalfancystyle%                 %
  \thumbindexfancystyle
  \pdfbookmark[-2]{Mainmatter}{PDFbookmark:mainmatter}  %PDF bookmark so items can be folded/unfolded: invisible, no ToC entry, no new page
  \markboth{}{}%                     %empty out any hanging headers 
  \addtocontents{lof}{\protect\contentsline{part}{Main Parts}{\pagerefNoHighlight{part:intro}}{part:intro}}  %add "Main Chapters" heading to LoF and LoT
  \addtocontents{lot}{\protect\contentsline{part}{Main Parts}{\pagerefNoHighlight{part:intro}}{part:intro}}
  \boldPDFchapterstrue%              %make sure that the chapters from now on will be bolded in the PDF bookmarks
}


% ======================================================================================================================================================
% Function to create the \frontsintoc variable used in the frontmatter parts of the document to decide if sections should be shown in the top of the 
% table of contents.
%
% Example:  \frontmatterintoc{yes}
%
% When this has been used, it is possible to insert sections in the ToC by using the command
% 
%   \ifthenelse{ \equal{\frontsintoc}{inToC} }{\addcontentsline{toc}{section}{Title}}
% 
% This will check if the \frontsintoc is set to "inToC", and only print to the ToC if it really is. 

\newcommand{\frontmatterintoc}[1]{%
  
  \ifthenelse{ \equal{#1}{yes} }
    {
      % Show frontmatter things in the table of contents
      \newcommand{\frontsintoc}{inToC}
    }
    {
      % Do not show frontmatter things in the table of contents
      \newcommand{\frontsintoc}{NOTinToC}
    }
  
  
}

\ifthenelse{\boolean{@frontmatterintoc}}{
  \frontmatterintoc{yes}
}{
  \frontmatterintoc{no}
}


% ======================================================================================================================================================
% Function to create the pages with ToC, LoF, LoT and LoA.
% 
% The function requires that \INPUTBeforeToCText, \INPUTBeforeLoFText, \INPUTBeforeLoTText, \frontsintoc and \INPUTBeforeLoAText are set.
%
% Example:  \makecontentspages

% Define the icons to use for the individual content pages
\AtBeginDocument{
  \def\ThumbIconContents{\faIcon{list}}%{C}  %\faIcon{bars} are like a burger-icon
  \def\ThumbIconFigures{\faIcon{image}}%{F}  %\faIcon{image} is an image
  \def\ThumbIconTables{\faIcon{table}}%{T}   %\faIcon{table} is a table
  \def\ThumbIconAbbreviations{\faIcon{font}}%{A}  %
  \def\ThumbIconPublications{\faIcon{file-alt}}%{P}  %\faIcon{file-contract} is also the one I use for articles down in the bibliography
  \DefineLBL{\LBLcontents}{contents}[\ThumbIconContents]
  \DefineLBL{\LBLfigures}{frontmatter:listoffigures}[\ThumbIconFigures]
  \DefineLBL{\LBLtables}{frontmatter:listoftables}[\ThumbIconTables]
  \DefineLBL{\LBLnomen}{frontmatter:nomenclature}[\ThumbIconAbbreviations]
  \DefineLBL{\LBLpublist}{frontmatter:publications}[\ThumbIconPublications]
}

\newcommand{\makecontentspages}{%
  
  % Needed for header to not say "Contents" to the left of the TOC if page is empty
  \cleardoublepage
  \pdfbookmark[-1]{Detailed content lists}{PDFbookmark:contents}  %PDF bookmark so these frontmatter items can be folded/unfolded: invisible, no ToC entry, no new page
  \setcurrentthumbpart{contents}%
  
  % Make the bottom margin a bit smaller for content lists (these are standard values, apart from the bottom - which is usually bottom=3cm)
  \ifthenelse{\boolean{@usemovemarginsin}}{%
    \newgeometry{inner=3.3cm,outer=3.7cm,top=3cm,bottom=2.5cm,marginparwidth=2.5cm}
  }{%
    \newgeometry{inner=4cm,outer=3cm,top=3cm,bottom=2.5cm,marginparwidth=2.5cm}
  }
  
  % Make sure to show thumb-indexes if they are used, and make it link to the contents label
  \thumbindexfancystyle
  \def\RomanPartManual{\hyperref[contents]{\textcolor{\blobcolor}{{\large$\displaystyle\oint$}}}}%
  
  % Put text in front of the contents pages from the user-set text pieces
  \addtocontents{toc}{\INPUTBeforeToCText}                                         %input text before the table of contents
  \addtocontents{lof}{\INPUTBeforeLoFText}        %input text before the list of figures
  \addtocontents{lot}{\INPUTBeforeLoTText}         %input text before the list of tables
  \renewcommand\nompreamble{\INPUTBeforeLoAText}   %input text before the list of abbreviations
  
  % Set names of contents sections
  \ifthenelse{\boolean{@english}}{%   %English
    \def\ToCname{Contents}%
    \def\LoFname{List of figures}
    \def\LoTname{List of tables}
    \def\LoAname{List of abbreviations}}{}
  \ifthenelse{\boolean{@danish}}{%    %Danish
    \def\ToCname{Indhold}%
    \def\LoFname{Figurer}
    \def\LoTname{Tabeller}
    \def\LoAname{Forkortelser}}{}
  
  % Create the contents pages
  \ifthenelse{\boolean{@papersave}}{%
    \begingroup    
    \smaller
    \newgeometry{inner=2cm,outer=1.5cm,top=2cm,bottom=2cm}
    \let\clearpage\relax
    \let\cleardoublepage\relax
    \setlength\columnsep{20pt}
    \begin{multicols}{2}}{}
  
  \ifthenelse{ \equal{\frontsintoc}{inToC} }{\addtocontents{toc}{\protect\vspace{10pt}}}{}          %a little extra spacing if these sections should be in the ToC
  \phantomsection                                                                                   %needed for PDF bookmarks to point the right place
  \markboth{\contentsname}{\contentsname}                                                           %make sure that header fields are correct for the ToC
  \ifthenelse{ \equal{\frontsintoc}{inToC} }{\addcontentsline{toc}{frontmatterthing}{\ToCname}}{}   %ToC in ToC
  \setChapterThumbs{\LBLcontents/main, \LBLfigures/, \LBLtables/, \LBLnomen/, \LBLpublist/}
  \tableofcontents                                                                                  %input table of contents (ToC)
  %
  \cleardoublepage                                                                                  %needed for header to be right on the page before this
  \phantomsection                                                                                   %needed for PDF bookmarks to point the right place
  \label{frontmatter:listoffigures}
  \markboth{\LoFname}{\LoFname}                                                                     %make sure that header fields are correct for the LoF
  \ifthenelse{ \equal{\frontsintoc}{inToC} }{\addcontentsline{toc}{frontmatterthing}{\LoFname}}{}   %LoF in ToC
  \setChapterThumbsNoClearpage{\LBLcontents/, \LBLfigures/main, \LBLtables/, \LBLnomen/, \LBLpublist/}
  %\listoffigures                                                                                    %input list of figures (LoF)
  { \let\clearpage\relax      % neutralise the \clearpage inside \listoffigures, to allow the label to appear in the right location
    \listoffigures
  }
  %
  \cleardoublepage                                                                                  %needed for header to be right on the page before this
  \phantomsection                                                                                   %needed for PDF bookmarks to point the right place
  \label{frontmatter:listoftables}
  \markboth{\LoTname}{\LoTname}                                                                     %make sure that header fields are correct for the LoT
  \ifthenelse{ \equal{\frontsintoc}{inToC} }{\addcontentsline{toc}{frontmatterthing}{\LoTname}}{}   %LoT in ToC
  \setChapterThumbsNoClearpage{\LBLcontents/, \LBLfigures/, \LBLtables/main, \LBLnomen/, \LBLpublist/}
  %\listoftables                                                                                     %input list of tables (LoT)
  { \let\clearpage\relax      % neutralise the \clearpage inside \listoftables, to allow the label to appear in the right location
    \listoftables
  }
  %
  \cleardoublepage                                                                                  %needed for header to be right on the page before this
  \phantomsection                                                                                   %needed for PDF bookmarks to point the right place
  \label{frontmatter:nomenclature}
  \markboth{\nomname}{\nomname}                                                                     %make sure that header fields are correct for the LoA
  \ifthenelse{ \equal{\frontsintoc}{inToC} }{\addcontentsline{toc}{frontmatterthing}{\LoAname}}{}   %LoA in ToC
  \setChapterThumbsNoClearpage{\LBLcontents/, \LBLfigures/, \LBLtables/, \LBLnomen/main, \LBLpublist/}
  %\printnomenclature[1.4cm]                                                                         %input list of abbreviations (LoA)
  { \let\clearpage\relax      % neutralise the \clearpage inside \printnomenclature, to allow the label to appear in the right location
    \printnomenclature[1.4cm]
  }
  
  \ifthenelse{\boolean{@papersave}}{%
    \end{multicols}
    \endgroup}{}
  
  \restoregeometry  %go back to the normal margin again after this
}


% ======================================================================================================================================================
% Function to create list of publications that the thesis is based on.
% 
% Example:  \makepublicationoverview{filename}

\newcommand{\makepublicationoverview}[1]{%
  
  % Set names of contents sections
  \ifthenelse{\boolean{@english}}{%   %English
    \def\LoPname{List of publications}}{}
  \ifthenelse{\boolean{@danish}}{%    %Danish
    \def\LoPname{Liste af publikationer}}{}
  
  % Make sure to show thumb-indexes if they are used
  \thumbindexfancystyle
  
  % Create this content page just like the other content pages
  \ifthenelse{\boolean{@papersave}}{%
    \begingroup    
    \smaller
    \newgeometry{inner=2cm,outer=1.5cm,top=2cm,bottom=2cm}
    \let\clearpage\relax
    \let\cleardoublepage\relax
    \setlength\columnsep{20pt}
    \begin{multicols}{2}}{}

  % Start up the list as an un-numbered chapter
  \setChapterThumbs{\LBLcontents/, \LBLfigures/, \LBLtables/, \LBLnomen/, \LBLpublist/main}
  \chapter*{\LoPname}
  \phantomsection %needed for PDF bookmarks to point the right place
  \label{frontmatter:publications}
  \markboth{\LoPname}{\LoPname}   %make sure that header fields are correct
  \ifthenelse{ \equal{\frontsintoc}{inToC} }{\addcontentsline{toc}{frontmatterthing}{\LoPname}}
  
  % Input text from an external file
  \INPUTBeforePubText  
  \input{#1}
  \cleardoublepage
  
  \ifthenelse{\boolean{@papersave}}{%
    \end{multicols}
    \endgroup}{}
}


% ======================================================================================================================================================
% Function to create the Preface.
% 
% Example:  \makepreface{preface_filename}

\newcommand{\makepreface}[1]{%
  \setcurrentthumbpart{preface}%
  
  % Make sure to show thumb-indexes if they are used, and make sure that they link to the preface
  \thumbindexfancystyle
  \def\RomanPartManual{\hyperref[preface]{\textcolor{\blobcolor}{{\large$\displaystyle\oint$}}}}%
  
  \pdfbookmark[-1]{Preface and abstracts}{PDFbookmark:prefaceandabstracts}  %PDF bookmark so these frontmatter items can be folded/unfolded: invisible, no ToC entry, no new page
  
  % Start up the preface as an un-numbered chapter
  \chapter*{Preface}
  \addtocounter{thumblinenumber}{1}
  %\typeouttolog{thumblinenumber increased at the Preface}
  \phantomsection %needed for PDF bookmarks to point the right place
  \label{preface}
  \markboth{Preface}{Preface}   %make sure that header fields are correct
  \ifthenelse{ \equal{\frontsintoc}{inToC} }{%
    \addtocontents{toc}{\vskip11pt}%  %adding a bit of spacing before the Preface in the ToC, to separate these sections from the lists of contents
    \addcontentsline{toc}{frontmatterthing}{Preface}%
  }
  
  % Input text from an external file
  \input{#1}
}


% ======================================================================================================================================================
% Function to create the Abstract section (UK version).
% 
% Example:  \makeabstractUK{filename}

\newcommand{\makeabstractUK}[1]{%

  % Start up the abstract as an un-numbered chapter
  \chapter*{Abstract}
  \phantomsection %needed for PDF bookmarks to point the right place
  \label{abstractUK}
  \markboth{Abstract}{Abstract}   %make sure that header fields are correct
  \ifthenelse{ \equal{\frontsintoc}{inToC} }{\addcontentsline{toc}{frontmatterthing}{Abstract}}
  
  % Input text from an external file
  \input{#1}
}


% ======================================================================================================================================================
% Function to create the Abstract section (DK version).
% 
% Example:  \makeabstractDK{filename}

\newcommand{\makeabstractDK}[1]{%

  % Start up the abstract as an un-numbered chapter
  \chapter*{Resum\'e}
  \phantomsection %needed for PDF bookmarks to point the right place
  \label{abstractDK}
  \markboth{Resum\'e}{Resum\'e}   %make sure that header fields are correct
  \ifthenelse{ \equal{\frontsintoc}{inToC} }{\addcontentsline{toc}{frontmatterthing}{Resum\'e (Danish abstract)}}
  
  % Input text from an external file
  \input{#1}
}


% ======================================================================================================================================================
% Function to create the pages with bibliography.
%
% The input is the name of the bibliography, e.g. ref.bib, without the extension. This assumes that the bibliography file actually HAS the extension
% .bib, which is manually added for biblatex in this definition!
% 
% The function requires that \INPUTBeforeBibText and \INPUTbibliographyfilename are set.
%
% Example:  \makebibpages

% define faIcons to use for both the makebibpages and the semi-automated margin citations
\def\faIconFORreport{paste}
\def\faIconFORthesis{graduation-cap}
\def\faIconFORbook{book}
\def\faIconFORarticle{file-contract}
\def\faIconFORlookuptable{database}
\def\faIconFORwebsite{globe}
\def\faIconFORsoftware{code}
\def\faIconFORmanual{clipboard}
\def\faIconFORperscomm{comments}
\def\faIconFORother{university}

% Thumb index toggles for the individual sub bibliographies
\newcommand{\DeclareBibThumb}[3]{%
  % #1 = base name
  % #2 = thumbindex yes/no
  % #3 = newpage yes/no
  \newtoggle{#1ThumbIndex}
  \newtoggle{#1ThumbIndexNewpage}
  \csname toggle#2\endcsname{#1ThumbIndex}
  \csname toggle#3\endcsname{#1ThumbIndexNewpage}
}

\newcommand{\makebibpages}{%
  
  \bibsetup{
    % Make penalties for linebreaks less, so things won't run into the margins as often and give overfull hbox warnings
    %\setcounter{abbrvpenalty}{0}     %penalty for linebreaking (e.g.) et al 
    %\setcounter{highnamepenalty}{0}  %penalty for linebreaking something in names(?)
    %\setcounter{lownamepenalty}{0}   %penalty for linebreaking something in names(?) 
  }
  
  % Make sure that any possible hangers are taken care of
  \cleardoublepage
  
  % Make sure to show thumb-indexes if they are used
  \thumbindexfancystyle
  \def\RomanPartManual{\hyperref[bibliography]{\textcolor{\blobcolor}{{\large$\displaystyle\oint$}}}}%
  \addtocounter{thumblinenumber}{1}%
  %\typeouttolog{thumblinenumber increased at the Bibliography}
  
  % Put text in front of the bibliography
  \ifthenelse{\boolean{@natbib}}{%
    \renewcommand\bibpreamble{\INPUTBeforeBibText}
  }{
    %\ifthenelse{\boolean{@biblatex}}{%
      %\defbibnote{prenote}{\INPUTBeforeBibText}  %is input manually instead
    %}{}
  }
  
  % Define the bibliography name
  \ifthenelse{\boolean{@english}}{\def\BibliographyName{Bibliography}}{}  %English
  \ifthenelse{\boolean{@danish}}{\def\BibliographyName{Litteratur}}{}     %Danish
    
  % Include it in the table of contents as a part
  \phantomsection %needed for PDF bookmarks to point the right place
  \addcontentsline{toc}{part}{\BibliographyName}
  \markboth{\BibliographyName}{\BibliographyName}
  
  % If using papersave layout, make the font smaller in the bibliography
  \ifthenelse{\boolean{@usePapersaveLayout}}{\renewcommand*{\bibfont}{\small}}{}

  % If using biblatex, separate into sections for different keywords
  \ifthenelse{\boolean{@biblatex}}{%
    % Startup the chapter thumbs (NOTE THAT THIS IS ALL VERY MANUAL!)
    \DefineLBL{\LBLa}{bib:reportsandtheses}[\faIcon{\faIconFORthesis}]
    \DefineLBL{\LBLb}{bib:books}[\faIcon{\faIconFORbook}]
    \DefineLBL{\LBLc}{bib:articles}[\faIcon{\faIconFORarticle}]
    \DefineLBL{\LBLd}{bib:lookuptables}[\faIcon{\faIconFORlookuptable}]
    \DefineLBL{\LBLe}{bib:websites}[\faIcon{\faIconFORwebsite}]
    \DefineLBL{\LBLf}{bib:software}[\faIcon{\faIconFORsoftware}]
    \DefineLBL{\LBLg}{bib:manuals}[\faIcon{\faIconFORmanual}]
    \DefineLBL{\LBLh}{bib:other}[\faIcon{\faIconFORother}]
    \setChapterThumbs{\LBLa/, \LBLb/, \LBLc/, \LBLd/, \LBLe/, \LBLf/, \LBLg/, \LBLh/}
    % Problem that I have not solved yet: If a section bibliography (other than the very first one) below starts on a new page, the chapter thumbs will actually show for that 
    % section on the page before, since the \setChapterThumbsNoClearpage{} macro is run before the section title is set. I haven't been able to find a way to place the macro
    % after the title, but before the list of bibliographies (for example, using prenote in \printbibliography gives a ton of errors), so for now I'm just living with it...
    % Ideally, the \setChapterThumbsNoClearpage call should only run on the page that the header is ACTUALLY set on... :(
    
    %\addbibresource{#1.bib} %has to be in the preamble!!!
    \thumbcountingfalse  %suppress \chapter* inside \printbibheading from counting
    \printbibheading[title={\BibliographyName},heading=bibliography] %,heading=bibnumbered,bibintoc,bibliography
    \thumbcountingtrue   %go back to counting automatically again after this (probably not needed, since the bibliography is the very last thing, but still)
    \noindent\INPUTBeforeBibText\par 
    
    % loop over the entries of \showbibliographysections{elem1,elem2,...}
    %   for each element of loop, take the input from the corresponding \definebibliographysection{elem}{title}{key} using title={title},keyword={key}
    %   or \definebibliographysectionremains{elem}{title}{key1,key2,...} using title={title},notkeyword={key1},notkeyword={key2},...
    %   use heading=subbibliography for unnumbered sections, heading=subbibnumbered for numbered ones, heading=subbibintoc for unnumbered sections that are shown in ToC
    \phantomsection %needed for PDF bookmarks to point the right place
    \ifthenelse{\boolean{@showsubbibsintoc}}{\addtocontents{toc}{\protect\vspace{8pt}}}{}
    
    \def\TypeTitle{Reports and theses}  \def\TypeLabel{bib:reportsandtheses}
    %\setChapterThumbsNoClearpage{\LBLa/main, \LBLb/, \LBLc/, \LBLd/, \LBLe/, \LBLf/, \LBLg/, \LBLh/}
    \setChapterThumbsControlled{BibReports}{\LBLa/main, \LBLb/, \LBLc/, \LBLd/, \LBLe/, \LBLf/, \LBLg/, \LBLh/}
    \incchapcount  % count this bibliography section manually
    \def\TypeIcon{\scalebox{0.75}{\color{figurecolor1}\faIcon{\faIconFORreport}\hspace{0.3em}\faIcon{\faIconFORthesis}}}
    \phantomsection %needed for PDF bookmarks to point the right place
    \ifthenelse{\boolean{@showsubbibsintoc}}{
        \addcontentsline{toc}{backmatterthing}{%
            \TypeTitle \texorpdfstring{\hspace{0.5em} \raisebox{0.17ex}{\TypeIcon}}{}
        }
    }{}
    \defbibfilter{reportorthesis}{keyword=master_report or keyword=master_thesis}
    \printbibliography[heading=subbibliography,label={\TypeLabel},title={\TypeTitle \texorpdfstring{\hspace{0.5em} \raisebox{0.15ex}{\TypeIcon}}{}},
        prenote={},
        postnote={},
        filter=reportorthesis]
    
    \def\TypeTitle{Books and book chapters}  \def\TypeLabel{bib:books}
    %\setChapterThumbsNoClearpage{\LBLa/, \LBLb/main, \LBLc/, \LBLd/, \LBLe/, \LBLf/, \LBLg/, \LBLh/}
    \setChapterThumbsControlled{BibBooks}{\LBLa/, \LBLb/main, \LBLc/, \LBLd/, \LBLe/, \LBLf/, \LBLg/, \LBLh/}
    \incchapcount  % count this bibliography section manually
    \def\TypeIcon{\scalebox{0.75}{\color{figurecolor1}\faIcon{\faIconFORbook}}}
    \phantomsection %needed for PDF bookmarks to point the right place
    \ifthenelse{\boolean{@showsubbibsintoc}}{
        \addcontentsline{toc}{backmatterthing}{%
            \TypeTitle \texorpdfstring{\hspace{0.5em} \raisebox{0.17ex}{\TypeIcon}}{}
        }
    }{}
    \printbibliography[heading=subbibliography,label={\TypeLabel},title={\TypeTitle \texorpdfstring{\hspace{0.5em} \raisebox{0.15ex}{\TypeIcon}}{}},
        prenote={},
        postnote={},
        keyword={master_book}]
    
    \def\TypeTitle{Articles}  \def\TypeLabel{bib:articles}
    %\setChapterThumbsNoClearpage{\LBLa/, \LBLb/, \LBLc/main, \LBLd/, \LBLe/, \LBLf/, \LBLg/, \LBLh/}
    \setChapterThumbsControlled{BibArticles}{\LBLa/, \LBLb/, \LBLc/main, \LBLd/, \LBLe/, \LBLf/, \LBLg/, \LBLh/}
    \incchapcount  % count this bibliography section manually
    \def\TypeIcon{\scalebox{0.75}{\color{figurecolor1}\faIcon{\faIconFORarticle}}}
    \phantomsection %needed for PDF bookmarks to point the right place
    \ifthenelse{\boolean{@showsubbibsintoc}}{
        \addcontentsline{toc}{backmatterthing}{%
            \TypeTitle \texorpdfstring{\hspace{0.5em} \raisebox{0.17ex}{\TypeIcon}}{}
        }
    }{}
    \printbibliography[heading=subbibliography,label={\TypeLabel},title={\TypeTitle \texorpdfstring{\hspace{0.5em} \raisebox{0.15ex}{\TypeIcon}}{}},
        prenote={},
        postnote={},
        notkeyword={master_personalcomm},notkeyword={master_thesis},notkeyword={master_book},
        notkeyword={master_website},notkeyword={master_lookuptables},notkeyword={master_report},
        notkeyword={master_software},notkeyword={master_other},notkeyword={master_manual}]
    
    \def\TypeTitle{Lookup tables and databases}  \def\TypeLabel{bib:lookuptables}
    %\setChapterThumbsNoClearpage{\LBLa/, \LBLb/, \LBLc/, \LBLd/main, \LBLe/, \LBLf/, \LBLg/, \LBLh/}[break the page here]
    \setChapterThumbsControlled{BibTables}{\LBLa/, \LBLb/, \LBLc/, \LBLd/main, \LBLe/, \LBLf/, \LBLg/, \LBLh/}
    \incchapcount  % count this bibliography section manually
    \def\TypeIcon{\scalebox{0.75}{\color{figurecolor1}\faIcon{\faIconFORlookuptable}}}
    \phantomsection %needed for PDF bookmarks to point the right place
    \ifthenelse{\boolean{@showsubbibsintoc}}{
        \addcontentsline{toc}{backmatterthing}{%
            \TypeTitle \texorpdfstring{\hspace{0.5em} \raisebox{0.17ex}{\TypeIcon}}{}
        }
    }{}
    \printbibliography[heading=subbibliography,label={\TypeLabel},title={\TypeTitle \texorpdfstring{\hspace{0.5em} \raisebox{0.15ex}{\TypeIcon}}{}},
        prenote={},
        postnote={},
        keyword={master_lookuptables}]
    
    \def\TypeTitle{Websites}  \def\TypeLabel{bib:websites}
    %\setChapterThumbsNoClearpage{\LBLa/, \LBLb/, \LBLc/, \LBLd/, \LBLe/main, \LBLf/, \LBLg/, \LBLh/}
    \setChapterThumbsControlled{BibWebsites}{\LBLa/, \LBLb/, \LBLc/, \LBLd/, \LBLe/main, \LBLf/, \LBLg/, \LBLh/}
    \incchapcount  % count this bibliography section manually
    \def\TypeIcon{\scalebox{0.75}{\color{figurecolor1}\faIcon{\faIconFORwebsite}}}
    \phantomsection %needed for PDF bookmarks to point the right place
    \ifthenelse{\boolean{@showsubbibsintoc}}{
        \addcontentsline{toc}{backmatterthing}{%
            \TypeTitle \texorpdfstring{\hspace{0.5em} \raisebox{0.17ex}{\TypeIcon}}{}
        }
    }{}
    \printbibliography[heading=subbibliography,label={\TypeLabel},title={\TypeTitle \texorpdfstring{\hspace{0.5em} \raisebox{0.15ex}{\TypeIcon}}{}},
        prenote={},
        postnote={},
        keyword={master_website}]
    
    \def\TypeTitle{Software}  \def\TypeLabel{bib:software}
    %\setChapterThumbsNoClearpage{\LBLa/, \LBLb/, \LBLc/, \LBLd/, \LBLe/, \LBLf/main, \LBLg/, \LBLh/}[break the page here]
    \setChapterThumbsControlled{BibSoftware}{\LBLa/, \LBLb/, \LBLc/, \LBLd/, \LBLe/, \LBLf/main, \LBLg/, \LBLh/}
    \incchapcount  % count this bibliography section manually
    \def\TypeIcon{\scalebox{0.75}{\color{figurecolor1}\faIcon{\faIconFORsoftware}}}
    \phantomsection %needed for PDF bookmarks to point the right place
    \ifthenelse{\boolean{@showsubbibsintoc}}{
        \addcontentsline{toc}{backmatterthing}{%
            \TypeTitle \texorpdfstring{\hspace{0.5em} \raisebox{0.17ex}{\TypeIcon}}{}
        }
    }{}
    \printbibliography[heading=subbibliography,label={\TypeLabel},title={\TypeTitle \texorpdfstring{\hspace{0.5em} \raisebox{0.15ex}{\TypeIcon}}{}},
        prenote={},
        postnote={},
        keyword={master_software}]
    
    \def\TypeTitle{Manuals}  \def\TypeLabel{bib:manuals}
    %\setChapterThumbsNoClearpage{\LBLa/, \LBLb/, \LBLc/, \LBLd/, \LBLe/, \LBLf/, \LBLg/main, \LBLh/}
    \setChapterThumbsControlled{BibManuals}{\LBLa/, \LBLb/, \LBLc/, \LBLd/, \LBLe/, \LBLf/, \LBLg/main, \LBLh/}
    \incchapcount  % count this bibliography section manually
    \def\TypeIcon{\scalebox{0.75}{\color{figurecolor1}\faIcon{\faIconFORmanual}}}
    \phantomsection %needed for PDF bookmarks to point the right place
    \ifthenelse{\boolean{@showsubbibsintoc}}{
        \addcontentsline{toc}{backmatterthing}{%
            \TypeTitle \texorpdfstring{\hspace{0.5em} \raisebox{0.17ex}{\TypeIcon}}{}
        }
    }{}
    \printbibliography[heading=subbibliography,label={\TypeLabel},title={\TypeTitle \texorpdfstring{\hspace{0.5em} \raisebox{0.15ex}{\TypeIcon}}{}},
        prenote={},
        postnote={},
        keyword={master_manual}]
    
    \def\TypeTitle{Other}  \def\TypeLabel{bib:other}
    %\setChapterThumbsNoClearpage{\LBLa/, \LBLb/, \LBLc/, \LBLd/, \LBLe/, \LBLf/, \LBLg/, \LBLh/main}
    \setChapterThumbsControlled{BibOther}{\LBLa/, \LBLb/, \LBLc/, \LBLd/, \LBLe/, \LBLf/, \LBLg/, \LBLh/main}
    \incchapcount  % count this bibliography section manually
    \def\TypeIcon{\scalebox{0.75}{\color{figurecolor1}\faIcon{\faIconFORperscomm}\hspace{0.3em}\faIcon{\faIconFORother}}}
    \phantomsection %needed for PDF bookmarks to point the right place
    \ifthenelse{\boolean{@showsubbibsintoc}}{
        \addcontentsline{toc}{backmatterthing}{%
            \TypeTitle \texorpdfstring{\hspace{0.5em} \raisebox{0.17ex}{\TypeIcon}}{}
        }
    }{}
    \defbibfilter{perscommorother}{keyword=master_personalcomm or keyword=master_other}
    \printbibliography[heading=subbibliography,label={\TypeLabel},title={\TypeTitle \texorpdfstring{\hspace{0.5em} \raisebox{0.15ex}{\TypeIcon}}{}},
        prenote={},
        postnote={},
        filter=perscommorother]
    
    
  }{% If using natbib, simply print the bibliography
    \ifthenelse{\boolean{@natbib}}{%
      \bibliography{\INPUTbibliographyfilename}
    }{}
  }
}


% ======================================================================================================================================================
% Function to start the backmatter in a correct way.
% 
% Example:  \backmatters

\def\backmatters{%
  \setcurrentthumbpart{bibliography}%
  \backmatter%              %standard LaTeX backmatter
  \boldPDFchaptersfalse%    %make sure that sections in here are not bold in PDF bookmarks (they are wrongly seen as level 0 after the bibliography header is seen as a part)
  \setcounter{page}{1}%     %add on top to start from page nr. 1 again
  \pagenumbering{Roman}%    %and change numbering to upper-case Roman numerals
  %\normalfancystylecolored% %this is used in the headers, to color the page numbers in frontmatter and backmatter
  \thumbindexfancystyle
}


% ======================================================================================================================================================
% Function to start the appendixes in a correct way.
% 
% Example:  \appendixes

\newcommand{\appendixes}{%
  \pdfbookmark[-2]{Backmatter}{PDFbookmark:backmatter}  %PDF bookmark so items can be folded/unfolded: invisible, no ToC entry, no new page
  
  % Make sure that any possible hangers are taken care of
  \cleardoublepage
  \setcurrentthumbpart{thumbref:appendixes}%
  
  % Initialize the standard appendix properties
  \appendix
    
  % Add "Appendixes" heading to LoF and LoT
  \addtocontents{lof}{\protect\contentsline{part}{Appendixes}{\pagerefNoHighlight{appendixes}}{appendixes}}  
  \addtocontents{lot}{\protect\contentsline{part}{Appendixes}{\pagerefNoHighlight{appendixes}}{appendixes}}
  
  % Make sure that the page numbering is reset and uses roman numerals
  %\setcounter{page}{1}
  %\pagenumbering{roman}
  %\renewcommand{\thepage}{\roman{page}}
  %\renewcommand{\thepage}{A\arabic{page}}
  
  % Make sure that the chapter numbering is reset and uses letters
  \setcounter{chapter}{0}
  \renewcommand{\thechapter}{\Alph{chapter}}
  
  % Make the unnumbered part page of the appendix start look like the others
  \renewcommand{\thepart}{}
  %\renewcommand{\middlePartBox}{\vspace{27mm}} %these values were used when using grey boxes instead of picture backgrounds
  %\renewcommand{\afterPartBox}{\vspace{-87mm}}
  \renewcommand{\middlePartBox}{\vspace{10mm}}
  \renewcommand{\afterPartBox}{\vspace{-67mm}}
  
  % Define the appendix name
  \ifthenelse{\boolean{@english}}{\def\AppendixesName{Appendixes}}{}  %English
  \ifthenelse{\boolean{@danish}}{\def\AppendixesName{Appendikser}}{}     %Danish

  % Start the appendixes
  \phantomsection
  \partwrapperappendixes{%
    \label{thumbref:appendixes}%
    \AppendixesName%
    \label{appendixes}}[thumbref:appendixes]
  
  % Make sure to hide thumb-indexes if they are used
  %\appendixnormalfancystyle    
  
  % Make sure to show thumb-indexes if they are used
  \appendixthumbindexfancystyle
}


% ======================================================================================================================================================
% Function to start the included publications in a correct way.
% 
% Example:  \publicationmatters

\newcommand{\publicationmatters}{%
  
  % Make sure that any possible hangers are taken care of
  \cleardoublepage
  \setcurrentthumbpart{thumbref:publications}%
  
  % Make sure that the page numbering is reset and uses roman numerals
  %\setcounter{page}{1}
  %\pagenumbering{roman}
  %\renewcommand{\thepage}{\roman{page}}
  %\renewcommand{\thepage}{A\arabic{page}}
  
  % Make sure that the chapter numbering is reset and uses upper case roman numerals
  \setcounter{chapter}{0}
  \renewcommand{\thechapter}{\Roman{chapter}}
  
  % Make the unnumbered part page of the part start look like the others
  \renewcommand{\thepart}{}
  %\renewcommand{\middlePartBox}{\vspace{27mm}} %these values were used when using grey boxes instead of picture backgrounds
  %\renewcommand{\afterPartBox}{\vspace{-87mm}}
  \renewcommand{\middlePartBox}{\vspace{10mm}}
  \renewcommand{\afterPartBox}{\vspace{-67mm}}
  
  % Define the appendix name
  \ifthenelse{\boolean{@english}}{\def\PubListName{Publications}}{}  %English
  \ifthenelse{\boolean{@danish}}{\def\PubListName{Publiceringer}}{}  %Danish

  % Start the appendixes
  \phantomsection
  \partwrapperappendixes{%
    \label{thumbref:publications}%
    \PubListName%
    \label{publications}}[thumbref:publications]
  
  % Make sure to hide thumb-indexes if they are used
  %\appendixnormalfancystyle     
  
  % Make sure to show thumb-indexes if they are used
  \appendixthumbindexfancystyle
}

\newcommand{\publicationincludesinitialize}{%
  \phantomsection %needed for PDF bookmarks to point the right place
  \addtocontents{toc}{\protect\vspace{8pt}}
}



% ======================================================================================================================================================
% Defining KU logo grid lines to put in the background of the thumb overview pages, part pages, and quote pages behind part pages

% Define the colors to use
\def\KUGridLineColor{Black!9!White}     %figurecolor1light!20!White
\def\KUGridFillColorOne{Black!2!White}  %figurecolor1light!7!White
\def\KUGridFillColorTwo{Black!1!White}  %figurecolor1light!9!White

% Define the actual grids, in two different versions   \KUlinesPSTricksVersion{psset commands}{circle 1 options}{circle 2 options}{circle 3 options}
\newcommand{\KUlinesPSTricksVersion}[4]{%
  \rput(-8.725,1.888){%
    \psset{linewidth=1.5pt,linecolor=\KUGridLineColor,#1}
    \pscircle[#2](8.73,4.4){5.09}                                    %smaller circle with center on triangle edge
    \pscircle[#3](2.54,-3.03){2.4}                                   %smaller circle with center on triangle edge
    \pscircle[#4](8.73,-8.18){1.27}                                  %smaller circle with center on triangle edge
    \psline(8.73,4.4)(2.54,-3.03)(8.73,-8.18)(8.73,4.4)(2.54,-3.03)  %triangle
    \pscircle(8.725,-1.888){6.33}                                    %circumcircle of the triangle (should be radius 6.29 according to the math, but that looks wrong)
  }
}
\def\KUlinesPSTricksVersionOne{\KUlinesPSTricksVersion{unit=11mm}{fillstyle=solid,fillcolor=\KUGridFillColorTwo}{}{fillstyle=solid,fillcolor=\KUGridFillColorOne}}%
\def\KUlinesPSTricksVersionTwo{\KUlinesPSTricksVersion{unit=11mm}{}{fillstyle=solid,fillcolor=\KUGridFillColorTwo}{}}%

% Creating mirrored versions of both of them, for odd pages
\def\KUlinesPSTricksVersionOneMirrored{\psscalebox{-1 1}{\KUlinesPSTricksVersionOne}}
\def\KUlinesPSTricksVersionTwoMirrored{\psscalebox{-1 1}{\KUlinesPSTricksVersionTwo}}

% Define rotations and locations for placements of the patterns
\def\KUlinesRotation{110}
\def\KUlinesX{1.5cm}
\def\KUlinesY{-13cm}
\def\KUlinesRotationTwo{65}
\def\KUlinesXTwo{7.5cm}
\def\KUlinesYTwo{16cm}

% Defining background graphics based on the KU logo grid, to put on the base of Part and quote pages - the logo lines are defined further up, at the thumb index pages
\newcommand{\AddPartKUlinesToBackground}{%
  \AddToShipoutPictureBG*{%
    \begin{pspicture}(-0.5\paperwidth,-0.5\paperheight)(0.5\paperwidth,0.5\paperheight)
      \rput{\KUlinesRotation}(\KUlinesX,\KUlinesY){\KUlinesPSTricksVersionOneMirrored}%
      \rput{-\KUlinesRotationTwo}(-\KUlinesXTwo,\KUlinesYTwo){\KUlinesPSTricksVersionTwoMirrored}%
    \end{pspicture}
  }%
}
\newcommand{\AddPartKUlinesToBackgroundBackside}{%
  \AddToShipoutPictureBG*{%
    \begin{pspicture}(-0.5\paperwidth,-0.5\paperheight)(0.5\paperwidth,0.5\paperheight)
      \rput{-\KUlinesRotation}(-\KUlinesX,\KUlinesY){\KUlinesPSTricksVersionOne}%
      \rput{\KUlinesRotationTwo}(\KUlinesXTwo,\KUlinesYTwo){\KUlinesPSTricksVersionTwo}%
    \end{pspicture}%
  }%
}



% ======================================================================================================================================================
% Functions to play around with thumb indexes and define the header and footer fields in a good way, to be used kind of automatically. The \overviewR
% and \overviewL commands need to be defined by the user, for the specific parts of the thesis that is actually there!
% 
% This is partly based on code from section 21 in the fancyhdr documentation.

% To create the actual markers in the sides of the pages
\setlength{\unitlength}{15mm}

% Standard blob used for the thumb indexes, both directly on the thumb index overview page, and for the subcommands for each page, defined after this
\newcommand{\blobcolor}{KUcolor!30!White}
\newcommand{\blobcolorlight}{KUcolor!10!White}
\newcommand{\blob}{\color{\blobcolor}\rule[-.2\unitlength]{2.5\unitlength}{.6\unitlength}}
\newcommand{\chapblob}{\raisebox{-0.2\unitlength}{\pscircle[fillstyle=solid,linecolor=\blobcolorlight,fillcolor=\blobcolorlight](0,0){0.15\unitlength}}}
\newcommand{\chapblobdark}{\raisebox{-0.2\unitlength}{\pscircle[fillstyle=solid,linecolor=\blobcolor,fillcolor=\blobcolor](0,0){0.15\unitlength}}}
\newcommand{\chapbloboverlap}{\raisebox{-0.2\unitlength}{\pscircle[fillstyle=solid,linecolor=\blobcolor,fillcolor=\blobcolorlight!50!\blobcolor](0,0){0.22\unitlength}}}  %used on thumbindexpages to illustrate how many chapters are in the parts

% Counter used throughout the document to decide the height of the current thumb line in the margin
\newcounter{thumblinenumber}  %start the counter for Parts
\newcounter{thumblinenumberCHAP}  %start the counter for Chapters (sub-blobs)
%\addtocounter{thumblinenumber}{1}  %this is how to increase the counter
\def\Initialthumblinenumber{2} %can be changed to move everything up or down to some degree
\setcounter{thumblinenumber}{\Initialthumblinenumber}  %initial value of the counter 
\setcounter{thumblinenumberCHAP}{1}  %initial value of the counter
%\typeouttolog{thumblinenumber increased at the beginning}  %optional output to the logfile that the counter has been increased (just used for debugging)

% Content will be printed on the thumbindex, and should be empty unless we are inside standard Part sections of the thesis (where it will be the Part number)
\def\RomanPartManual{}

% Decide the angle shown for part numbers on the thumb indexes
\def\thumbPartNumberAngle{0}

\ifthenelse{\boolean{@usethumbindexes} \AND \NOT\boolean{@draft}}{
  % If thumb indexes are wanted, define the blobs going on each page here              
  
  % For Parts (the main blobs)
  \newcommand{\lblob}{%
    % First, the actual blob on the left margin
    \begin{picture}(0,0)  \put(-4.167,-\value{thumblinenumber}){\blob}  \end{picture}%
    % Then, place the \RomanPartManual (sometimes empty) value on top
    \begin{picture}(0,0)  \put(-1.877,-\value{thumblinenumber}){\psset{unit=1mm}\begin{pspicture}(-1,-1)(1,1) \rput{\thumbPartNumberAngle}(0,0.5){{\small{\sffamily\bfseries\RomanPartManual}}} \end{pspicture}}  \end{picture}%
  }
  \newcommand{\rblob}{%
    % First, the actual blob on the right margin
    \begin{picture}(0,0)  \put( 1.66,-\value{thumblinenumber}){\blob}  \end{picture}%
    % Then, place the \RomanPartManual (sometimes empty) value on top
    \begin{picture}(0,0)  \put( 1.73,-\value{thumblinenumber}){\psset{unit=1mm}\begin{pspicture}(-1,-1)(1,1) \rput{\thumbPartNumberAngle}(0,0.5){{\small{\sffamily\bfseries\RomanPartManual}}} \end{pspicture}}  \end{picture}%
  }
  
  % For Chapters (sub-blobs), define \lchapblob and \rchapblob with two optional arguments:
  % 1. The content inside the blob (typically a chapter number) (default: empty)
  % 2. The style (default is \chapblob, but "main" switches to \chapblobdark)
  \NewDocumentCommand{\ONElchapblob}{ O{} O{} }{%
    % First, the blob
    \def\blobtype{\chapblob}%                            %default is \chapblob
    \IfStrEq{#2}{main}{\def\blobtype{\chapblobdark}}{}%  %if second argument is main, switch to \chapblobdark
    \begin{picture}(0,0) \put(-1.808,-\value{thumblinenumber}){\blobtype}  \end{picture}%
    % Then, the chapter number, if given
    \IfValueT{#1}{\begin{picture}(0,0)  \put(-1.808,-\value{thumblinenumber}){\psset{unit=1mm}\begin{pspicture}(-1,-1)(1,1)  \rput{0}(-1,-4){{\footnotesize{\sffamily\bfseries\color{White}#1}}}  \end{pspicture}}  \end{picture}}%
  }%
  \NewDocumentCommand{\ONErchapblob}{ O{} O{} }{%
    % First, the blob
    \def\blobtype{\chapblob}%                            %default is \chapblob
    \IfStrEq{#2}{main}{\def\blobtype{\chapblobdark}}{}%  %if second argument is main, switch to \chapblobdark
    \begin{picture}(0,0) \put( 1.8, -\value{thumblinenumber}){\blobtype}  \end{picture}%  
    % Then, the chapter number
    \IfValueT{#1}{\begin{picture}(0,0)  \put( 1.8, -\value{thumblinenumber}){\psset{unit=1mm}\begin{pspicture}(-1,-1)(1,1)  \rput{0}(-1,-4){{\footnotesize{\sffamily\bfseries\color{White}#1}}}  \end{pspicture}}  \end{picture}}%
  }%
  
  % Define \lchapblob and \rchapblob to place a list of chapter blobs
  %\NewDocumentCommand{\lchapblob}{ m }{%
  %  \foreach \num/\style [count=\i from 0] in {#1} {%
  %    \rput(0,-\dimexpr 5mm * \i){\ONElchapblob[\num][\style]}%
  %  }%
  %}
  %\NewDocumentCommand{\rchapblob}{ m }{%
  %  \foreach \num/\style [count=\i from 0] in {#1} {%
  %    \rput(0,-\dimexpr 5mm * \i){\ONErchapblob[\num][\style]}%
  %  }%
  %}
  
  % Define \SETlchapblob and \SETrchapblob to redefine \lchapblob and \rchapblob dynamically
  %   example: \SETlchapblob{12/, 7/main, /, 3/}
  \def\lchapblob{}
  \def\rchapblob{}
  \NewDocumentCommand{\SETlchapblob}{ m }{%
    \IfValueT{#1}{% If input is given
      \def\lchapblob{%
        \rput(0,-3mm){%
          \foreach \num/\style [count=\i from 0] in {#1} {%
            \rput(0,-\dimexpr 5mm * \i){\ONElchapblob[\num][\style]}%
          }%
        }%
      }%
    }% If no input is given, make \lchapblob do nothing
    \IfNoValueTF{#1}{%
      \def\lchapblob{} % Empty definition, so \lchapblob places nothing
    }{}
  }
  \NewDocumentCommand{\SETrchapblob}{ m }{%
    \IfValueT{#1}{% If input is given
      \def\rchapblob{%
        \rput(0,-3mm){%
          \foreach \num/\style [count=\i from 0] in {#1} {%
            \rput(0,-\dimexpr 5mm * \i){\ONErchapblob[\num][\style]}%
          }%
        }%
      }%
    }% If no input is given, make \lchapblob do nothing
    \IfNoValueTF{#1}{%
      \def\rchapblob{} % Empty definition, so \lchapblob places nothing
    }{}
  }
  
  % Function that the user can call to set them both
  %   example: \SETrchapblob{1/, 2/, 3/, 4/main, 5/}
  \NewDocumentCommand{\setChapterThumbsNoClearpage}{ m o }{%
    \IfNoValueF{#2}{\newpage}%
    \SETlchapblob{#1}%   
    \SETrchapblob{#1}%
  }
  % ... replaced with this one:
  \NewDocumentCommand{\setChapterThumbsControlled}{ m m }{%
    % #1 = toggle base name (e.g. BibSoftware)
    % #2 = blob argument list
    \iftoggle{#1ThumbIndex}{%
      \ifincludeonlyactive%
        % if using \includeonly, no need to do the clearpage - just keep going!
        \relax%
      \else%
        \iftoggle{#1ThumbIndexNewpage}{%
          \clearpage
        }{}%
      \fi%
      \SETlchapblob{#2}%
      \SETrchapblob{#2}%
    }{}%
  }
  \NewDocumentCommand{\setChapterThumbs}{ m }{%
    \cleardoublepage%
    \SETlchapblob{#1}%
    \SETrchapblob{#1}%
  }
  
  % Initialize the input lists to nothing, in case the user newer wants to use these
  \setChapterThumbs{}  
  
  % Function to define labels to use in the setup of the chapter thumbs (used to use \hypersetup{hidelinks}, now instead setting the color)
  % example use:
  %  \DefineLBL{\LBLa}{chap:discussion}
  %  \DefineLBL{\LBLb}{chap:conclusion}
  %  \DefineLBL{\LBLb}{publication:numberone}[I]   %shows the I in the chapter blob, but links to the label
  %  \setChapterThumbs{\LBLa/, \LBLb/main}
  \NewDocumentCommand{\DefineLBL}{m m o}{%
    \IfNoValueTF{#3}%
      %{\edef#1{{\noexpand\hypersetup{allcolors=white}\noexpand\ref{#2}}}}%            % Use \ref if no custom text
      {\edef#1{{\noexpand\hypersetup{allcolors=white}\noexpand\refNoHighlight{#2}}}}%  % Use \ref if no custom text    and don't highlight the use of this ref (if the highlightrefs flag has been set)
      {\edef#1{{\noexpand\hypersetup{allcolors=white}\noexpand\hyperref[#2]{#3}}}}% % Use custom text
  }  
  
}{
  % If thumb indexes are not wanted, simply leave those commands empty
  \def\rblob{}%
  \def\lblob{}%
  \def\rchapblob{}%
  \def\lchapblob{}%
  \NewDocumentCommand{\setChapterThumbs}{ m }{}
  \NewDocumentCommand{\setChapterThumbsNoClearpage}{ m }{}
  \NewDocumentCommand{\chapterthumbs}{ O{} O{} }{}
  \NewDocumentCommand{\DefineLBL}{m m o}{}
}


% Defining the thumb index page with a list of headers for the indexes
\newcounter{thumbline}  %start a new counter only for this overview page, used like thumblinenumber for the actual thumb marks

% Macro that places a single line of a thumbindex and description for it, containing a page reference on top of the thumb mark itself
% Use: \secname<R/L>{name of part}{label code of part}{optional extra text to come before the name}[optional number of chapter thumbs for part]
\FPeval{\BlodStartHeight}{abs(\Initialthumblinenumber-3)}
\NewDocumentCommand{\secnameR}{m m m o}{%
  % For right-hand pages
  \put(1.4,\BlodStartHeight){
    \addtocounter{thumbline}{1}%
    \put( 0.45,-\value{thumbline}){\blob}
    \put( 0.45,-\value{thumbline}){\PartTOCNumFont\makebox[7em][l]{\hyperref[#2]{\textcolor{\blobcolor}{\large$\displaystyle\oint\oint\oint\oint\oint\oint\oint\oint$}}}}
    \put(-7.40,-\value{thumbline}){\ChapHeadingFont #3}
    \put(-5.90,-\value{thumbline}){\ChapHeadingFont #1}
    \IfNoValueTF{#4}{}{ %only place chapter blobs if #4 is not empty
      \put(0,-\value{thumbline}){%
        \begin{pspicture}(0.01,0.01)%
          \rput(0,0.22){%
            \multido{\ri=1.00+0.23}{#4}{\rput(\ri,0){\chapbloboverlap}}%
          }%
        \end{pspicture}%
      }%
    }%
  }%
}
\NewDocumentCommand{\secnameL}{m m m o}{%
  % For left-hand pages
  \put(-1.13,\BlodStartHeight){
    \addtocounter{thumbline}{1}%
    \put(-3.22,-\value{thumbline}){\blob}
    \put(-2.13,-\value{thumbline}){\PartTOCNumFont\makebox[7em][r]{\hyperref[#2]{\textcolor{\blobcolor}{\large$\displaystyle\oint\oint\oint\oint\oint\oint\oint\oint$}}}}
    \put( 0.17,-\value{thumbline}){\ChapHeadingFont #3}
    \put( 1.67,-\value{thumbline}){\ChapHeadingFont #1}
    \IfNoValueTF{#4}{}{ %only place chapter blobs if #4 is not empty
      \put(0,-\value{thumbline}){%
        \begin{pspicture}(0.01,0.01)%
          \rput(-1.4,0.02){%
            \rput{180}(0,0){%rotate by 180 degrees, but otherwise place like for right-hand pages
              \multido{\ri=0.00+0.23}{#4}{\rput(\ri,0){\chapbloboverlap}}%
            }%
          }%
        \end{pspicture}%
      }%
    }%
  }%
}

% old simple version
%\NewDocumentCommand{\secnameLRprintout}{m m m o}{%
%  % To print out the input values in a simple table using the function below
%  #3&    #1&   #4&    {\ttfamily#2}\\[-1mm]
%}
% new version
\NewDocumentCommand{\secnameLRprintout}{m m m o}{%
  % To print out the input values in a simple table using the function below
  % #1=title, #2=label, #3=partprefix, #4=manually specified count
  \sanitizelabel{#2}%
  \small #4%       %manually specified count
  \space/\space
  \ifcsname savedchapcount@\thumblabelsanitized\endcsname
    \small\csname savedchapcount@\thumblabelsanitized\endcsname  %auto-counted from last compile
    \edef\thumbauto{\csname savedchapcount@\thumblabelsanitized\endcsname}%
    \IfNoValueTF{#4}{%
      % Optional argument absent entirely -- check if auto count is nonzero
      \ifthenelse{\equal{\thumbauto}{0}}{%
        % Auto count is zero too, fine, no symbol
      }{%
        \space\space{\color{Red}\ding{56}}%  %red cross: chapters counted but no manual number set
        \ClassWarningNoLine{PJRthesis}{%
          Thumb index '#1' has no manual count set, but auto count is \thumbauto.
          \ifincludeonlyactive
            NOTE: \string\includeonly\space is active, so the auto count is likely
            incomplete -- a full compile may resolve this on its own. Be aware.%
          \else
            Consider adding [\thumbauto] to this entry in \overviewEntries!%
          \fi}%
      }%
    }{%
      \ifthenelse{\isempty{#4}}{%
        % Empty manual count -- check if auto count is nonzero
        \ifthenelse{\equal{\thumbauto}{0}}{%
          % Auto count is zero too, fine, no symbol
        }{%
          \space\space{\color{Red}\ding{56}}%  %red cross: chapters counted but no manual number set
          \ClassWarningNoLine{PJRthesis}{%
            Thumb index '#1' has no manual count set, but auto count is \thumbauto.
            \ifincludeonlyactive
              NOTE: \string\includeonly\space is active, so the auto count is likely
              incomplete -- a full compile may resolve this on its own. Be aware.%
            \else
              Consider adding [\thumbauto] to this entry in \overviewEntries!%
            \fi}%
        }%
      }{%
        % Both manual and auto counts exist; compare them
        \edef\thumbmanual{#4}%
        \ifx\thumbmanual\thumbauto
          \space\space{\color{LimeGreen}\ding{52}}%  %green checkmark: counts match
        \else
          \space\space{\color{Red}\ding{56}}%        %red cross: counts differ
          \ClassWarningNoLine{PJRthesis}{%
            Thumb index mismatch in '#1': manual=\thumbmanual, auto=\thumbauto.
            \ifincludeonlyactive
              NOTE: \string\includeonly\space is active, so the auto count is likely
              incomplete -- a full compile may resolve this on its own. Be aware.%
            \else
              Did you already compile twice? If so, this should be investigated!%
            \fi}%
        \fi
      }%
    }%
  \else
    \small{?}%                            %not yet available (first compile), no symbol
  \fi&
  \footnotesize{\ttfamily#2}&
  \small #3&
  \small #1\\[-0.5mm]
}

% raise the box a little higher when using \includeonly or \excludeonly, since an extra row will be added
\def\ThumbIndexTableRaiseValue{4cm}
\AtBeginDocument{%
  \ifincludeonlyactive
    \def\ThumbIndexTableRaiseValue{5cm}
  \fi
}

% Decide whether overview table below is actually shown or not
% First condition
\ifthenelse{\boolean{@usethumbindexes}\AND\NOT\boolean{@final}}{\setboolean{@showthumbstuff}{true}}{}
% Extra override conditions
\ifthenelse{\boolean{@usethumbindexes}\AND\boolean{@showfxnotes}}{\setboolean{@showthumbstuff}{true}}{}
\ifthenelse{\boolean{@usethumbindexes}\AND\boolean{@highlightrefs}}{\setboolean{@showthumbstuff}{true}}{}

% Create a command to print out a table with the overview of all the thumbindexes, the input given to the thumbindex overview pages, and the automatically counted chapter/section numbers for comparison
\newcommand{\PlaceThumbindexOverviewSummary}[1][\ThumbIndexTableRaiseValue]{%
  \ifthenelse{\boolean{@showthumbstuff}}{%
    \AddToShipoutPictureFG*{%
    \overfullrule=0pt % <-- turn off black bars locally
    \AtPageLowerLeft{%
      \raisebox{#1}{%
        \hspace{1.3cm}%
        \vbox{%
          % An overview table with the input given to the thumbindex pages
          \footnotesize
          \rowcolors{1}{White!95!Black}{White!95!Black}
          \noindent\begin{tabularx}{18.5cm}{p{4.5cm} p{4.5cm} p{1.5cm} X}
            \rowcolor{KUcolor!30!White}
              \multicolumn{4}{c}{\small{\bfseries Input given to thumbindex overview pages}~~~~\footnotesize(this table only shows because one or more of {\ttfamily highlight/notes/draft/preprint} are active!)}\\[1mm]
            \ifincludeonlyactive
              \rowcolor{Orange!30!White}
              \multicolumn{4}{c}{\small{\color{Orange!70!Black}\ding{45}~~{\bfseries \texttt{\string\includeonly} or \texttt{\string\excludeonly} is active} -- chapter counts are incomplete. Do a full compile to properly validate counts.}}\\[1mm]
            \fi
            \midrule
              \small{\bfseries No. of chapters (manual / auto)}&
              \small{\bfseries Label}&
              \small{\bfseries Part}&
              \small{\bfseries Title}\\
            \midrule
              \overviewEntries{\secnameLRprintout}  
          \end{tabularx}
          \rowcolors{1}{}{}
        }%
      }%
    }%
    }%
  }{%
    % If no thumbindexes are wanted, or we are in final mode, simply do nothing
  }% 
}
% Now, a macro to make a whole overview... first with some settings used on both right- and left-hand pages ...
% ... define part titles, labels, optional part headers, and finally the number of chapters in each one
\newcommand{\overviewEntries}[1]{%
  % #1 is either \secnameR or \secnameL — passed in at call time
  % For now, the descriptions below are manually set, with the label references and titles that the thesis actually contains:
  #1{Detailed content lists}{contents}{}[5]
  #1{Preface and abstracts}{preface}{}[3]
  #1{Introductions and theory}{thumbref:part:intro}{Part I}[5]
  #1{Data acquisition and analysis}{thumbref:part:dataacquisition}{Part II}[6]
  %#1{Main results and analysis}{thumbref:part:results}{Part III}[2]
  #1{Final discussions and conclusions}{thumbref:part:discussion}{Part III}[3]
  #1{Appendixes}{thumbref:appendixes}{}[4]
  #1{Publications}{thumbref:publications}{}[5]
  #1{Bibliography}{bibliography}{}[8]
}



% But a little detour... automatic chapter counting per thumb-index part

% Sanitize a label string (replace : with .) so it can be used in a csname
% Uses xstring (already loaded)
\newcommand{\sanitizelabel}[1]{%
  \StrSubstitute{#1}{:}{.}[\thumblabelsanitized]%
  \xdef\thumblabelsanitized{\thumblabelsanitized}%  force global so it survives any group \chapter opens
}

% Two separate csname families:
%   livechapcount@<label>  -- always initialised to 0 at class load time (before .aux is read),
%                             incremented during the run, written to .aux at the end.
%                             Never defined in the .aux, so always starts fresh each compile.
%   savedchapcount@<label> -- only ever set by reading the .aux from the previous run.
%                             Used purely for display in \secnameLRprintout.

% Initialise all live counters to 0 at class load time (runs before .aux is read)
\NewDocumentCommand{\initchapcountentry}{m m m o}{%
  \sanitizelabel{#2}%
  \expandafter\gdef\csname livechapcount@\thumblabelsanitized\endcsname{0}%
}
\overviewEntries{\initchapcountentry}

% Track which thumb-index part we are currently in (default: the first one)
\def\currentthumbpart{contents}
\newcommand{\setcurrentthumbpart}[1]{\def\currentthumbpart{#1}}

% Increment the live counter for the current part (called from \chapter hook)
\newcount\thumbcurrentcount
\newcommand{\incchapcount}{%
  \sanitizelabel{\currentthumbpart}%
  \thumbcurrentcount=\csname livechapcount@\thumblabelsanitized\endcsname\relax
  \expandafter\xdef\csname livechapcount@\thumblabelsanitized\endcsname{%
    \the\numexpr\thumbcurrentcount+1\relax
  }%
}

% Hook into \chapter (covers both \chapter and \chapter*) to auto-count, but allow supression (used to count bibliography sections instead of just the one chapter)
\newif\ifthumbcounting
\thumbcountingtrue
\pretocmd{\chapter}{\ifthumbcounting\incchapcount\fi}{}{}

% Detect whether \includeonly or \excludeonly has been used.
% Rather than checking internal flags at \AtBeginDocument (which proved unreliable),
% we patch \includeonly and \excludeonly directly with \pretocmd so our flag is
% set at the exact moment either command is called in the user preamble.
\newif\ifincludeonlyactive
\includeonlyactivefalse
\pretocmd{\includeonly}{\includeonlyactivetrue}{}{}
\pretocmd{\excludeonly}{\includeonlyactivetrue}{}{}

% At end of document, write the live counts to .aux as savedchapcount@ for next compile display
% Capture \@auxout into a plain-named macro at class load time 
%\newwrite\thumbauxstream
\makeatletter\let\thumbauxstream\@auxout\makeatother

\AtEndDocument{%
  \overviewEntries{\writechapcountentry}%
}
\NewDocumentCommand{\writechapcountentry}{m m m o}{%
  \sanitizelabel{#2}%
  \edef\thumbwriteval{\csname livechapcount@\thumblabelsanitized\endcsname}%
  \immediate\write\thumbauxstream{%
    \string\expandafter\string\gdef
    \string\csname\space savedchapcount@\thumblabelsanitized\string\endcsname
    {\thumbwriteval}%
  }%
}


% continuing the thumbindex page stuff ... now the one to be inserted on a right-hand page ...
\newcommand{\overviewR}{%
  \makebox[1mm][r]{% Inserting the wanted thumb indexes
    \setcounter{thumbline}{0}
    \begin{picture}(0,0)
      \addtocounter{thumbline}{2}
      \overviewEntries{\secnameR}%  <-- pass \secnameR as the command to use for the full list defined above
    \end{picture}%
  }
  \makebox[1mm][r]{% Making a background image of the KU lines (sent to the background of the page)
    \AddPartKUlinesToBackground
  }%
  \makebox[2cm][r]{\thepage}% The page number
  \PlaceClassLegend[3cm]% Add highlight legend overlay (does not affect layout)
}

% ... and the corresponding left-hand page
\newcommand{\overviewL}{%
  \makebox[2cm][l]{\thepage}% The page number
  \makebox[1mm][l]{% Making a background image of the KU lines (sent to the background of the page)
    \AddPartKUlinesToBackgroundBackside
  }%
  \makebox[1mm][l]{% Inserting the wanted thumb indexes
    \setcounter{thumbline}{0}
    \begin{picture}(0,0)
      \addtocounter{thumbline}{2}
      \overviewEntries{\secnameL}%  <-- pass \secnameR as the command to use for the full list defined above
    \end{picture}%
  }%
  \PlaceThumbindexOverviewSummary% Add a summary of the input to the thumbindex pages (does not affect layout)
}

% To actually insert the thumb index page in the document
\newcommand{\makethumbindexpage}{%
  
  % Only even have this thing made if thumb indexes are wanted
  \ifthenelse{\boolean{@usethumbindexes}}{
  
    % Only make the thumb index page in final layout
    \ifthenelse{\boolean{@useFinalLayout}}{%
    
      % Make sure to start on a right-hand page
      \cleardoublepage
      %\chapter*{Overview of thumb indexes}
      
      % Redefine the headers for this page with the special thumb index overview
      \pagestyle{emptynothumb}
      \fancyhead[R]{\overviewR}\mbox{}\newpage  % This produces the overview page on the right-hand page
      \pagestyle{emptynothumb}
      \fancyhead[L]{\overviewL}\mbox{}          %    ----------------------------------  left-hand page
      
      % Go back to the standard headers afterwards
      \clearpage
      %\pagestyle{fancy}
      \pagestyle{emptynothumb}
      
    }{\relax}
  }{\relax}
}


% ======================================================================================================================================================
% Do all header/footer definitions only once, to use them for the settings below this (\normalfancystyle, etc.)

%\newcommand{\fancyheadLO}     {\fancyhead[LO]{\iffloatpage{}{\HeaderTextFont\normalfont\nouppercase{\leftmark}}}}
\newcommand{\fancyheadLO}     {\fancyhead[LO]{\HeaderTextFont\normalfont\nouppercase{\leftmark}}}
%\newcommand{\fancyheadRE}     {\fancyhead[RE]{\iffloatpage{}{\HeaderTextFont\normalfont\nouppercase{\rightmark}}}}
\newcommand{\fancyheadRE}     {\fancyhead[RE]{\HeaderTextFont\normalfont\nouppercase{\rightmark}}}
\newcommand{\fancyheadRO}     {\fancyhead[RO]{\HeaderNumFont\thepage}}
\newcommand{\fancyheadLE}     {\fancyhead[LE]{\HeaderNumFont\thepage}}
\newcommand{\fancyheadROcolor}{\fancyhead[RO]{\HeaderNumFont\color{figurecolor1}\thepage}}%should be used when in frontmatter or backmatter
\newcommand{\fancyheadLEcolor}{\fancyhead[LE]{\HeaderNumFont\color{figurecolor1}\thepage}}%should be used when in frontmatter or backmatter
\newcommand{\fancyheadROthumb}{\fancyhead[RO]{\HeaderNumFont\thepage\rblob\rchapblob}}
\newcommand{\fancyheadLEthumb}{\fancyhead[LE]{\HeaderNumFont\lblob\lchapblob\thepage}}
%\newcommand{\fancyheadLOappendix}     {\fancyhead[LO]{\iffloatpage{\HeaderTextFont\normalfont\nouppercase{\leftmark}}{\HeaderTextFont\normalfont\nouppercase{\leftmark}}}}
\newcommand{\fancyheadLOappendix}     {\fancyhead[LO]{\HeaderTextFont\normalfont\nouppercase{\leftmark}}}
%\newcommand{\fancyheadREappendix}     {\fancyhead[RE]{\iffloatpage{\HeaderTextFont\normalfont\nouppercase{\rightmark}}{\HeaderTextFont\normalfont\nouppercase{\rightmark}}}}
\newcommand{\fancyheadREappendix}     {\fancyhead[RE]{\HeaderTextFont\normalfont\nouppercase{\rightmark}}}
\newcommand{\fancyheadROappendixthumb}{\fancyhead[RO]{\HeaderNumFont\thepage\rblob\rchapblob}}
\newcommand{\fancyheadLEappendixthumb}{\fancyhead[LE]{\HeaderNumFont\lblob\lchapblob\thepage}}
\newcommand{\normalTlinewidth}{0.2pt}
\newcommand{\normalBlinewidth}{0.0pt}
\newcommand{\plainTlinewidth} {0.0pt}
\newcommand{\plainBlinewidth} {0.0pt}
\newcommand{\emptyTlinewidth} {0.0pt}
\newcommand{\emptyBlinewidth} {0.0pt}

% Insert a footer message about the draft status when in draft/preprint mode
\ifthenelse{\boolean{@draft} \OR \boolean{@preprint}}{%
  \newcommand{\fancyfootdraftmessage}{%
    \fancyfoot[C]{%
      \psset{unit=1mm}%
      \begin{pspicture}(0,0)(0.1,0.1)%
        \rput(0.05,-10){ 
          \sffamily\slshape\bfseries\small{\color{KUcolor!50!White}  $\cdot \, \circ \, \bullet \quad$  draft of \today, \currenttime\  $\quad \bullet \, \circ \, \cdot$  }%
        }%
      \end{pspicture}%
    }%
  }%
}{%
  % In final layout, have nothing there!
  \newcommand{\fancyfootdraftmessage}{}%
}

% To set the settings for the normal fancy style
\newcommand{\normalfancystyle}{%

  % Normal style
  \fancyhead{} 
  \fancyheadLO
  \fancyheadRE
  \fancyheadRO
  \fancyheadLE
  \fancyfoot{} 
  \fancyfootdraftmessage
  \renewcommand{\headrulewidth}{\normalTlinewidth}
  \renewcommand{\footrulewidth}{\normalBlinewidth} 
  \pagestyle{fancy}

  % Redefine the plain pagestyle to fit the normal pages
  \fancypagestyle{plain}{
    \fancyhead{} 
    \fancyhead[RE,LO]{}
    \fancyheadRO
    \fancyheadLE
    \fancyfoot{} 
    \fancyfootdraftmessage
    \renewcommand{\headrulewidth}{\plainTlinewidth}
    \renewcommand{\footrulewidth}{\plainBlinewidth} }

  % Redefine the empty pagestyle to fit the normal pages
  \fancypagestyle{empty}{
    \fancyhead{} 
    \fancyhead[RE,LO]{}
    \fancyheadRO
    \fancyheadLE
    \fancyfoot{} 
    \fancyfootdraftmessage
    \renewcommand{\headrulewidth}{\emptyTlinewidth}
    \renewcommand{\footrulewidth}{\emptyBlinewidth} }

  % Redefine the semi-empty pagestyle to fit the normal pages
  \fancypagestyle{emptynothumb}{
    \fancyhead{} 
    \fancyhead[RE,LO]{}
    \fancyheadRO
    \fancyheadLE
    \fancyfoot{} 
    \fancyfootdraftmessage
    \renewcommand{\headrulewidth}{\emptyTlinewidth}
    \renewcommand{\footrulewidth}{\emptyBlinewidth} }
    
}

% To set the settings for the normal fancy style, but for frontmatter and backmatter with colored page numbers
\newcommand{\normalfancystylecolored}{%

  % As the normal style, but a few changes below
  \normalfancystyle

  % Normal style with everything but the color of the page numbers
  \fancyheadROcolor
  \fancyheadLEcolor

  % Redefine the plain pagestyle to fit the normal pages
  \fancypagestyle{plain}{
    \fancyhead{} 
    \fancyhead[RE,LO]{}
    \fancyheadROcolor
    \fancyheadLEcolor
    \fancyfoot{} 
    \fancyfootdraftmessage
    \renewcommand{\headrulewidth}{\plainTlinewidth}
    \renewcommand{\footrulewidth}{\plainBlinewidth} }

  % Redefine the empty pagestyle to fit the normal pages
  \fancypagestyle{empty}{
    \fancyhead{} 
    \fancyhead[RE,LO]{}
    \fancyheadROcolor
    \fancyheadLEcolor
    \fancyfoot{} 
    \fancyfootdraftmessage
    \renewcommand{\headrulewidth}{\emptyTlinewidth}
    \renewcommand{\footrulewidth}{\emptyBlinewidth} }

  % Redefine the semi-empty pagestyle to fit the normal pages
  \fancypagestyle{emptynothumb}{
    \fancyhead{} 
    \fancyhead[RE,LO]{}
    \fancyheadROcolor
    \fancyheadLEcolor
    \fancyfoot{} 
    \fancyfootdraftmessage
    \renewcommand{\headrulewidth}{\emptyTlinewidth}
    \renewcommand{\footrulewidth}{\emptyBlinewidth} }
    
}

% To set the settings for the fancy style with thumb indexes added
\newcommand{\thumbindexfancystyle}{%

  % As the normal style, but a few changes below
  \normalfancystyle
  
  % Normal style with thumbindexes
  %\fancyhead{} 
  \fancyheadROthumb
  \fancyheadLEthumb
  \pagestyle{fancy}

  % Redefine the plain pagestyle to fit the normal pages
  \fancypagestyle{plain}{
    \fancyhead{} 
    \fancyhead[RE,LO]{}
    \fancyheadROthumb
    \fancyheadLEthumb
    \fancyfoot{} 
    \fancyfootdraftmessage
    \renewcommand{\headrulewidth}{\plainTlinewidth}
    \renewcommand{\footrulewidth}{\plainBlinewidth} }

  % Redefine the empty pagestyle to fit the normal pages
  \fancypagestyle{empty}{
    \fancyhead{} 
    \fancyhead[RE,LO]{}
    \fancyheadROthumb
    \fancyheadLEthumb
    \fancyfoot{} 
    \fancyfootdraftmessage
    \renewcommand{\headrulewidth}{\emptyTlinewidth}
    \renewcommand{\footrulewidth}{\emptyBlinewidth} }

  % Redefine the semi-empty pagestyle to fit the normal pages
  \fancypagestyle{emptynothumb}{
    \fancyhead{} 
    \fancyhead[RE,LO]{}
    \fancyheadRO
    \fancyheadLE
    \fancyfoot{} 
    \fancyfootdraftmessage
    \renewcommand{\headrulewidth}{\emptyTlinewidth}
    \renewcommand{\footrulewidth}{\emptyBlinewidth} }

}

% To set the settings for the normal fancy style, for the appendixes
\newcommand{\appendixnormalfancystyle}{%

  % As the normal style, but a few changes below
  \normalfancystyle
  
  % Normal style
  %\fancyhead{} 
  \fancyheadREappendix
  \fancyheadLOappendix
  \pagestyle{fancy}

  % Redefine the plain pagestyle to fit the normal pages
  \fancypagestyle{plain}{
    \fancyhead{} 
    \fancyhead[RE,LO]{}
    \fancyheadRO
    \fancyheadLE
    \fancyfoot{} 
    \fancyfootdraftmessage
    \renewcommand{\headrulewidth}{\plainTlinewidth}
    \renewcommand{\footrulewidth}{\plainBlinewidth} }

  % Redefine the empty pagestyle to fit the normal pages
  \fancypagestyle{empty}{
    \fancyhead{} 
    \fancyhead[RE,LO]{}
    \fancyheadRO
    \fancyheadLE
    \fancyfoot{}  
    \fancyfootdraftmessage
    \renewcommand{\headrulewidth}{\emptyTlinewidth}
    \renewcommand{\footrulewidth}{\emptyBlinewidth} }
    
}

% To set the settings for the fancy style with thumb indexes added, for the appendixes
\newcommand{\appendixthumbindexfancystyle}{%

  % As the normal style, but a few changes below
  \normalfancystyle
  
  % Normal style with thumbindexes
  %\fancyhead{} 
  \fancyheadROappendixthumb
  \fancyheadLEappendixthumb
  \pagestyle{fancy}

  % Redefine the plain pagestyle to fit the normal pages
  \fancypagestyle{plain}{
    \fancyhead{} 
    \fancyhead[RE,LO]{}
    \fancyheadROappendixthumb
    \fancyheadLEappendixthumb
    \fancyfoot{} 
    \fancyfootdraftmessage
    \renewcommand{\headrulewidth}{\plainTlinewidth}
    \renewcommand{\footrulewidth}{\plainBlinewidth} }

  % Redefine the empty pagestyle to fit the normal pages
  \fancypagestyle{empty}{
    \fancyhead{} 
    \fancyhead[RE,LO]{}
    \fancyheadROappendixthumb
    \fancyheadLEappendixthumb
    \fancyfoot{} 
    \fancyfootdraftmessage
    \renewcommand{\headrulewidth}{\emptyTlinewidth}
    \renewcommand{\footrulewidth}{\emptyBlinewidth} }

}


% For formatting pretty quote blocks, used in the \partwrapper
\def\quotefont{\fontfamily{pnc}\selectfont}
\ifthenelse{\boolean{@useFinalLayout}}{%
  \def\quoteboxcolor{chap_part_framecolor}
  \def\quotecolor{KUcolor}
}{%
  \def\quoteboxcolor{White}
  \def\quotecolor{White}
}

\ifthenelse{\boolean{@usePapersaveLayout}}{%
  \def\quoteboxsize{0.7\textwidth}
  \def\smallerquoteboxsize{0.65\textwidth}
}{%
  \def\quoteboxsize{1.0\textwidth}
  \def\smallerquoteboxsize{0.85\textwidth}
}

\newcommand{\partquote}[3]{%
  \noindent
  \setlength\fboxsep{0pt}
  % Before using graphics in the background, I simply used a \colorbox{\quoteboxcolor}{} for this
 % \noindent\reflectbox{\rotatebox[origin=c]{0}{\includegraphics[width=\quoteboxsize]{\usequoteheaderfigure}}}%    flip the image horizontally, because this is on left pages
 % \hspace{-\quoteboxsize}%
 % \\[-50mm]%
 % \parbox[b]{\quoteboxsize}{
 %   \vspace{-5pt}
 %   \noindent{\color{\quotecolor}\fontsize{76}{80}\quotefont{\rule{6pt}{0pt}``}}
 %   \vspace{-15pt}
 %   \begin{center}\bfseries\sffamily
 %     \parbox[b]{\smallerquoteboxsize}{%
 %       #1
 %       \ifthenelse{\equal{#2}{}}{}{%
 %         \begin{flushright}\small
 %           \begin{tabular}{r @{\hspace{0.3em}} l}
 %             ---&\emph{#2}
 %                 \ifthenelse{\equal{#3}{}}{}{%
 %                   \\
 %                   &\emph{#3}
 %                 }
 %           \end{tabular}
 %         \end{flushright}
 %       }
 %       \rule{0pt}{22pt}
 %     }
 %   \end{center}
 %   \vspace{-17pt}
 %   \begin{flushright}
 %     \noindent{\color{\quotecolor}\fontsize{76}{80}\quotefont{''\rule{5pt}{0pt}}}
 %   \end{flushright}
 %   \vspace{-48pt}
 % }%
  % Completely new version using PSTricks, matching the setup of \titleformat for \part pages         xxxxx
  \begin{center}
    \begin{pspicture}(-3,-5)(3,5.4)%
      \psset{unit=1cm}
      \rput(0,2){% move everything up a bit
        % Background graphic - fliped the image horizontally, because this is on left pages
        \rput(0,0){\reflectbox{\rotatebox[origin=c]{0}{\includegraphics[width=\quoteboxsize]{\usequoteheaderfigure}}}}
        % Start and end quote symbols
        \rput(-0.45\textwidth,1.8){ \color{\quotecolor}\fontsize{76}{80}\quotefont{``}}
        \rput( 0.45\textwidth,-3.0){\color{\quotecolor}\fontsize{76}{80}\quotefont{''}}
        % The actual quote ...
        \rput(0,-0.2){
          \parbox[b]{\smallerquoteboxsize}{\bfseries\sffamily%
            #1
            % ... and the optional of where it came from
            \ifthenelse{\equal{#2}{}}{}{%
              \vspace{3mm}
              \begin{flushright}\small
                \begin{tabular}{r @{\hspace{0.3em}} l}
                  ---&\emph{#2}
                      \ifthenelse{\equal{#3}{}}{}{%
                        \\
                        &\emph{#3}
                      }
                \end{tabular}
              \end{flushright}
            }
          }
        }
      }
    \end{pspicture}%
  \end{center}
}

% To get a part page that does not have a thumb index
\newcommand{\partwrapperOLD}[2]{%
  % #1: Normal title, for ToC and output text
  % #2: label for referencing, which is put into the title on the actual page, to force it to the right place
  %\normalfancystyle%
  \thumbindexfancystyle%
  \part[#1]{%
    \label{thumbref:part:#2}%
    %\addtocounter{thumblinenumber}{1}%
    %\typeouttolog{thumblinenumber increased at PartwrapperOLD for part:#2}
    \label[part]{part:#2}%
    #1
    }%
}

\newcommandx{\partwrapper}[5][3,4,5]{%
  % #1: Normal title, for ToC and output text
  % #2: label for referencing, which is put into the title on the actual page, to force it to the right place
  % #3: optional, for a quote
  % #4: optional, for the quote's author
  % #5: optional, for the quote's location
  \ifthenelse{\equal{#3}{}}{%
    \cleardoublepage
    \setcurrentthumbpart{thumbref:part:#2}%
    %\normalfancystyle%
    \thumbindexfancystyle%
    %\def\RomanPartManual{\ref{part:#2}}
    \def\RomanPartManual{\refNoHighlight{part:#2}}  %don't highlight the use of this ref (if the highlightrefs flag has been set)
    \AddPartKUlinesToBackground
    \part[#1]{%
      \label{thumbref:part:#2}%
      \addtocounter{thumblinenumber}{1}%
      \label[part]{part:#2}%
      #1%
      }%
    %\AddPartKUlinesToBackgroundBackside
  }{%
    \cleardoublepage
    \setcurrentthumbpart{thumbref:part:#2}%
    \setboolean{@twoside}{false}%
    %\normalfancystyle%
    %\def\RomanPartManual{\ref{part:#2}}
    \def\RomanPartManual{\refNoHighlight{part:#2}}  %don't highlight the use of this ref (if the highlightrefs flag has been set)
    \AddPartKUlinesToBackground
    \part[#1]{%
      \label{thumbref:part:#2}%
      \addtocounter{thumblinenumber}{1}%
      \label[part]{part:#2}%
      #1%
    }%
    \AddPartKUlinesToBackgroundBackside
    \ifthenelse{\equal{\CoffeStainOnNextPartQuotePage}{true}}{%
      \AddToShipoutPictureBG*{\coffeestainA{0.3}{0.85}{15}{-0.8cm}{-6.8cm}}
      \def\CoffeStainOnNextPartQuotePage{false}
    }{}%
    \thispagestyle{plain}
    {\color{White}\tiny.}
    \vfill
    \partquote{#3}{#4}{#5}
    \vfill
    %\thumbindexfancystyle%
    \setboolean{@twoside}{true}%
  }
}

\newcommand{\partwrappernonumOLD}[1]{%
  \normalfancystyle%
  %\part*[#1]{%
  \cleardoublepage
  \addtocounter{thumblinenumber}{1}%
  \AddPartKUlinesToBackground
  \part*{%
    #1%
  }%
  \thumbindexfancystyle%
}
% new fixed version that has the graphic on the backside, too
\newcommand{\partwrappernonum}[1]{%
  \normalfancystyle%
  \cleardoublepage
  \addtocounter{thumblinenumber}{1}%
  \setboolean{@twoside}{false}%        % suppress titlesec's automatic blank verso
  \AddPartKUlinesToBackground
  \part*{%
    #1%
  }%
  % Now we are on the blank verso — apply the background and emit an empty page
  \AddPartKUlinesToBackgroundBackside
  \thispagestyle{empty}%
  \null%                               % need some content so the page is actually output
  \setboolean{@twoside}{true}%
  \thumbindexfancystyle%
}

% Function to start up a Part page for appendixes (also used for publications)
\NewDocumentCommand{\partwrapperappendixesOLD}{m o}{%
  %\appendixnormalfancystyle%
  \appendixthumbindexfancystyle%
  %\part*[#1]{%
  \cleardoublepage
  \addtocounter{thumblinenumber}{1}%
  \IfValueTF{#2}{%
    \def\RomanPartManual{\hyperref[#2]{\textcolor{\blobcolor}{{\large$\displaystyle\oint$}}}}%
  }{%
    \def\RomanPartManual{}%
  }
  \AddPartKUlinesToBackground
  \part*{#1}%
}
% new fixed version that has the graphic on the backside, too
\NewDocumentCommand{\partwrapperappendixes}{m o}{%
  \appendixthumbindexfancystyle%
  \cleardoublepage
  \addtocounter{thumblinenumber}{1}%
  \IfValueTF{#2}{%
    \def\RomanPartManual{\hyperref[#2]{\textcolor{\blobcolor}{{\large$\displaystyle\oint$}}}}%
  }{%
    \def\RomanPartManual{}%
  }
  \setboolean{@twoside}{false}%        % suppress titlesec's automatic blank verso
  \AddPartKUlinesToBackground
  \part*{#1}%
  % Now we are on the blank verso — apply the background and emit an empty page
  \AddPartKUlinesToBackgroundBackside
  \thispagestyle{empty}%
  \null%
  \setboolean{@twoside}{true}%
}

% Make part pages simpler if in draft mode
\ifthenelse{\boolean{@useDraftLayout} \OR \boolean{@usePapersaveLayout}}{%
  \def\part[#1]#2{
    \thispagestyle{empty}
    \strut
    \vskip .3\vsize % Vertical shift
    \refstepcounter{part}% Next part
    \def\RomanPartManual{}
    \addcontentsline{toc}{part}{\Roman{part}$\quad$#1}
    {\centering\Large\bfseries\centering\larger\larger\larger Part \Roman{part}:\\[10mm]\smaller#1\\{\tiny\color{White}#2}\par}% 
    \vfill%\break % Fill the end of page and page break
  }
  \renewcommand{\partwrapperappendixes}[1]{
    \thispagestyle{empty}
    \vskip .3\vsize % Vertical shift
    \refstepcounter{part}% Next part
    \addtocounter{thumblinenumber}{1}
    \def\RomanPartManual{}
    \addcontentsline{toc}{part}{#1}
    {\centering\Large\bfseries\centering\larger\larger\larger #1\par}% 
    \vfill%\break % Fill the end of page and page break
  }
}{}


% No empty pages with papersave mode
\ifthenelse{\boolean{@usePapersaveLayout}}{%
  \let\cleardoublepage\clearpage
}{}


% Change the color of the rule above footnotes, following https://tex.stackexchange.com/questions/375121/change-horizontal-line-color-on-top-of-footer
%\let\FootRule\footrule
%\renewcommand\footrule{\textcolor{KUcolor}{\FootRule}}     % DOESN'T WORK FOR SOME REASON, SKIP


% ======================================================================================================================================================
% Function to make small cells inside tabular environments, with linebreaks following 
% http://tex.stackexchange.com/questions/2441/how-to-add-a-forced-line-break-inside-a-table-cell
\newcommand{\linebreakallowed}[2][t]{%
  \begin{tabular}[#1]{@{}l@{}}#2\end{tabular}}


% ======================================================================================================================================================
% Declare math operators
\DeclareMathOperator{\gauss}{gauss}
\DeclareMathOperator{\lorz}{lorz}
\DeclareMathOperator{\pow}{pow}
\DeclareMathOperator{\HWHM}{HWHM}
\DeclareMathOperator{\FWHM}{FWHM}


% ======================================================================================================================================================
% Simple abbreviations
\newcommand{\ie}{{\itshape i.e.}~}
\newcommand{\eg}{{\itshape e.g.}~}
\newcommand{\etal}{{\itshape et~al.}}



%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Settings of layout
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Set the standard text fonts (either lucida, palatinohelvetica, or normal)
\choosedocumentfont{\fontfamilyoption}

% Show frame of the page to help see if figures, etc. are off limits
\ifthenelse{\boolean{@showlayout}}{\geometry{showframe}}{\relax}

% Set the paper size and general options
\geometry{a4paper} %setting papersize as normal A4
\geometry{twoside} %print on duplex (both sides of paper)


% ======================================================================================================================================================
% Set the cross reference names as short/long and upper-case/lower-case depending on the setting

% Short references
\ifthenelse{\boolean{@shortxrefs}}{%

  % ... with lower-case 
  \ifthenelse{\boolean{@lowerxrefs}}{%
    %\crefname{page}{p.}{p.} 
    \crefname{page}{page}{page} 
    \crefname{equation}{eq.}{eqs.}
    \crefname{figure}{fig.}{figs.}
    \crefname{table}{tab.}{tabs.}
    \crefname{chapter}{chap.}{chaps.}
    \crefname{appendix}{appx.}{appxs.}
    \crefname{section}{sect.}{sects.}
    \crefname{subsection}{sect.}{sects.}  %it seems weird in the text to say subsection, and it's simpler to just call them all sections
    \crefname{lstlisting}{listing}{listings}
  }{}
  
  % ... with upper-case 
  \ifthenelse{\boolean{@upperxrefs}}{%
    %\crefname{page}{p.}{p.} 
    \crefname{page}{page}{page} 
    \crefname{equation}{Eq.}{Eqs.}
    \crefname{figure}{Fig.}{Figs.}
    \crefname{table}{Tab.}{Tabs.}
    \crefname{chapter}{Chap.}{Chaps.}
    \crefname{appendix}{Appx.}{Appxs.}
    \crefname{section}{Sect.}{Sects.}
    \crefname{subsection}{Sect.}{Sects.}  %it seems weird in the text to say subsection, and it's simpler to just call them all sections
    \crefname{lstlisting}{Listing}{Listings}
  }{}
  
  % Manual reference for figures/tables/equations elsewhere, like in a citation
  \newcommand{\figrefmanual}[1]{Fig.\,#1}
  \newcommand{\tabrefmanual}[1]{Tab.\,#1}
  \newcommand{\eqrefmanual}[1]{Eq.\,(#1)}
  %\newcommand{\pagerefmanual}[1]{p.\,#1}
  \newcommand{\pagerefmanual}[1]{page\,#1}
  \newcommand{\chaprefmanual}[1]{Chap.\,#1}
  \newcommand{\appendixrefmanual}[1]{Appx.\,#1}
}{}

% Long references 
\ifthenelse{\boolean{@longxrefs}}{%

  % ... with lower-case 
  \ifthenelse{\boolean{@lowerxrefs}}{%
    \crefname{page}{page}{pages} 
    \crefname{equation}{equation}{equations}
    \crefname{figure}{figure}{figures}
    \crefname{table}{table}{tables}
    \crefname{chapter}{chapter}{chapters}
    \crefname{appendix}{appendix}{appendices}
    \crefname{section}{section}{sections}
    \crefname{subsection}{subsection}{subsections}
    \crefname{lstlisting}{listing}{listings}
  }{}

  % ... with upper-case 
  \ifthenelse{\boolean{@upperxrefs}}{%
    \crefname{page}{Page}{Pages} 
    \crefname{equation}{Equation}{Equations}
    \crefname{figure}{Figure}{Figures}
    \crefname{table}{Table}{Tables}
    \crefname{chapter}{Chapter}{Chapters}
    \crefname{appendix}{Appendix}{Appendices}
    \crefname{section}{Section}{Sections}
    \crefname{subsection}{Subsection}{Subsections}
    \crefname{lstlisting}{Listing}{Listings}
  }{}
  
  % Manual reference for figures/tables/equations elsewhere, like in a citation
  \newcommand{\figrefmanual}[1]{Figure\,#1}
  \newcommand{\tabrefmanual}[1]{Table\,#1}
  \newcommand{\eqrefmanual}[1]{Equation\,(#1)}
  \newcommand{\pagerefmanual}[1]{page\,(#1)}
}{}

% The start-of-sentence words you get with the capitalised \Cref{} command (and related) should always be capitalised and fully written!
\Crefname{page}{Page}{Pages} 
\Crefname{equation}{Equation}{Equations}
\Crefname{figure}{Figure}{Figures}
\Crefname{table}{Table}{Tables}
\Crefname{chapter}{Chapter}{Chapters}
\Crefname{appendix}{Appendix}{Appendices}
\Crefname{section}{Section}{Sections}
\Crefname{subsection}{Subsection}{Subsections}
\Crefname{lstlisting}{Listing}{Listings}


% ======================================================================================================================================================
% Do in draft layout mode

\ifthenelse{\boolean{@useDraftLayout}}
{ 
  % Set all the font settings
  \newcommand{\HeaderTextFont}   {\bfseries}%                          %Headers: text on inner part of page
  \newcommand{\HeaderNumFont}    {}%                                   %Headers: page number on outer part of page
  \captionsetup{font=small,labelfont=bf}%           %captions (command from the caption package)
  \newcommand{\middlePartBox}{} \newcommand{\afterPartBox}{}%          %needed for spacing on the appendices parts page, that is not numbered!
  \allsectionsfont{\normalfont\bfseries}% 
  \chapterfont{\LARGE}%
  
  % Set the page margins
  \geometry{inner=2.5cm,outer=4.5cm,top=3cm,bottom=3cm,marginparwidth=2cm} %marginparwidth necessary to avoid breaking fixme notes
  
 %\renewcommand{\makethumbindexpage}{}%                                %empty thumbindexpage
  
 %\renewcommand{\cleardoublepage}{\clearpage}%                         %to not waste space on openright book option
  
  \newlistentry{frontmatterthing}{toc}{0}                              %define a frontmatterthing section-type for frontmatter stuff
  \newlistentry{backmatterthing}{toc}{0}                               %define a backmatterthing section-type for backmatter stuff
  \newlength{\cftdotsepforLoA}\setlength{\cftdotsepforLoA}{0.58em}         %LoA: dot distance (should be ~\cftdotsep/5.2
  \newlength{\tocpagenumboxwidth}\setlength{\tocpagenumboxwidth}{2.2em}    %TOC/LoF/LoT/LoA: size of horizontal box containing page numbers
  
}{\relax}


% ======================================================================================================================================================
% Do in final layout mode

\ifthenelse{\boolean{@useFinalLayout}}
{   
  % Set all the font settings
  \newcommand{\ChaptPartNumFont}  {\color{KUcolor}\fontsize{76}{80}\selectfontPALATINO}  %chapter and part numbers, font is set manually independent of standard font scheme!
  \newcommand{\ChapHeadingFont}   {\huge\sffamily\bfseries\sffamily}                     %chapter headings
  \newcommand{\PartHeadingFont}   {\ChapHeadingFont\centering\larger\larger\larger}      %part headings
  \newcommand{\AllSectionsFont}   {\sffamily\sffamily}                                   %all text section headers in general (this might actually be overwritten later with titlesec versus sectsty... ToDo!)
  \newcommand{\PartTOCNumFont}    {\color{KUcolor}\bfseries}                             %TOC: part page number
  \newcommand{\ChapTOCNumFont}    {\color{Black}\bfseries}                               %TOC: chapter page number
  \newcommand{\AllSecTOCNumFont}  {\color{Black}}                                        %TOC: all text section page numbers
  \newcommand{\PartTOCHeadFont}   {\bfseries\sffamily\large}                             %TOC: part title
  \newcommand{\ChapTOCHeadFont}   {\bfseries}                                            %TOC: chapter title
  \newcommand{\AllSecTOCHeadFont} {}                                                     %TOC: all text section title
  \newcommand{\HeaderTextFont}    {\bfseries}                                            %Headers: text on inner part of page
  \newcommand{\HeaderNumFont}     {}                                                     %Headers: page number on outer part of page
  \captionsetup{font={small,stretch=1.2},labelfont=bf}                                   %captions (command from the caption package)

  % Set the page margins  (marginparwidth necessary to avoid breaking fixme notes)
  \ifthenelse{\boolean{@usemovemarginsin}}{%
    \geometry{inner=3.3cm,outer=3.7cm,top=3cm,bottom=3cm,marginparwidth=2.5cm}
  }{%
    \geometry{inner=4cm,outer=3cm,top=3cm,bottom=3cm,marginparwidth=2.5cm}
  }
  
  
  % Set all other small things
  \setcounter{tocdepth}{\tocdepthSETTING}     %laveste niveau i indholdsfortegnelse    
  \setcounter{secnumdepth}{\secdepthSETTING}  %numereringsniveau i indholsfortegnelse
  \linespread{1.2}                            %afstand mellem linier (could also be done with \setstretch)  1.145
  %\setstretch{1.1}
  
  % spacing before and after equations
  %\setlength{\abovedisplayskip}{0.4em}
  %\setlength{\belowdisplayskip}{0.4em}
  %\setlength{\abovedisplayshortskip}{0.2em}
  %\setlength{\belowdisplayshortskip}{0.2em}
  \setlength{\abovedisplayskip}{-0.4em}
  \setlength{\belowdisplayskip}{-0.4em}
  \setlength{\abovedisplayshortskip}{-0.6em}
  \setlength{\belowdisplayshortskip}{-0.6em}

  % Settings for the hyperref package
  \hypersetup{
    linktoc=all,  %defines which part of an entry in the table of contents is made into a link (none,section,page,all)
    hidelinks     %do not show links with color or boxes, simply let them look like normal text!
  }

  % Use all the settings to define layout of document
  \allsectionsfont{\AllSectionsFont}              %all headers (command from the sectsty package, I think this is overwritten by titlesec setting later though, ToDo!)
  %\usepackage{PJRfncychap_originalwithjustgreyboxes}    %chapter heading formatting (fncychap package edited by me, uses chap_part_framecolor, \ChaptPartNumFont, and \ChapHeadingFont)
  \usepackage{PJRfncychap}                        %chapter heading formatting using images instead of just grey boxes!
 %\usepackage[explicit]{titlesec}                 %part heading formatting (http://www.latex-community.org/forum/viewtopic.php?f=47&t=22554)      IS LOADED BEFORE hyperref TO AVOID ONE-PAGE-BEFORE-THE-RIGHT-PAGE LINKS
    \newcommand{\middlePartBox}{}                 %needed for spacing on the appendices parts page, that is not numbered!
    \newcommand{\afterPartBox}{}                  % -
    % \titleformat{command}[shape]{format}{label}{sep}{before-code}[after-code]
    % Original version:
    %\titleformat{name=\part}[display]{\centering}{\vspace{4cm}}{0pt}{%
    %  \colorbox{chap_part_framecolor}{\rule{0pt}{120pt}\parbox[b]{\textwidth-2mm}{\hfill}}\\
    %  \vspace{-63mm}\centering{\ChaptPartNumFont\thepart{\color{chap_part_framecolor}\tiny$.$}}\\
    %  \vspace{2mm}  \middlePartBox \centering\PartHeadingFont#1\afterPartBox%
    %}[]%
    % Edited version:
    %\titleformat{name=\part}[display]{\centering}{\vspace{4cm}}{0pt}{
    %  \vspace{0mm}\noindent\includegraphics[width=1\textwidth]{\usepartheaderfigure}\vspace{-34mm}%
    %  \vspace{-29mm}\centering{\ChaptPartNumFont\thepart{}}\\
    %  \vspace{5mm}  \middlePartBox \centering\PartHeadingFont#1\afterPartBox%
    %}[]%
    % Full new version made with PSTricks:
      % If there is a part number
      \titleformat{name=\part}[display]{}{}{0pt}{% 
        \centering%
        \begin{pspicture}(-3,-5)(3,8)%
          \psset{unit=1cm}
          \rput(0,2){% move everything up a bit
            \rput(0,0){\noindent\includegraphics[width=1\textwidth]{\usepartheaderfigure}}  %background graphic
            \rput(0,2.3){\ChaptPartNumFont\thepart\strut}  %part number
            \rput(0,-0.4){\begin{minipage}{0.85\linewidth}\setstretch{0.9}\PartHeadingFont#1\strut\end{minipage}}  %part header, inside smaller width box with smaller linespacing
          }
        \end{pspicture}%
      }[]%
      % If there is no part number
      \titleformat{name=\part,numberless}[display]{}{}{0pt}{% 
        \centering%
        \begin{pspicture}(-3,-5)(3,8)%
          \psset{unit=1cm}
          \rput(0,2){% move everything up a bit
            \rput(0,0){\noindent\includegraphics[width=1\textwidth]{\usepartheaderfigure}}  %background graphic
            \rput(0,2.3){\ChaptPartNumFont\strut}  %part number ghost
            \rput(0,0){\begin{minipage}{0.85\linewidth}\setstretch{0.9}\PartHeadingFont#1\strut\end{minipage}}  %part header, inside smaller width box with smaller linespacing
          }
        \end{pspicture}%
      }[]%
  
  % Format subsection, subsubsection, and paragraph headers more deliberately (before this, subsubsections just looked like un-numbered subsections, and paragraph headers were too large as well)
  %\titleformat{\subsection}{\AllSectionsFont\bfseries\normalsize}{\AllSectionsFont\bfseries\normalsize\thesubsection}{1em}{#1}
  %\titleformat{\subsubsection}{\AllSectionsFont\bfseries\small}{\AllSectionsFont\bfseries\small\thesubsubsection}{1em}{#1}
  %\titleformat{\subsection}{\bfseries\normalsize}{\bfseries\normalsize\thesubsection}{1em}{#1}
  %\titleformat{\subsubsection}{\bfseries\small}{\bfseries\small\thesubsubsection}{1em}{#1}
  \titleformat{\subsection}{\bfseries\normalsize}{\bfseries\normalsize\thesubsection}{1em}{#1}
  %\titleformat{\subsubsection}{\bfseries\fontsize{9.5}{11.4}\selectfont}{\bfseries\fontsize{9.5}{11.4}\selectfont\thesubsubsection}{1em}{#1}
  \titleformat{\subsubsection}{\bfseries\fontsize{9.0}{10.9}\selectfont}{\bfseries\fontsize{9.0}{10.9}\selectfont\thesubsubsection}{1em}{#1}
  %\titleformat{\paragraph}[runin]{\bfseries\fontsize{9.0}{10.9}\selectfont\color{figurecolor1}}{}{1em}{#1}
  \titleformat{\paragraph}[runin]{\bfseries\fontsize{9.0}{10.9}\selectfont}{}{1em}{#1}  %note that paragraphs are un-numbered, so no need to format \theparagraph
  
  % For the tocloft package, settings for toc,lof,lot
  \renewcommand{\cftpartleader}{\hspace{1em}}                                %spacing between part page number and part header text
  \renewcommand{\cftpartafterpnum}{\cftparfillskip\strut\par\nopagebreak\vskip0.05ex\hrule} %make a horizontal line below the part header entries, no line breaks allowed between text and line, \cftparfillskip tells the code to put in the part page number directly after the part header text
  \renewcommand{\cftpnumalign}{r}                                            %how to align the page numbers above each other
  \renewcommand{\cftpartpagefont}{\PartTOCNumFont}                           %page number font (parts)
  \renewcommand{\cftchappagefont}{\ChapTOCNumFont}                           %page number font (chapters)
  \renewcommand{\cftsecpagefont}{\AllSecTOCNumFont}                          %page number font (sections)
  \renewcommand{\cftsubsecpagefont}{\AllSecTOCNumFont}                       %page number font (subsections)
  \renewcommand{\cftsubsubsecpagefont}{\AllSecTOCNumFont}                    %page number font (subsubsections)
  \renewcommand{\cftpartfont}{\PartTOCHeadFont}                              %text font (parts)
  \renewcommand{\cftchapfont}{\ChapTOCHeadFont}                              %text font (chapters)
  \renewcommand{\cftsecfont}{\AllSecTOCHeadFont}                             %text font (sections)
  \renewcommand{\cftsubsecfont}{\AllSecTOCHeadFont}                          %text font (subsections)
  \renewcommand{\cftsubsubsecfont}{\AllSecTOCHeadFont}                       %text font (subsubsections)
  \setlength{\cftbeforepartskip}{1.6em}                                      %spacing before item (parts) default value is 2.25em
  \setlength{\cftbeforechapskip}{1.0em}                                      %spacing before item (chapters)
  \setlength{\cftfigindent}{0pt}                                             %remove indentation from figures in lof
  \setlength{\cfttabindent}{0pt}                                             %remove indentation from tables in lot
  \renewcommand{\cftfigpagefont}{\AllSecTOCNumFont}                          %page number font (figures)
  \renewcommand{\cfttabpagefont}{\AllSecTOCNumFont}                          %page number font (tables)
  \cftpagenumbersoff{subfigure}                                              %eliminate page number for subfigures
  \cftpagenumbersoff{subtable}                                               %eliminate page number for subtables
  \renewcommand{\cftdot}{{\color{tocdotcolor}.}}                             %TOC/LoF/LoT/LoA: dot symbol and color      tocdotcolor
  \renewcommand{\cftdotsep}{3}                                               %TOC/LoF/LoT: dot distance
  \newlength{\cftdotsepforLoA}\setlength{\cftdotsepforLoA}{0.58em}           %LoA: dot distance (should be ~\cftdotsep/5.2
  \newlength{\tocpagenumboxwidth}\setlength{\tocpagenumboxwidth}{2.2em}      %TOC/LoF/LoT/LoA: size of horizontal box containing page numbers
  \cftsetpnumwidth{\tocpagenumboxwidth}                                      %set the size of ^ for TOC/LoF/LoT, \tocpagenumboxwidth used in manual def. of LoA elsewhere
  \newlistentry{frontmatterthing}{toc}{0}                                    %define a frontmatterthing section-type for frontmatter stuff
  \newlistentry{backmatterthing}{toc}{0}                                     %define a backmatterthing section-type for backmatter stuff
  \setlength{\cftfignumwidth}{3em}                                           %width of the figure number box in LoF
  \setlength{\cfttabnumwidth}{\cftfignumwidth}                               %width of the table number box in LoT (same as \cftfignumwidth)
  % also shorten the distance between the 'chapter' header and the first entry, for each of ToC, LoF, and LoT
  %\setlength{\cftaftertoctitleskip}{\cftaftertoctitleskip-1\baselineskip}
  %\setlength{\cftafterloftitleskip}{\cftafterloftitleskip-1\baselineskip}
  %\setlength{\cftafterlottitleskip}{\cftafterlottitleskip-1\baselineskip}
  % hmm, that didn't actually do anything, maybe I'll play around with this later...

  % Settings for equation numbering 
  \newtagform{lilleskrift}[]{\footnotesize(}{)}  %set the math numbering to be small (command from the mathtools package)
  \usetagform{lilleskrift}                       %use the new math numbering layout (command from the mathtools package)
  %\mathtoolsset{showonlyrefs}                   %lad denne være aktiv hvis du vil skjule alle equationnumre der ikke er henvist til (command from the mathtools package)
  \numberwithin{equation}{section}               %ligningsnummerering tager formen (section . nr)
  \renewcommand{\eqref}[1]{(\ref{#1})}           %til at gøre så en reference til en equation stadig er som normalt
  \hfuzz=3pt                                     %overfull hbox under 3pt ignoreres

  %\renewcommand{\thefootnote}{\alph{footnote}}                       %laver fodnoter til bogstaver i stedet for tal    (overtaget af symbol setting i footmisc pakken)
  \renewcommand{\labelitemi}{{\color{KUcolor}$\blacktriangleright$}}  %symbolet der bruges ved itemize (kan også bruge $\vartriangleright$)
  \renewcommand{\labelitemii}{{\color{KUcolor}$\bullet$}}             %symbolet der bruges ved 2. level itemize
  \renewcommand{\labelitemiii}{{\color{KUcolor}$\circ$}}              %symbolet der bruges ved 3. level itemize

  % Start the headers and footers as normal pages (with the function defined for this)
  \normalfancystyle

  % Change the bibliography layout following http://merkel.zoneo.net/Latex/natbib.php
  %\renewcommand{\bibsection}{\chapter*}   %Redefine \bibsection to the desired sectioning command for introducing the list of references. This is normally \section* or \chapter*
  \ifthenelse{\boolean{@smallbib}}{%       %Define \bibfont to be a font declaration, e.g. to apply to the list of references
    \renewcommand\bibfont{\small}}{%         %small font if the smallbib option has been given
    \renewcommand\bibfont{}}                 %normal font if not
  \def\citenumfont{}                       %Define \citenumfont to be a font declaration or command like \itshape or \textit - changes font of cite numbers, not numbers in bibliography!
  
  \ifthenelse{\boolean{@natbib}}{
    \renewcommand\bibnumfmt[1]{[#1]}       %Redefine \bibnumfmt as a command with an argument to format the numbers in the list of references. The default definition is [#1]
    \setlength\bibhang{2em}                %The indentation after the first line of each reference is given by \bibhang; change this with the \setlength command
    \setlength\bibsep{0.8em}               %The vertical spacing between references is set by \bibsep; change this with the \setlength command
  }{\relax}
  
}{
  % Set all the remaining font settings to just default when in draft mode
  \newcommand{\ChaptPartNumFont}  {}  %chapter and part numbers, font is set manually independent of standard font scheme!
  \newcommand{\ChapHeadingFont}   {}  %chapter headings
  \newcommand{\PartHeadingFont}   {}  %part headings
  \newcommand{\AllSectionsFont}   {}  %all text section headers in general
  \newcommand{\PartTOCNumFont}    {}  %TOC: part page number
  \newcommand{\ChapTOCNumFont}    {}  %TOC: chapter page number
  \newcommand{\AllSecTOCNumFont}  {}  %TOC: all text section page numbers
  \newcommand{\PartTOCHeadFont}   {}  %TOC: part title
  \newcommand{\ChapTOCHeadFont}   {}  %TOC: chapter title
  \newcommand{\AllSecTOCHeadFont} {}  %TOC: all text section title
  \captionsetup{ }                    %captions (command from the caption package)
}


% ======================================================================================================================================================
% Do in draft and preprint modes

\ifthenelse{\boolean{@draft} \or \boolean{@preprint} \or \boolean{@alwayscoloredlinks}}
{
  % Make links from the hyperref package visible when using the preprint and draft options
  \hypersetup{colorlinks=true,     %surround the links by color frames (false) or colors the text of the links (true)
              linktoc=page,        %defines which part of an entry in the table of contents is made into a link (none,section,page,all)
              linkcolor=KUcolor,   %color of internal links (sections, pages, etc.)
              citecolor=KUcolor,   %color of citation links (bibliography)
              urlcolor=KUcolor}    %color of URL links (mail, web)
  
}{\relax}


% ======================================================================================================================================================
% Do in papersave mode on top of the normal draft mode

\ifthenelse{\boolean{@usePapersaveLayout}}
{
  % Set the page margins to something much smaller
  \geometry{inner=2cm,outer=1.5cm,top=2cm,bottom=2cm,marginparwidth=1.8cm} %marginparwidth necessary to avoid breaking fixme notes
  
  % Make links from the hyperref package visible when using the preprint and draft options
  \hypersetup{colorlinks=true,     %surround the links by color frames (false) or colors the text of the links (true)
              linktoc=page,        %defines which part of an entry in the table of contents is made into a link (none,section,page,all)
              linkcolor=KUcolor,   %color of internal links (sections, pages, etc.)
              citecolor=KUcolor,   %color of citation links (bibliography)
              urlcolor=KUcolor}    %color of URL links (mail, web)
  
  % Make spacing smaller after chapters
  %\chapterfont{\large}%
  
}{\relax}


% ======================================================================================================================================================
% Allow page breaks over align environments
\allowdisplaybreaks

% Define an 'opposite' of \allowdisplaybreaks to use inside groups, to disallow displaybreaks temporarily
\newcommand{\noallowdisplaybreaks}{\interdisplaylinepenalty=10000} 


% ======================================================================================================================================================
% Alter some LaTeX defaults for better treatment of figures, following http://www-rohan.sdsu.edu/~aty/bibliog/latex/floats.html
% See p.105 of "TeX Unbound" for suggested values. See pp. 199-200 of Lamport's "LaTeX" book for details.

% General parameters, for ALL pages:
\renewcommand{\topfraction}{0.9}	% max fraction of floats at top
\renewcommand{\bottomfraction}{0.8}	% max fraction of floats at bottom

% Parameters for TEXT pages (not float pages):
\setcounter{topnumber}{3}
\setcounter{bottomnumber}{3}
\setcounter{totalnumber}{4}     % 2 may work better
\setcounter{dbltopnumber}{2}    % for 2-column pages
\renewcommand{\dbltopfraction}{0.9}	% fit big float above 2-col. text
\renewcommand{\textfraction}{0.07}	% allow minimal text w. figs

% Parameters for FLOAT pages (not text pages):
\renewcommand{\floatpagefraction}{0.7}	% require fuller float pages

% N.B.: floatpagefraction MUST be less than topfraction !!
\renewcommand{\dblfloatpagefraction}{0.7}	% require fuller float pages
% remember to use [htp] or [htpb] for placement

% Also stop LaTeX from stretching text vertically, when a page break has been deemed necessary despite leaving a lot of whitespace on a page
% This also fixes some of the boxes in chapter heaers not having the exact same height!
\raggedbottom  %instead of the standard \flushbottom 


% ======================================================================================================================================================
% Set a label for the table of contents first page, to use for thumbrefs etc.
\AtBeginDocument{%
  \phantomsection%
  \addtocontents{toc}{\protect\label{contents}}%
}






%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Color definitions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% ======================================================================================================================================================
% Set the main document color depending on the setting from the class

% Check for wanted color scheme name from the function input
\ifthenelse{ \equal{\colorchoice}{red} }{%
  
  % The normal overall university logo and color
  \def\KUcolortextname{red}
  \def\KUcolortextnameCapital{Red}
  \definecolor{KUcolor}{cmyk}{0.29,0.9,0.84,0.3}
  \newcommand{\KUlogo}{layout_images/KUlogo-red.eps}

}{%
  \ifthenelse{ \equal{\colorchoice}{superred} }{%
  
    % The normal overall university logo with a slightly more red color
    \def\KUcolortextname{red}
    \def\KUcolortextnameCapital{Red}
    \definecolor{KUcolor}{cmyk}{0.16,1,1,0.08}
    \newcommand{\KUlogo}{layout_images/KUlogo-superred.eps}
  
  }{%
    \ifthenelse{ \equal{\colorchoice}{green} }{%
    
      % The old science faculty logo and color
      \def\KUcolortextname{green}
      \def\KUcolortextnameCapital{Green}
      \definecolor{KUcolor}{cmyk}{0.78,0.4,0.82,0.35}
      \newcommand{\KUlogo}{layout_images/KUlogo-green.eps}
      
    }{%
      \ifthenelse{ \equal{\colorchoice}{supergreen} }{%
    
        % The old science faculty logo with a slightly more green color
        \def\KUcolortextname{green}
        \def\KUcolortextnameCapital{Green}
        \definecolor{KUcolor}{cmyk}{0.85,0.29,1,0.17}
        \newcommand{\KUlogo}{layout_images/KUlogo-supergreen.eps}
      
      }{%
        \ifthenelse{ \equal{\colorchoice}{newgreen} }{%
        
          % The new science faculty logo with the normal green color (coated version)
          \def\KUcolortextname{green}
          \def\KUcolortextnameCapital{Green}
          \definecolor{KUcolor}{cmyk}{0.73,0.28,0.98,0.13}
          \newcommand{\KUlogo}{layout_images/KUlogo-newgreen.eps}
          
        }{%
          \errmessage{The color (first argument of the choosedocumentcolor macro) should be one of red,superred,green,supergreen,newgreen!}
        }%
      }%
    }%
  }%
}


% ======================================================================================================================================================
% Set colors needed for figures

% For figure frames (these are hidden in the final document!)
\definecolor{figureframecolor}{rgb}{0,1,0}   

% The primary color for figures (illustrations) - if only one color is used, this should be it
\colorlet{figurecolor1}{KUcolor}
\definecolor{KUcolorred}{cmyk}{0.29,0.9,0.84,0.3}

% Also define black as figurecolor0
\colorlet{figurecolor0}{Black}
\def\figurecolorZeroName{black}        
\def\figurecolorZeroNameCapital{Black}

% Set the rest of the figure colors corresponding to the chosen main color
\ifthenelse{ \equal{\colorchoice}{red} \OR \equal{\colorchoice}{superred} }{%

  % If any of the red main colors are chosen
  %\definecolor{GreenKUcolor}{cmyk}{0.85,0.29,1,0.17}     %using a green color that is close to the supergreen KU color, for consistency... 
  \definecolor{GreenKUcolor}{cmyk}{0.73,0.28,0.98,0.13}
  \colorlet{figurecolor2}{CornflowerBlue}   \def\figurecolorTwoName{blue}          \def\figurecolorTwoNameCapital{Blue}          %secondary figure (illustrations) color
  \colorlet{figurecolor3}{Dandelion}        \def\figurecolorThreeName{yellow}      \def\figurecolorThreeNameCapital{Yellow}      %third figure (illustrations) color
  \colorlet{figurecolor4}{GreenKUcolor}     \def\figurecolorFourName{green}        \def\figurecolorFourNameCapital{Green}        %fourth figure (illustrations) color   (used ForestGreen previously)
  \colorlet{figurecolor5}{Purple}           \def\figurecolorFiveName{purple}       \def\figurecolorFiveNameCapital{Purple}       %fifth figure (illustrations) color
  \colorlet{figurecolor6}{LimeGreen}        \def\figurecolorSixName{light green}   \def\figurecolorSixNameCapital{Light green}   %sixth figure (illustrations) color
  \colorlet{figurecolor7}{Periwinkle}       \def\figurecolorSevenName{purple-blue} \def\figurecolorSevenNameCapital{Purple-blue} %seventh figure (illustrations) color
  \colorlet{figurecolor8}{RubineRed}        \def\figurecolorEightName{pink}        \def\figurecolorEightNameCapital{Pink}        %eightth figure (illustrations) color
  \colorlet{figurecolor9}{Black!80!White}   \def\figurecolorNineName{grey}         \def\figurecolorNineNameCapital{Grey}         %ninth figure (illustrations) color
  
}{%
  \ifthenelse{ \equal{\colorchoice}{green} \OR \equal{\colorchoice}{supergreen} \OR \equal{\colorchoice}{newgreen} }{%
    
    % If any of the green main colors are chosen
    \colorlet{figurecolor2}{CornflowerBlue}       \def\figurecolorTwoName{blue}          \def\figurecolorTwoNameCapital{Blue}          %secondary figure (illustrations) color
    \colorlet{figurecolor3}{Dandelion}            \def\figurecolorThreeName{yellow}      \def\figurecolorThreeNameCapital{Yellow}      %third figure (illustrations) color
    \colorlet{figurecolor4}{LimeGreen!70!Yellow}  \def\figurecolorFourName{green}        \def\figurecolorFourNameCapital{Green}        %fourth figure (illustrations) color
    \colorlet{figurecolor5}{Purple}               \def\figurecolorFiveName{purple}       \def\figurecolorFiveNameCapital{Purple}       %fifth figure (illustrations) color
    \colorlet{figurecolor6}{KUcolorred}           \def\figurecolorSixName{red}           \def\figurecolorSixNameCapital{Red}           %sixth figure (illustrations) color
    \colorlet{figurecolor7}{Periwinkle}           \def\figurecolorSevenName{purple-blue} \def\figurecolorSevenNameCapital{Purple-blue} %seventh figure (illustrations) color
    \colorlet{figurecolor8}{RubineRed}            \def\figurecolorEightName{pink}        \def\figurecolorEightNameCapital{Pink}        %eightth figure (illustrations) color
    \colorlet{figurecolor9}{Black!80!White}       \def\figurecolorNineName{grey}         \def\figurecolorNineNameCapital{Grey}         %ninth figure (illustrations) color
    
  }{%
    \errmessage{The color should be one of red,superred,green,supergreen,newgreen!}
  }
}

% setting the color for using showframe with the geometry package (if class is called with that option)
\colorlet{showframe}{figurecolor5}
\makeatletter
\let\org@Gm@pageframes\Gm@pageframes
\renewcommand*{\Gm@pageframes}{%
  \begingroup
    \color{showframe}%
    \org@Gm@pageframes
  \endgroup
}
\makeatother

% ======================================================================================================================================================
% Set color names for automatic mentioning of used colors

% Within sentences, simply the color name
\newcommand{\figurecolorname}[1]{%
  {\ifthenelse{\boolean{@draft}\or\boolean{@papersave}\or\boolean{@preprint}}{\color{KUcolor}}{}%
    \ifthenelse{           \equal{#1}{1} }{\KUcolortextname}{%
      \ifthenelse{         \equal{#1}{2} }{\figurecolorTwoName}{%
        \ifthenelse{       \equal{#1}{3} }{\figurecolorThreeName}{%
          \ifthenelse{     \equal{#1}{4} }{\figurecolorFourName}{%
            \ifthenelse{   \equal{#1}{5} }{\figurecolorFiveName}{%
              \ifthenelse{ \equal{#1}{6} }{\figurecolorSixName}{%
                \ifthenelse{ \equal{#1}{0} }{\figurecolorZeroName}{%
                  {\NeedFix{?????}}
                }%
              }%
            }%
          }%
        }%
      }%
    }%
  }%
}

% At the start of sentences, the color name with the first letter capitalized
\newcommand{\Figurecolorname}[1]{%
  {\ifthenelse{\boolean{@draft}\or\boolean{@papersave}\or\boolean{@preprint}}{\color{KUcolor}}{}%
    \ifthenelse{           \equal{#1}{1} }{\KUcolortextnameCapital}{%
      \ifthenelse{         \equal{#1}{2} }{\figurecolorTwoNameCapital}{%
        \ifthenelse{       \equal{#1}{3} }{\figurecolorThreeNameCapital}{%
          \ifthenelse{     \equal{#1}{4} }{\figurecolorFourNameCapital}{%
            \ifthenelse{   \equal{#1}{5} }{\figurecolorFiveNameCapital}{%
              \ifthenelse{ \equal{#1}{6} }{\figurecolorSixNameCapital}{%
                \ifthenelse{ \equal{#1}{0} }{\figurecolorZeroNameCapital}{%
                  {\NeedFix{?????}}
                }%
              }%
            }%
          }%
        }%
      }%
    }%
  }%
}


% ======================================================================================================================================================
% Set darker and lighter colors of the figure colors

\colorlet{figurecolor1dark}{figurecolor1!40!Black!50!figurecolor1}
\colorlet{figurecolor2dark}{figurecolor2!40!Black!50!figurecolor2}
\colorlet{figurecolor3dark}{figurecolor3!40!Black!50!figurecolor3}
\colorlet{figurecolor4dark}{figurecolor4!40!Black!50!figurecolor4}
\colorlet{figurecolor5dark}{figurecolor5!40!Black!50!figurecolor5}
\colorlet{figurecolor6dark}{figurecolor6!40!Black!50!figurecolor6}
\colorlet{figurecolor7dark}{figurecolor7!40!Black!50!figurecolor7}
\colorlet{figurecolor8dark}{figurecolor8!40!Black!50!figurecolor8}
\colorlet{figurecolor9dark}{figurecolor9!40!Black!50!figurecolor9}

\colorlet{figurecolor1light}{figurecolor1!40!White}
\colorlet{figurecolor2light}{figurecolor2!40!White}
\colorlet{figurecolor3light}{figurecolor3!40!White}
\colorlet{figurecolor4light}{figurecolor4!40!White}
\colorlet{figurecolor5light}{figurecolor5!40!White}
\colorlet{figurecolor6light}{figurecolor6!40!White}
\colorlet{figurecolor7light}{figurecolor7!40!White}
\colorlet{figurecolor8light}{figurecolor8!40!White}
\colorlet{figurecolor9light}{figurecolor9!40!White}


% ======================================================================================================================================================
% Set colors needed for the overall document

\definecolor{chap_part_framecolor}{cmyk}{0.17,0.13,0.12,0.00}  %color of the boxes around chapter and part headings 
\definecolor{tocdotcolor}{cmyk}{0.24,0.21,0.20,0.50}           %color of the dots in the ToC/LoF/LoT/LoA parts

%\colorlet{tableheadercolor}{KUcolor!15}                       %color for table header rows              % values used for my MSc thesis (using the green icon color scheme)
%\colorlet{tableheadercolor2}{figurecolor2!15}                 %color for secondary table header rows    %     -- || --
%\colorlet{tableheadercolor}{figurecolor2!15}                  %color for table header rows              % values used for my PhD thesis (initially, using the red icon color scheme)
%\colorlet{tableheadercolor2}{figurecolor1!10}                 %color for secondary table header rows    %     -- || --
\colorlet{tableheadercolor}{figurecolor2light}                 %color for table header rows              % values used for my PhD thesis
\colorlet{tableheadercolor2}{figurecolor1light}                %color for secondary table header rows    %     -- || --

\definecolor{CommentColor}{cmyk}{0.72,0.39,0,0}                %color to be used for comments throughout the text
\definecolor{NeedFixColor}{cmyk}{0,0.66,1,0}                   %color to be used for text that need to be changed, or has not yet been filled out
\definecolor{MScrefColor}{cmyk}{0.97,0,0.37,0.12}              %color to show that there is a reference to my master's thesis - although only shown in non-final formats or if highlightrefs is set!


% ======================================================================================================================================================
% Set colors used repeatedly in instrument scetches

\def\beamcolor{figurecolor2}
\def\slitcolor{Black}
\def\collimatorcolor{Black!50!White}
\def\beamstopcolor{Black}
\def\monitorcolor{figurecolor5}
\def\absorbercolor{figurecolor6}
\def\filtercolor{figurecolor6}          \def\filtercolorlight{figurecolor6light}
\def\monochromatorcolor{figurecolor1}   \def\monochromatorcolorlight{figurecolor1light}    \def\monochromatorcolorNUM{1}
\def\analysercolor{figurecolor1}        \def\analysercolorlight{figurecolor1light}         \def\analysercolorNUM{1}
\def\samplecolor{figurecolor3}          \def\samplecolorlight{figurecolor3light}           \def\samplecolorNUM{3}
\def\guidecolor{Gray!50!figurecolor4}
\def\detectorcolor{figurecolor6}        \def\detectorcolorlight{figurecolor6light}         \def\detectorcolorNUM{6}



%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Figure macros
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% ======================================================================================================================================================
% To put in frames around PSTricks figures (requires figureframecolor to be set)

\newcommand{\PSTricksFigureFrame}[2]{%
  \ifthenelse{\boolean{@draft} \OR \boolean{@preprint} \OR \boolean{@papersave}}{%
    %\psframe[linecolor=figureframecolor!20!White,linestyle=dashed,linewidth=2pt](#1)(#2)   % The draft frame
    \psframe[linecolor=figureframecolor!50!White,linestyle=dashed,dash=\standardsupertightdash,linewidth=0.5pt](#1)(#2)
  }{}
  %\psframe[linecolor=Black!20!White,linestyle=solid,linewidth=0.5pt,dimen=inner](#1)(#2) % A frame for the final version too
}

\newcommand{\showonlyindraft}[1]{%
  \ifthenelse{\boolean{@draft} \OR \boolean{@preprint} \OR \boolean{@papersave}}{%
    #1
  }{}
}

\newcommand{\highlightindraft}[1]{%
  \ifthenelse{\boolean{@draft} \OR \boolean{@preprint} \OR \boolean{@papersave}}{%
    {\color{figurecolor1} #1}%
  }{%
    #1%
  }%
}


% ======================================================================================================================================================
% Linewidths used in PSTricks figures

\newcommand{\psaxeslinewidth}{0.5pt}            %linewidth of axes when manually making plots
\newcommand{\psaxeslinewidthPLUS}{0.6pt}        %if I want to overlap the axes very slightly (for example in the SC timeline figure)
\newcommand{\psaxesarrowinset}{0.1}             %arrowinset for manual axes
\newcommand{\psaxesarrowsize}{2pt 2.5}          %arrowsize for manual axes
\newcommand{\psaxesarrowlength}{1.2}            %arrowlength for manual axes

\newcommand{\standarddash}{4pt 3pt}             %standard dash setting for lines in illustrations
\newcommand{\standardtightdash}{3pt 2pt}        %tight dash setting for lines in illustrations
\newcommand{\standardsupertightdash}{2pt 1pt}   %super tight dash setting for lines in illustrations
\psset{dash=\standarddash}

\newcommand{\standardgriddot}{2pt}              %standard dot distance for dotted lines used as grids (made to be the same as in MATLAB figures)
\psset{dotsep=\standardgriddot}

\newcommand{\psarrowinset}{0.2}                 %standard arrowinset for arrows in illustrations
\newcommand{\psarrowsize}{2pt 2.5}              %standard arrowsize for arrows in illustrations
\newcommand{\psarrowlength}{1.2}                %standard arrowlength for arrows in illustrations
\psset{arrowinset=\psarrowinset,arrowsize=\psarrowsize,arrowlength=\psarrowlength}

\newcommand{\psarrowSMALLinset}{0.1}            %small arrowinset for arrows in illustrations
\newcommand{\psarrowSMALLsize}{1.5pt 1.5}       %small arrowsize for arrows in illustrations
\newcommand{\psarrowSMALLlength}{0.7}           %small arrowlength for arrows in illustrations

\newcommand{\standardLWtiny}{0.2pt}             %standard linewidth (tiny)
\newcommand{\standardLWsmall}{0.5pt}            %standard linewidth (small)
\newcommand{\standardLW}{1.2pt}                 %standard linewidth (normal)
\newcommand{\standardLWbig}{1.5pt}              %standard linewidth (big)
\newcommand{\standardLWhuge}{2.5pt}             %standard linewidth (huge)
\psset{linewidth=\standardLW}


% ======================================================================================================================================================
% To manually set ticks in PSTricks-made graphs, so they all have the same length and size for all figures

\def\ticksize{3.5pt}

\newcommand\xTick[1][Black]{      \psline[linewidth=\psaxeslinewidth,linecolor=#1](0pt,0pt)(0pt,\ticksize) }
\newcommand\xTickminus[1][Black]{ \psline[linewidth=\psaxeslinewidth,linecolor=#1](0pt,0pt)(0pt,-\ticksize) }
\newcommand\yTick[1][Black]{      \psline[linewidth=\psaxeslinewidth,linecolor=#1](0pt,0pt)(\ticksize,0pt) }
\newcommand\yTickminus[1][Black]{ \psline[linewidth=\psaxeslinewidth,linecolor=#1](0pt,0pt)(-\ticksize,0pt) }

\def\minorticksize{1.75pt}

\newcommand\xTickminor[1][Black]{      \psline[linewidth=\psaxeslinewidth,linecolor=#1](0pt,0pt)(0pt,\minorticksize) }
\newcommand\xTickminorminus[1][Black]{ \psline[linewidth=\psaxeslinewidth,linecolor=#1](0pt,0pt)(0pt,-\minorticksize) }
\newcommand\yTickminor[1][Black]{      \psline[linewidth=\psaxeslinewidth,linecolor=#1](0pt,0pt)(\minorticksize,0pt) }
\newcommand\yTickminorminus[1][Black]{ \psline[linewidth=\psaxeslinewidth,linecolor=#1](0pt,0pt)(-\minorticksize,0pt) }


% ======================================================================================================================================================
% Reference and labelling commands

%\newcommand{\subcaptioninside}[1]{{\sffamily({\bfseries{#1}})}}  %used to label and refer to subfigures
\newcommand{\subcaptioninsideNOPARENTHESES}[1]{{\bfseries{#1}}}  %used to label and refer to subfigures (this is more internally used)
\newcommand{\subcaptioninside}[1]{(\subcaptioninsideNOPARENTHESES{#1})}  %used to label and refer to subfigures

%\newcommandx{\loa}[3][1,2,3={}]{\nomenclature[#3]{#1}{#2}}      %add something to the list of abbreviations - the third optional input is for an optional sorting-version of the input
%\newcommand{\loa}[2]{\nomenclature[1#1]{#1}{#2}}      %add something to the list of abbreviations
%\newcommand{\loaSORT}[3]{\nomenclature[1#3]{#1}{#2}}      %add something to the list of abbreviations - the third input is for an optional sorting-version of the input

%\newcommand{\loa}[2]{\nomenclature{#1}{#2}}      %add something to the list of abbreviations
\newcommand{\loaSORT}[3]{\nomenclature{#1}{#2}}      %add something to the list of abbreviations - the third input is for an optional sorting-version of the input

\newcommand{\loaOLD}[2]{%   add something to the list of abbreviations, but in a smart way for grouping with the first letter!
  \StrLeft{#1}{1}[\ThisLetter]%
  \nomenclature[\ThisLetter]{#1}{#2}%
  \label{nompage.\thepage}%  <-- won't work cleanly for duplicates
}

% include optional sorting now, so I can use special words, too
% example of use:
%   \loa{AFM}{Antiferromagnetism}
%   \loa[p1]{\SG{P1}}{The first space group}
\NewDocumentCommand{\loa}{ O{} m m }{%
  % #1 = optional sort text
  % #2 = displayed abbreviation
  % #3 = description
  % If no optional sort key is given, use the displayed text
  \unskip
    %{\color{Red}\bfseries{LOA!}}%  used for debugging
    \def\SortText{#1}%
    % Use displayed text if no explicit sort text given
    \ifx\SortText\empty%
      \edef\SortText{#2}%
    \fi%
    % First letter for grouping
    \StrLeft{\SortText}{1}[\ThisLetter]%
    % Full sort key: group + actual sorting text
    \nomenclature[\ThisLetter\SortText]{#2}{#3}%
    \label{nompage.\thepage}%
  \ignorespaces
} 


% ======================================================================================================================================================
% Functions to standardize some of my PSTricks things in figures

% set the color that is used instead of white during draft looks
\ifthenelse{\boolean{@draft} \OR \boolean{@preprint} \OR \boolean{@papersave}}{%
  \def\draftcolor{figureframecolor!20!White}
}{
  \def\draftcolor{White}
}

% A function to make a simple consistent white contour around a piece of text, assumed to be inside of a PSTricks environment
% Use:  \contouredtext[<opacity>]{<text>}      <opacity> defaults to 0.5 if omitted
\newcommand\contouredtext[2][0.5]{%
  \begingroup%
    %\contournumber{270}%
    \setbox0=\hbox{#2}% measure natural size and baseline
    \leavevmode%
    \rlap{%rlap lets you overlay the contour without contributing size 
      \pscharpath[
        fillstyle=solid,
        fillcolor=Black,
        linestyle=solid,
        linecolor=\draftcolor,
        linewidth=0.3ex,%    before, I had   linewidth=2pt, but that didn't scale with the text
        strokeopacity=#1
      ]{\copy0}%
    }%
    \box0%now output the real text box so the "hitbox" is correct
  \endgroup%
}

% Background box version of \contouredtext
% Use: \contouredtextBOX[<opacity>]{<text>}
\newcommand\contouredtextBOX[2][0.5]{%
  \begingroup%
    \setbox0=\hbox{#2}% measure natural size and baseline
    \leavevmode%
    \rlap{%
      \psframebox[
        fillstyle=solid,
        fillcolor=\draftcolor,
        opacity=#1,
        linewidth=0pt,
        linestyle=none,
        linecolor=\draftcolor,
        strokeopacity=#1,
        framesep=0pt
      ]{\copy0}%
    }%
    \box0%
  \endgroup%
}

% A function to make a nice legend box, with a transparent white fill
\newcommand\legendbox[3][0.75]{%
  % \legendbox[<opacity>]{xmin,ymin}{xmax,ymax}
  % <opacity> defaults to 0.75 if omitted - set to 0 if you want no fill
  \pscustom[linestyle=solid,linecolor=Black!30!White,linewidth=\psaxeslinewidth,fillstyle=solid,fillcolor=\draftcolor,opacity=#1]{ \psframe[linestyle=none](#2)(#3)  }
}


% ======================================================================================================================================================
% To nicely insert subfigure labels on includegraphics pictures, with an overlapping little circle
% Use as \insertlabelC{width}{height}{letter}{letter_move_coordinates}{path_to_file}{option}{frame}

\newcommand{\insertlabelC}[7]{\insertlabelCWITHEXTRACODEandParenthesesOption{#1}{#2}{#3}{#4}{#5}{#6}{#7}{}{noparentheses}}
\newcommand{\insertlabelCparentheses}[7]{\insertlabelCWITHEXTRACODEandParenthesesOption{#1}{#2}{#3}{#4}{#5}{#6}{#7}{}{parentheses}}

\newcommand{\insertlabelCWITHEXTRACODE}[8]{\insertlabelCWITHEXTRACODEandParenthesesOption{#1}{#2}{#3}{#4}{#5}{#6}{#7}{#8}{noparentheses}}
\newcommand{\insertlabelCWITHEXTRACODEandParenthesesOption}[9]{%           
 \psset{unit=1cm}
 \begin{pspicture*}(0,0)(#1,#2)
  \rput[lb](0,0){\includegraphics[#6]{#5}}
  \ifthenelse{\equal{#7}{frame}}{\psframe[style=TGreen](0,0)(#1,#2)}{}
  \rput(#4){
    \rput(0,#2){
      \pscircle[linecolor=overlapcolor,fillstyle=solid,fillcolor=overlapcolor](0,0){0.7em} }
      % pick whether to have parentheses around the subfigure label or not
      \ifthenelse{\equal{#9}{parentheses}}%
        {\rput(0,#2){\subcaptioninside{#3}}}%
        {\rput(0,#2){\subcaptioninsideNOPARENTHESES{#3}}}
    }
  % extra code input in the end
  #8
 \end{pspicture*}%
 }%


% ======================================================================================================================================================
% To nicely insert text labels in subfigures, on top of includegraphics pictures, with an overlapping little area
% Use as \insertlabeltext{width}{height}{text}{text_move_coordinates}{path_to_file}{option}{frame}

\newcommand{\insertlabeltext}[7]{%           
 \psset{unit=1cm}
 \begin{pspicture*}(0,0)(#1,#2)
  \rput[lb](0,0){\includegraphics[#6]{#5}}
  \ifthenelse{\equal{#7}{frame}}{%
    \psframe[style=TGreen](0,0)(#1,#2)
  }{}%
  \rput(#4){
    \rput(0,#2){ 
      %\pscircle[linecolor=overlapcolor,fillstyle=solid,fillcolor=overlapcolor](0,0){0.7em}
      }
    \rput[l](0,#2){\psframebox*[framesep=3pt,cornersize=absolute,linearc=0.15]{\small #3}} }
 \end{pspicture*}%
 }%


% ======================================================================================================================================================
% To insert little labels with a white outline inside of a figure, as a simple uput with an angle, optionally showing a dot on the zero-point 
% Use as \labelinsidefigure{xpos}{ypos}{angle}{label}{showdot or not}
\newcommand\labelinsidefigure[5]{%
  \ifthenelse{\equal{#5}{showdot}}{\rput(#1,#2){\psdot[linecolor=Red,dotsize=1mm]}}{}  % only draw the dot if #5 is exactly "showdot"
  %\uput{2mm}[#3](#1,#2){\pscharpath[fillstyle=solid,fillcolor=Black,linecolor=White,linewidth=2pt]{\small{#4}}}
  \uput{2mm}[#3](#1,#2){\small{\contouredtext[0.8]{#4}}}
}



% ======================================================================================================================================================
% When adding \overline to numbers inside of figure labels (such as in the colormaps in the TriCS chapter, for PJR), using a macron (\=) instead will 
% allow for the outline around the letters to also work on the line. Using just the \overline command, the line is ignored by pst-text. I define the
% macron as the macro \textoverline{} to keep things easy to remember!
% Based on https://tex.stackexchange.com/questions/263549/how-can-you-make-a-macron-less-wide

\newlength\tmp
\newcommand{\smartmacron}[1]{%
   \settowidth{\tmp}{.#1.}%   %the periods make the macron a bit wider than standard, which I want for my number overlines
   \makebox[\tmp][c]{%
      \rule[1.2ex]{0.6\tmp}{0.035em}%  %standard size macron
   }\kern-\tmp#1%
}

%\let\=\smartmacron
% uh, so, yeah the smartmacron doesn't get recognized by the pst-text either, I will have to add the white underlying line manually later...

% change real and imaginary \Re and \Im to look nicer
\renewcommand{\Re}{\mathcal{R}}
\renewcommand{\Im}{\mathcal{I}}

% and then just because it's awesome:
\RequirePackage{coffeestains}
  % How to use the coffestain function:
  % \coffeestainA{alpha}{scale}{angle}{xoff}{yoff}   % 270? circle stain with two tiny splashes
  % \coffeestainB{alpha}{scale}{angle}{xoff}{yoff}   % 60? circle stain
  % \coffeestainC{alpha}{scale}{angle}{xoff}{yoff}   % two splashes with light colours, 
  % \coffeestainD{alpha}{scale}{angle}{xoff}{yoff}   % a colourful twin splash, 
  %   alpha is transparency factor, between 0 and 1
  %   scale is scale factor, standard is scale = 1
  %   angle is angle of the stain, relative to its center, in degrees between 0 and 360
  %   the position relative to the centre of the page is given by x and y offsets, xoff and yoff, using units
  %\coffeestainA{0.3}{0.85}{15}{3cm}{-1.3cm}
  \def\CoffeStainOnNextPartQuotePage{false}




% ======================================================================================================================================================
% Functionality to highlight \ref, \cref and \vref (and related) uses when the highlightrefs flag has been set

% Set the highlight colors to use
\definecolor{draftrefbg}{RGB}{255,200,200}           %light red     (standard \ref, \pageref, etc.)
\definecolor{DraftGreenRefColor}{RGB}{200,255,200}   %light green   (varioref and cpageref)
\definecolor{DraftYellowRefColor}{RGB}{255,240,180}  %light yellow  (cleveref only)
\definecolor{DraftRedRefColor}{RGB}{255,200,200}     %light red     ()
\definecolor{DraftBlueRefColor}{RGB}{200,200,255}    %light blue    (citations)

% This simply places a colored block in the background, which fades away at the end
\newcommand{\HighlightFade}[2][1.6em]{%
  \textcolor{#2}{\rule{#1}{2ex}}%
  \textcolor{#2!95}{\rule{0.40em}{2ex}}%
  \textcolor{#2!85}{\rule{0.40em}{2ex}}%
  \textcolor{#2!80}{\rule{0.40em}{2ex}}%
  \textcolor{#2!75}{\rule{0.20em}{2ex}}%
  \textcolor{#2!70}{\rule{0.20em}{2ex}}%
  \textcolor{#2!65}{\rule{0.20em}{2ex}}%
  \textcolor{#2!60}{\rule{0.20em}{2ex}}%
  \textcolor{#2!55}{\rule{0.20em}{2ex}}%
  \textcolor{#2!50}{\rule{0.20em}{2ex}}%
  \textcolor{#2!45}{\rule{0.15em}{2ex}}%
  \textcolor{#2!40}{\rule{0.15em}{2ex}}%
  \textcolor{#2!35}{\rule{0.15em}{2ex}}%
  \textcolor{#2!30}{\rule{0.15em}{2ex}}%
  \textcolor{#2!25}{\rule{0.15em}{2ex}}%
  \textcolor{#2!20}{\rule{0.15em}{2ex}}%
  \textcolor{#2!15}{\rule{0.15em}{2ex}}%
  \textcolor{#2!10}{\rule{0.15em}{2ex}}%
  \textcolor{#2!5}{\rule{0.15em}{2ex}}%
}
\newcommand{\HighlightFadeShort}[1]{\HighlightFade[0.1em]{#1}}
\newcommand{\HighlightFadeLong}[1]{\HighlightFade[5.1em]{#1}}

% Functions to actually place the fading highlight under the text (short and long versions, too)
\DeclareRobustCommand{\HighlightRef}[2][draftrefbg]{\leavevmode\rlap{\smash{\raisebox{-0.45ex}{\HighlightFade{#1}}}}#2}
\DeclareRobustCommand{\HighlightRefShort}[2][draftrefbg]{\leavevmode\rlap{\smash{\raisebox{-0.45ex}{\HighlightFadeShort{#1}}}}#2}
\DeclareRobustCommand{\HighlightRefLong}[2][draftrefbg]{\leavevmode\rlap{\smash{\raisebox{-0.45ex}{\HighlightFadeLong{#1}}}}#2}

% Individual helper functions for the different color choices (short and long versions, too)
\DeclareRobustCommand{\HighlightRefYellow}[1]{\HighlightRef[DraftYellowRefColor]{#1}}
\DeclareRobustCommand{\HighlightRefGreen}[1]{\HighlightRef[DraftGreenRefColor]{#1}}
\DeclareRobustCommand{\HighlightRefGreenLong}[1]{\HighlightRefLong[DraftGreenRefColor]{#1}}
\DeclareRobustCommand{\HighlightRedRef}[1]{\HighlightRef[DraftRedRefColor]{#1}}
\DeclareRobustCommand{\HighlightRefBlue}[1]{\HighlightRefLong[DraftBlueRefColor]{#1}}
\DeclareRobustCommand{\HighlightRefBlueShort}[1]{\HighlightRefShort[DraftBlueRefColor]{#1}}

% Avoid PDF bookmarks containing raw colorbox junk or warnings (note that this should only be done if hyperref is loaded!)
\pdfstringdefDisableCommands{%
  \def\HighlightRef#1{}%
  \def\HighlightRefShort#1{}%
  \def\HighlightRefLong#1{}%
  \def\HighlightRefYellow#1{}%
  \def\HighlightRefGreen#1{}%
  \def\HighlightRefGreenLong#1{}%
  \def\HighlightRedRef#1{}%
  \def\HighlightRefBlue{}%
  \def\HighlightRefBlueShort{}%
}%

% Now, patch relevant macros, when the highlightrefs flag has actually been set in the class call
\ifthenelse{\boolean{@highlightrefs}}{%
  % Save patched versions (SK has already modified them at this point)
  \let\SKoldcref\cref
  \let\SKoldCref\Cref
  \let\SKoldcrefrange\crefrange
  \let\SKoldCrefrange\Crefrange
  \let\SKoldnamecrefs\namecrefs
  \let\SKoldvref\vref
  \let\SKoldVref\Vref
  \let\SKoldvrefrange\vrefrange
  \let\SKoldVrefrange\Vrefrange
  \let\SKoldcpageref\cpageref
  \let\SKoldvpageref\vpageref
  
  % Now wrap all of them
  \renewcommand{\cref}[1]{\HighlightRefYellow{\SKoldcref{#1}}}
  \renewcommand{\Cref}[1]{\HighlightRefYellow{\SKoldCref{#1}}}
  \RenewDocumentCommand{\crefrange}{mm}{\HighlightRefYellow{\SKoldcrefrange{#1}{#2}}}
  \RenewDocumentCommand{\Crefrange}{mm}{\HighlightRefYellow{\SKoldCrefrange{#1}{#2}}}
  \RenewDocumentCommand{\namecrefs}{m}{\HighlightRefYellow{\SKoldnamecrefs{#1}}}
  \RenewDocumentCommand{\vrefrange}{mm}{\HighlightRefGreenLong{\SKoldvrefrange{#1}{#2}}}
  \RenewDocumentCommand{\Vrefrange}{mm}{\HighlightRefGreenLong{\SKoldVrefrange{#1}{#2}}}
  \renewcommand{\vref}[1]{\HighlightRefGreenLong{\SKoldvref{#1}}}
  \renewcommand{\Vref}[1]{\HighlightRefGreenLong{\SKoldVref{#1}}}
  \RenewDocumentCommand{\cpageref}{m}{\HighlightRefGreen{\SKoldcpageref{#1}}}
  \renewcommand{\vpageref}[2][]{\HighlightRefGreen{\SKoldvpageref[#1]{#2}}}
  
  % It seems that some of these are patched by showkeys later, so push these to the beginning of the document
  \AfterEndPreamble{%\AtBeginDocument{
    % I needed to use AfterEndPreamble instead of AtBeginDocument, to force these commands to be done AFTER the showkeys package does things
    % However, this DOES kill the actual showkeys labels for these commands, now - but for some reason it works fine with the citation ones below...
    \let\SKoldref\ref
    \let\SKoldpageref\pageref
    \let\SKoldeqref\eqref
    
    \renewcommand{\ref}[1]{\HighlightRedRef{\SKoldref{#1}}}
    \renewcommand{\pageref}[1]{\HighlightRedRef{\SKoldpageref{#1}}}
    \RenewDocumentCommand{\eqref}{m}{\HighlightRedRef{\SKoldeqref{#1}}}
    
    % If you want to do a \ref with no highlighting (used in ToF, ToT, thumbindexes, and listofpublications, for example)
    \newcommand{\refNoHighlight}[1]{\SKoldref{#1}}
    \newcommand{\pagerefNoHighlight}[1]{\SKoldpageref{#1}}
  }
  
  % Also add highlights for citing commands!
  \AfterEndPreamble{%\AtBeginDocument{%
    % Save citation commands (this assumes bibtex command use)
    %\let\SKoldtextcite\textcite
    %\let\SKoldparencite\parencite
    %\let\SKoldcite\cite
    % Save citation commands (this assumes natbib command use)
    \let\SKoldcite\cite
    \let\SKoldcitep\citep
    \let\SKoldcitet\citet
    
    % Highlight citations 
    %\RenewDocumentCommand{\textcite}{O{} O{} m}{\HighlightRefBlue{\SKoldtextcite[#1][#2]{#3}}}
    %\RenewDocumentCommand{\parencite}{O{} O{} m}{\HighlightRefBlue{\SKoldparencite[#1][#2]{#3}}}
    %\RenewDocumentCommand{\cite}{O{} O{} m}{\HighlightRefBlueShort{\SKoldcite[#1][#2]{#3}}}
    \renewcommand{\cite}[2][]{\HighlightRefBlueShort{\SKoldcite[#1]{#2}}}
    \renewcommand{\citep}[2][]{\HighlightRefBlue{\SKoldcitep[#1]{#2}}}
    \renewcommand{\citet}[2][]{\HighlightRefBlue{\SKoldcitet[#1]{#2}}}
    
    % if you want to do a \cite with no highlighting (not actually used internally anywhere, just here for completeness)
    \newcommand{\citeNoHighlight}[1]{\SKoldcite{#1}}
  }
  
}{% 
  % These commands are used here and there to have references with no highligting - but when we don't have highlighting on, they are just simple:
  \newcommand{\refNoHighlight}[1]{\ref{#1}}
  \newcommand{\pagerefNoHighlight}[1]{\pageref{#1}}
  \newcommand{\citeNoHighlight}[1]{\cite{#1}}
  % In case you run a compile without highlighting, after another run WITH highlighting, these need to be defined to avoid errors from the previous aux file content:
  \let\SKoldref\ref
  \let\SKoldpageref\pageref
  \let\SKoldeqref\eqref
}


% Create a macro to place a legend and description on what options was used for the compile of the document, showing the highlight legend, flags called, etc.
\newcommand{\this}[1]{{\color{KUcolor}\bfseries{#1}}}%
\newcommand{\notthis}[1]{{\color{Black!30!White}{#1}}}%
\newcommand{\PlaceClassLegend}[1][2cm]{%
  \AddToShipoutPictureFG*{%
    \overfullrule=0pt % <-- turn off black bars locally
    \AtPageLowerLeft{%
      \raisebox{#1}{%
        \hspace{1.3cm}%
        \vbox{%
          \ifthenelse{\boolean{@preprint} \OR \boolean{@draft} \OR \boolean{@papersave} \OR \boolean{@highlightrefs} \OR \boolean{@showfxnotes}}{%
            {\footnotesize
            \rowcolors{1}{White!95!Black}{White!95!Black}
            \begin{tabularx}{18.5cm}{Xp{0.98\textwidth}}
              %\toprule
                \rowcolor{KUcolor!30!White}
                \multicolumn{2}{c}{\small{\bfseries Class options used on this compile}~~~~\footnotesize(this table only shows because one or more of {\ttfamily highlight/notes/draft/preprint} are active!)} \\[1mm]
              \midrule
                Drafting and layout options:&\mbox{}%
                  {\ttfamily \ifthenelse{\boolean{@final}}{\this{final}/\notthis{preprint}/\notthis{draft}/\notthis{papersave}}%
                            {\ifthenelse{\boolean{@preprint}}{\notthis{final}/\this{preprint}/\notthis{draft}/\notthis{papersave}}%
                            {\ifthenelse{\boolean{@draft}}{\notthis{final}/\notthis{preprint}/\this{draft}/\notthis{papersave}}%
                            {\ifthenelse{\boolean{@papersave}}{\notthis{final}/\notthis{preprint}/\notthis{draft}/\this{papersave}}%
                               {???}}}}} %
                  sets the document look%
                  \ifthenelse{\boolean{@useDraftLayout}}{%
                  (using \ifthenelse{\boolean{@useFinalLayout}}{final layout}%
                         {\ifthenelse{\boolean{@useDraftLayout}}{draft layout}%
                         {\ifthenelse{\boolean{@usePapersaveLayout}}{papersave layout}%
                            {???}}} internally to set elements). %
                            }{. }%
                  \ifthenelse{\boolean{@draftfigures}}{{\ttfamily\this{draftfigures}} is used for faster compile. }{}%
                  \ifthenelse{\boolean{@showlayout}}{{\ttfamily\this{showlayout}} is used to show layout elements. }{}%
                  \ifthenelse{\boolean{@usethumbindexes}}{{\ttfamily\this{thumbindexes}} is used to place thumb indexes\ifthenelse{\boolean{@draft}\OR\boolean{@papersave}}%
                                                                                                                                   {, but this option is ignored because of the {\ttfamily \ifthenelse{\boolean{@draft}}{draft}{papersave}} option!}%
                                                                                                                                   { and their overview pages.} }{}%
                  \ifthenelse{\boolean{@usemovemarginsin}}{{\ttfamily\this{movemarginsin}} is used to move everything inwards on the page, for printers where thumb indexes might be cut off otherwise. }{}%
                  \ifthenelse{\boolean{@frontmatterintoc}}{{\ttfamily\this{frontmatterintoc}/\notthis{nofrontmatterintoc}}}{{\ttfamily\notthis{frontmatterintoc}/\this{nofrontmatterintoc}}}
                      is set, so front matter elements are %
                      \ifthenelse{\boolean{@frontmatterintoc}}{}{not }%
                      shown in the ToC. %
                  \ifthenelse{\boolean{@showsubsubsectionsintoc}}{{\ttfamily\this{showsubsubsectionsintoc}} is used to show subsubsections in the Toc. }{}%
                  \ifthenelse{\boolean{@smallbib}}{{\ttfamily\this{smallbib}} is used to lower the font size in the Bibliography. }{}%
                  \ifthenelse{\boolean{@showsubbibsintoc}}{{\ttfamily\this{showsubbibsintoc}} is used to show the subsections from the Bibliography in the ToC. }{}%
                \unskip\\
                
                Language settings:&\mbox{}%
                  {\ttfamily \ifthenelse{\boolean{@english}}{\this{english}/\notthis{danish}}{\ifthenelse{\boolean{@danish}}{\notthis{english}/\this{danish}}{???}}} is used to name internal elements and control hyphenation. 
                  {\ttfamily \ifthenelse{\boolean{@natbib}}{\this{natbib}/\notthis{biblatex}}{\ifthenelse{\boolean{@biblatex}}{\notthis{natbib}/\this{biblatex}}{???}}} is used to typeset citations. 
                  {\ttfamily \ifthenelse{\boolean{@shortxrefs}}{\this{shortrefs}/\notthis{longrefs}}{\ifthenelse{\boolean{@longxrefs}}{\notthis{shortrefs}/\this{longrefs}}{???}}} 
                     and
                     {\ttfamily \ifthenelse{\boolean{@lowerxrefs}}{\this{lowerrefs}/\notthis{upperrefs}}{\ifthenelse{\boolean{@upperxrefs}}{\notthis{lowerrefs}/\this{upperrefs}}{???}}} 
                     tells {\ttfamily cleveref} to use 
                     \ifthenelse{\boolean{@shortxrefs}}{short}{\ifthenelse{\boolean{@longxrefs}}{long}{???}} and 
                     \ifthenelse{\boolean{@lowerxrefs}}{un-capitalised}{\ifthenelse{\boolean{@upperxrefs}}{capitalised}{???}} 
                     reference names. 
                \unskip\\
                
                Color settings:&\mbox{}%
                  {\ttfamily \ifthenelse{\boolean{@usecolorUCPH}}{\this{UCPH}/\notthis{BrightUCPH}/\notthis{OldScience}/\notthis{BrightOldScience}/\notthis{Science}}%
                            {\ifthenelse{\boolean{@usecolorBrightUCPH}}{\notthis{UCPH}/\this{BrightUCPH}/\notthis{OldScience}/\notthis{BrightOldScience}/\notthis{Science}}%
                            {\ifthenelse{\boolean{@usecolorOldScience}}{\notthis{UCPH}/\notthis{BrightUCPH}/\this{OldScience}/\notthis{BrightOldScience}/\notthis{Science}}%
                            {\ifthenelse{\boolean{@usecolorBrightOldScience}}{\notthis{UCPH}/\notthis{BrightUCPH}/\notthis{OldScience}/\this{BrightOldScience}/\notthis{Science}}%
                            {\ifthenelse{\boolean{@usecolorScience}}{\notthis{UCPH}/\notthis{BrightUCPH}/\notthis{OldScience}/\notthis{BrightOldScience}/\this{Science}}%
                               {???}}}}}} %
                     is picked as the document color scheme and logo option. %
                  \ifthenelse{\boolean{@alwayscoloredlinks}}{{\ttfamily \this{colorlinks}} makes sure that all links in the document are colored. }{}%
                \unskip\\
                
                Highlights and markers:&\mbox{}%
                  \ifthenelse{\boolean{@highlightrefs}}{{\ttfamily \this{highlightrefs}} is used to highlight references with colors (see the table below for a legend). }{}%
                  \ifthenelse{\boolean{@showfxnotes}\AND\boolean{@final}}{{\ttfamily \this{showfxnotes}} is used to show notes from the {\ttfamily fixme} package, even though the layout is set to {\ttfamily final}. }{}
                \unskip\\[1mm]
              %\bottomrule
                  %showsubbibsintoc  will be set to true if wanting to show bibliography sections in the ToC
                  %showsubsubsectionsintoc  will be set to true if subsubsections should also be shown in the ToC (not just up to subsections)
                  %smallbib  will be set to true if printing bibliography with smaller font in final layout
                  %frontmatterintoc  will be set to true if showing the front matter sections in the table of contents
                  % MAKE A FLAG TO HIDE FIRSTCITES?
            \end{tabularx}
            \rowcolors{1}{}{}}%
          }{}%

          \ifthenelse{\boolean{@highlightrefs}}{%
            \vspace{4mm}
            {\footnotesize
            \rowcolors{1}{White!95!Black}{White!95!Black}
            \begin{tabularx}{18.5cm}{rlX}
              %\toprule
                \rowcolor{KUcolor!30!White}
                \multicolumn{3}{c}{\small{\bfseries Legend for highlights throughout document}~~~~\footnotesize(class option {\ttfamily highlightrefs})}\\[1mm]
              \midrule
                standard references (discouraged):&
                  \HighlightRedRef{1.2}&
                  {\ttfamily\textbackslash ref, \textbackslash pageref, \textbackslash eqref}\\%[-1mm]
                {\ttfamily cleveref} used alone (does smart-naming, but not page-aware):&
                  \HighlightRefYellow{Fig.~1.2}&
                  {\ttfamily\textbackslash cref, \textbackslash Cref}\\%[-1mm]
                {\ttfamily varioref} (page-aware, uses {\ttfamily cleveref} internally here):&
                  \HighlightRefGreen{Fig.~1.2 on the next page}&
                  {\ttfamily\textbackslash vref, \textbackslash Vref, \textbackslash cpageref}\\%[-1mm]
                referenced ranges:&
                  \HighlightRefGreenLong{Figs.~1.2--1.4}&
                  {\ttfamily\textbackslash crefrange, \textbackslash Crefrange, \textbackslash vrefrange, \textbackslash Vrefrange}\\%[-1mm]
                citations:&
                  \HighlightRefBlueShort{[42]}&
                  {\ttfamily\textbackslash cite, \textbackslash citep, \textbackslash citet}\\[1mm]
              %\bottomrule
            \end{tabularx}
            \rowcolors{1}{}{}}%
          }{\vspace{4mm}}%
        }%
      }%
    }%
  }%
}





% ======================================================================================================================================================
% Remove the 'no counter ttlp@side defined' error that happens if running the document in draft mode (this is a hack fix...!)

\makeatletter
  \@ifundefined{c@ttlp@side}{\newcounter{ttlp@side}}{}
\makeatother

\endinput



