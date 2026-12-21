
# Superconductivity Timeline Figure

Source files for the superconductivity timeline figure, which has now been placed in many different places. 
The figure was initially made for my 
  [Master's thesis](https://fys.bozack.dk/docs/master/), 
then uploaded to replace 
  [the old figure on Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Sc_history.gif) 
which I then updated into 
  [this new version](https://commons.wikimedia.org/wiki/File:Timeline_of_Superconductivity_from_1900_to_2015.svg). 
Later it was used for a front page of the book 
  [Handbook of Superconductivity: Fundamentals and Materials, Volume One, by Cardwell, Larbalestier, and Braginski](https://www.taylorfrancis.com/books/edit/10.1201/9780429179181/)
then used in many other places, and most recently in my own 
  [PhD thesis](https://fys.bozack.dk/phd/).


Example of the figure, here generated with the colors that were used in my Master's thesis (and Wikimedia Commons), showing data points with pressure-only superconductivity with simple asterisks (instead of showing the full pressure value included in the label), marking the axis unit changes with grey backgrounds and smaller arrow marker labels, and including both legend and information boxes inside the axis box:

<img src="Superconductivity_Timeline_figure_example.png" width="100%" alt="Timeline of superconductivity">


To compile the figure or the table yourself, see [Minimal versions of the background files](#minimal-versions-of-the-background-files-for-compiling-it-yourself) and [Compilation](#compilation).


## Files

### Main standalone LaTeX file
The main file to compile is [`Superconductivity_Timeline_figure.tex`](Superconductivity_Timeline_figure.tex). 
This file calls the [LaTeX background files](#latex-background-files) (or use [the minimal versions](#minimal-versions-of-the-background-files-for-compiling-it-yourself) instead), and the version of the figure file that is the most up to date.

### Figure version files
Each of the individual files named like `SCtimeline_YYYYversionN.tex` are significant versions of the figure. 
They are kept in history as different files, since I have used the major versions in different places, and hence want to be able to reproduce the older versions once in a while. 
Older versions of these are placed in the [`older_versions`](older_versions/) folder, to not clog up the main folder.

The main up to date and newest version will always be the last year and number version of the file. 
While writing this, that file is [`SCtimeline_2026version6.tex`](SCtimeline_2026version6.tex). 
This most up to date version will also typically be the one that the [main standalone TeX file](#main-standalone-latex-file) calls.

These figure files (at least the newer versions) also have a changelog as comments directly at the top of the file.

### LaTeX files for the table of data
The table is a separate standalone document that contains all the information for each data point in the main figure. 
It is split into three files, so that the content only exists once:
* [`SCtimeline_table_content.tex`](SCtimeline_table_content.tex) contains all the data and the layout of the table. This is the file to edit when adding or changing data points. It cannot be compiled on its own, since it does not set up a document class. It also reads the figure file [`SCtimeline_2026version6.tex`](SCtimeline_2026version6.tex), for the small version of the figure at the top of the first page.
* [`Superconductivity_Timeline_table.tex`](Superconductivity_Timeline_table.tex) is a short wrapper file to compile, which sets up the [LaTeX background files](#latex-background-files) and then inputs the content file.
* [`Superconductivity_Timeline_table_min.tex`](Superconductivity_Timeline_table_min.tex) is the same kind of wrapper, but for the [minimal background files](#minimal-versions-of-the-background-files-for-compiling-it-yourself).
For now, the data in the content file is kept up to date with the latest version of the figure, manually.

The bibliography file [`SCtimeline_refs.bib`](SCtimeline_refs.bib) contains all the references used to create the figure, referenced where relevant in the `SCtimeline_table_content.tex` file.

The compiled PDF of the `Superconductivity_Timeline_table.tex` document is also kept up to date in this repository, for an easy overview. The `_min` version gives the same output, so its PDF is not kept in the repository.

The script [`export_timeline_table_markdown.py`](export_timeline_table_markdown.py) generates a Markdown format file, called [`Superconductivity_Timeline_table.md`](Superconductivity_Timeline_table.md), directly from the `SCtimeline_table_content.tex` file, for easy sharing on pages with Markdown code use (I'm still working on a version that works directly copy-pasted into Wikimedia Commons). The PDF file will always have a bit more options for information density and nicer layout, though.

### LaTeX background files
The files [`PJRthesis.cls`](PJRthesis.cls), [`PJRbst.bst`](PJRbst.bst), [`PJRfncychap.sty`](PJRfncychap.sty), and [`macros.tex`](macros.tex) are all old files belonging to my PhD thesis class, which defines looks and macros that I use in many of my figures. 
They are called from the main files, but [`PJRbst.bst`](PJRbst.bst) and [`PJRfncychap.sty`](PJRfncychap.sty) are not actually needed by either standalone document, and the class and macros files have now been replaced for these two documents by much shorter versions: see [Minimal versions of the background files](#minimal-versions-of-the-background-files-for-compiling-it-yourself) below.

Note that the full versions of these files still call way more packages and do way more settings than what is needed for this project. For compiling the figure and the table, the minimal versions below do the same job. I have kept the originals, since they belong to the full thesis class.

In addition, the file [`SCtimeline_project.tcp`](SCtimeline_project.tcp) is a TeXnicCenter project file, for more efficient editing of the project.

### Minimal versions of the background files (for compiling it yourself)
Because the full background files load many packages that these two documents do not need, the repository also contains condensed replacements. If you just want to compile the figure or the table, use these:

- [`PJRfigure.cls`](PJRfigure.cls): replaces `PJRthesis.cls` (about 240 lines instead of about 5000)
- [`macros_min.tex`](macros_min.tex): replaces `macros.tex` (about 50 lines instead of about 3300)
- [`Superconductivity_Timeline_figure_min.tex`](Superconductivity_Timeline_figure_min.tex): the figure, set up to use the two files above
- [`Superconductivity_Timeline_table_min.tex`](Superconductivity_Timeline_table_min.tex): the table wrapper, set up to use the two files above, which then inputs the shared table content file `SCtimeline_table_content.tex`

These keep only what the two documents actually use: the colour definitions, the PSTricks line, dash and arrow defaults, the axis tick macros, the table row spacing, the biblatex setup and the `\fullcite` command. The files `PJRbst.bst` and `PJRfncychap.sty` are not needed.

The `_min` documents differ from the full ones only in the `\documentclass` line and the `\input{macros_min.tex}` line (for the table, these lines make up the whole wrapper file, and both table wrappers input the same content file). The class accepts the same options as `PJRthesis`, but only the colour options (`UCPH`, `BrightUCPH`, `OldScience`, `BrightOldScience`, `Science`) do anything. The table additionally needs the class option `table`, which switches on biblatex, hyperref, longtable and the other table packages. The figure does not use this option and stays light.

#### Fonts
The figure is typeset in Lucida (`lucidabr`), which needs the commercial Lucida fonts. If you do not have them, add the class option `nolucida` to fall back to Computer Modern. The figure then compiles, but the text looks different from the published version.

#### Requirements
A LaTeX installation with PSTricks (`pstricks`, `pst-poly`, `pst-text`, `pstricks-add`), `mhchem`, `subdepth`, `relsize` and `setspaceenhanced`. For the table also `biblatex` (with bibtex), `hyperref`, `datetime`, `impnattypo` and `nowidow`.

#### Compiling
The figure as described in the [Compilation section](#compilation) below. The table needs `latex`, then `bibtex`, then `latex` twice (to fill in the per-family counts and the reference numbers), then `dvips` and `ps2pdf`. The table content file `SCtimeline_table_content.tex` also reads `SCtimeline_2026version6.tex` for its mini figure, and `SCtimeline_refs.bib` is used for the bibliography, so keep all of these in the same folder as the wrapper file.

### Other files
The other few files in this directory contain different guides and notes that I use in this project. 

* [`how_to_crop_and_convert_PDF_with_figure.txt`](how_to_crop_and_convert_PDF_with_figure.txt) contains commands that I typically use to convert the PDF produced by LaTeX, into different file formats for sharing (for example an SVG version that I can put on Wikimedia Commons). 
* [`git_workflow_cheat_sheet.txt`](git_workflow_cheat_sheet.txt) contains simple copy/paste commands for myself to put into a Bash terminal, to keep this Github repository up to date. 
* [`CleanUp.bat`](CleanUp.bat) is a Windows batch file that cleans up files created during LaTeX compile, both auxiliary files and output files (other than PDF).


## Compilation

Compile the standalone files (`Superconductivity_Timeline_figure.tex` and `Superconductivity_Timeline_table.tex`, the latter being a short wrapper around `SCtimeline_table_content.tex`) with a LaTeX → PS → PDF approach, since the files depend on the PSTricks packages. 
The table document also uses a bibliography, so it needs a bibtex run as well: latex, bibtex, latex, latex, and then the PS → PDF conversion.

To use the [minimal background files](#minimal-versions-of-the-background-files-for-compiling-it-yourself) instead, compile `Superconductivity_Timeline_figure_min.tex` and `Superconductivity_Timeline_table_min.tex` in exactly the same way.

You can use the suggested conversion commands listed in the `how_to_crop_and_convert_PDF_with_figure.txt` file (see [Other files](#other-files)) to get other file format versions of the figure output, after that.


