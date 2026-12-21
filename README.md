# Superconductivity Timeline Figure

> **Contents:** [Quick start](#quick-start) · [Which files do what](#which-files-do-what) · [The figure](#the-figure) · [The table of data](#the-table-of-data) · [Minimal and full background files](#minimal-and-full-background-files) · [Other files](#other-files)

Project containing source files for the superconductivity timeline figure, which has now been placed in many different places. 
The figure was initially made for my 
  [Master's thesis](https://fys.bozack.dk/docs/master/), 
then uploaded to replace 
  [the old figure on Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Sc_history.gif) 
which I then updated into 
  [this new version](https://commons.wikimedia.org/wiki/File:Timeline_of_Superconductivity_from_1900_to_2015.svg). 
Later it was used for a front page of the book 
  [Handbook of Superconductivity: Fundamentals and Materials, Volume One, by Cardwell, Larbalestier, and Braginski](https://www.taylorfrancis.com/books/edit/10.1201/9780429179181/),
then used in many other places, and most recently in my own 
  [PhD thesis](https://fys.bozack.dk/phd/).

Example of the figure, here generated with the colors that were used in my Master's thesis (and Wikimedia Commons), showing data points with pressure-only superconductivity with simple asterisks (instead of showing the full pressure value included in the label), marking the axis unit changes with grey backgrounds and smaller arrow marker labels, and including both legend and information boxes inside the axis box:

<img src="Superconductivity_Timeline_figure_example.png" width="900" style="max-width: 100%" alt="Timeline of superconductivity">




## Quick start
**The easiest way to compile the figure or the table yourself is with the minimal versions: the files ending in `_min`.** They only load the packages that the figure and the table actually use, so they need fewer packages installed and should compile faster than the full versions, which load my whole PhD thesis class. They give the same output.

| To compile | Use this file |
|---|---|
| the figure | [`Superconductivity_Timeline_figure_min.tex`](Superconductivity_Timeline_figure_min.tex) |
| the table of data | [`Superconductivity_Timeline_table_min.tex`](Superconductivity_Timeline_table_min.tex) |

Keep all the files from this repository together in one folder (clone or download the whole repository), since the files call each other by name.


### What you need
- A LaTeX installation with the PSTricks packages `pstricks`, `pst-poly`, `pst-text` and `pstricks-add`, plus `mhchem`, `subdepth`, `relsize` and `setspaceenhanced`. 
  For the table you also need `biblatex` (with bibtex), `hyperref`, `datetime`, `impnattypo` and `nowidow`. 
  A full TeX Live or MiKTeX installation normally has all of these.
- The Lucida fonts, if you want the text to look like the published figure (see [Without the Lucida fonts](#without-the-lucida-fonts) below).


### Compile the figure
The figure depends on PSTricks, so it has to be compiled with a LaTeX → PS → PDF approach (not with pdfLaTeX):

```
latex Superconductivity_Timeline_figure_min.tex
dvips Superconductivity_Timeline_figure_min.dvi
ps2pdf Superconductivity_Timeline_figure_min.ps
```

### Compile the table
The table uses PSTricks for the marker column too, and it has a bibliography, so it also needs a bibtex run. The extra `latex` runs fill in the reference numbers and the per-family counts:

```
latex Superconductivity_Timeline_table_min.tex
bibtex Superconductivity_Timeline_table_min
latex Superconductivity_Timeline_table_min.tex
latex Superconductivity_Timeline_table_min.tex
dvips Superconductivity_Timeline_table_min.dvi
ps2pdf Superconductivity_Timeline_table_min.ps
```

The table needs `SCtimeline_table_content.tex`, `SCtimeline_2026version6.tex` and `SCtimeline_refs.bib` in the same folder (see [The table of data](#the-table-of-data)).


### Without the Lucida fonts
The figure and table are typeset in Lucida (`lucidabr`), which needs the commercial Lucida fonts. 
If you do not have them, add one of these class options to the `\documentclass[...]` line:

- `charter` uses the free Charter font, which is included in standard TeX installations and looks somewhat similar to Lucida.
- `nolucida` falls back to Computer Modern, which looks quite different. Use this option if you want to load another font on your own after the class call.

Either way, the figure compiles, but the text looks different from the published version. The letters are wider or narrower than in Lucida, so some labels may sit slightly differently inside their boxes.


### Converting to other file formats
To crop the compiled PDF and convert it to SVG and PNG (use `gs` instead of `gswin64c` outside Windows):

```
pdfcrop --hires --margin 1 Superconductivity_Timeline_figure.pdf figure_cropped.pdf
inkscape figure_cropped.pdf --export-type=svg --export-filename=figure.svg --export-text-to-path=false
gswin64c -dBATCH -dNOPAUSE -sDEVICE=png16m -r900 -sOutputFile=figure.png figure_cropped.pdf
```

The SVG keeps the text editable, and the PNG is 900 DPI. For a transparent PNG background, use `-sDEVICE=pngalpha`. More commands and the settings I used for the published versions are in [`how_to_crop_and_convert_PDF_with_figure.txt`](how_to_crop_and_convert_PDF_with_figure.txt).


## Which files do what
Each of the two documents exists in two versions, which compile to the same output: one using the minimal background files (recommended), and one using my full PhD thesis class files (the original setup).

| | Minimal (recommended) | Full thesis files (original) |
|---|---|---|
| Figure document | [`Superconductivity_Timeline_figure_min.tex`](Superconductivity_Timeline_figure_min.tex) | [`Superconductivity_Timeline_figure.tex`](Superconductivity_Timeline_figure.tex) |
| Table document | [`Superconductivity_Timeline_table_min.tex`](Superconductivity_Timeline_table_min.tex) | [`Superconductivity_Timeline_table.tex`](Superconductivity_Timeline_table.tex) |
| Document class | [`PJRfigure.cls`](PJRfigure.cls) | [`PJRthesis.cls`](PJRthesis.cls) |
| Macros | [`macros_min.tex`](macros_min.tex) | [`macros.tex`](macros.tex) |

Shared by both versions:

| File | What it is |
|---|---|
| [`SCtimeline_2026version6.tex`](SCtimeline_2026version6.tex) | The newest version of the figure itself (see [The figure](#the-figure)) |
| [`SCtimeline_table_content.tex`](SCtimeline_table_content.tex) | All the data and the layout of the table (see [The table of data](#the-table-of-data)) |
| [`SCtimeline_refs.bib`](SCtimeline_refs.bib) | The references used in the table |


## The figure
The figure document (`Superconductivity_Timeline_figure_min.tex` or `Superconductivity_Timeline_figure.tex`) sets up the colors and options, and then calls the figure file that is the most up to date.

### Figure version files
Each of the individual files named like `SCtimeline_YYYYversionN.tex` are significant versions of the figure. 
They are kept in history as different files, since I have used the major versions in different places, and hence want to be able to reproduce the older versions once in a while. 
Older versions of these are placed in the [`older_versions`](older_versions/) folder, to not clog up the main folder. 
They were made with the full thesis class files, so if one of them does not compile with the minimal files, use the full files instead.

The main up to date and newest version will always be the last year and number version of the file. 
While writing this, that file is [`SCtimeline_2026version6.tex`](SCtimeline_2026version6.tex). 
This most up to date version will also typically be the one that the figure document calls.

These figure files (at least the newer versions) also have a changelog as comments directly at the top of the file.


## The table of data
The table is a separate standalone document that contains all the information for each data point in the main figure. 
For now, the data in it is kept up to date with the latest version of the figure, manually. 
The compiled PDF of the table, [`Superconductivity_Timeline_table.pdf`](Superconductivity_Timeline_table.pdf), is also kept up to date in this repository, for an easy overview. The `_min` version gives the same output, so its PDF is not kept in the repository.

It is split into three files, so that the content only exists once:

- [`SCtimeline_table_content.tex`](SCtimeline_table_content.tex) contains all the data and the layout of the table. This is the file to edit when adding or changing data points. It cannot be compiled on its own, since it does not set up a document class. It also reads the figure file [`SCtimeline_2026version6.tex`](SCtimeline_2026version6.tex), for the small version of the figure at the top of the first page.
- [`Superconductivity_Timeline_table_min.tex`](Superconductivity_Timeline_table_min.tex) is a short wrapper file to compile, which sets up the [minimal background files](#minimal-and-full-background-files) and then inputs the content file.
- [`Superconductivity_Timeline_table.tex`](Superconductivity_Timeline_table.tex) is the same kind of wrapper, but for the full thesis class files.

The bibliography file [`SCtimeline_refs.bib`](SCtimeline_refs.bib) contains all the references used to create the figure, referenced where relevant in the content file.

### Markdown version
The script [`export_timeline_table_markdown.py`](export_timeline_table_markdown.py) generates a Markdown format file, called [`Superconductivity_Timeline_table.md`](Superconductivity_Timeline_table.md), directly from the `SCtimeline_table_content.tex` file, for easy sharing on pages with Markdown code use (I'm still working on a version that works directly copy-pasted into Wikimedia Commons). The PDF file will always have a bit more options for information density and nicer layout, though.


## Minimal and full background files

### Minimal files (recommended)
The full background files load many packages that these two documents do not need, so the repository also contains condensed replacements:
[`PJRfigure.cls`](PJRfigure.cls) replaces `PJRthesis.cls` and 
[`macros_min.tex`](macros_min.tex) replaces `macros.tex`. 
They keep only what the two documents actually use: the color definitions, the PSTricks calls, dash and arrow defaults, the axis tick macros, the table row spacing, the biblatex setup, and the `\fullcite` command.

The `_min` documents differ from the full ones only in the `\documentclass` line and the `\input{macros_min.tex}` line (for the table, these lines make up the whole wrapper file, and both table wrappers input the same content file). 
`PJRfigure.cls` accepts the same options as `PJRthesis`, but only these do anything:

- The color options `UCPH`, `BrightUCPH`, `OldScience`, `BrightOldScience` and `Science`.
- `table`, which switches on biblatex, hyperref, longtable and the other table packages (needed by the table, not used by the figure).
- `charter` and `nolucida`, which use Charter or Computer Modern instead of Lucida (see [Without the Lucida fonts](#without-the-lucida-fonts)).

### Full thesis files
The files [`PJRthesis.cls`](PJRthesis.cls), [`PJRbst.bst`](PJRbst.bst), [`PJRfncychap.sty`](PJRfncychap.sty), and [`macros.tex`](macros.tex) are all old files belonging to my PhD thesis class, which defines looks and macros that I use in many of my figures. 
They are used by the documents without `_min` in their names. Of the four, only the class and the macros file are actually needed by the figure and the table: `PJRbst.bst` and `PJRfncychap.sty` are loaded or referenced by the class, but neither document needs them.

Note that these files call way more packages and do way more settings than what is needed for this project. I have kept them in the repository since they belong to the original version of these documents.


## Other files
The other few files in this directory contain different guides and notes that I use in this project. 

* [`how_to_crop_and_convert_PDF_with_figure.txt`](how_to_crop_and_convert_PDF_with_figure.txt) contains commands that I typically use to convert the PDF produced by LaTeX, into different file formats for sharing (for example an SVG version that I can put on Wikimedia Commons). 
* [`git_workflow_cheat_sheet.txt`](git_workflow_cheat_sheet.txt) contains simple copy/paste commands for myself to put into a Bash terminal, to keep this Github repository up to date. 
* [`CleanUp.bat`](CleanUp.bat) is a Windows batch file that cleans up files created during LaTeX compile, both auxiliary files and output files (other than PDF).
* [`SCtimeline_project.tcp`](SCtimeline_project.tcp) is a TeXnicCenter project file, for more efficient editing of the project.
