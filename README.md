
# Superconductivity Timeline Figure

Source files for the superconductivity timeline figure, which has now been placed in many different places. 
The figure was initially made for my 
  [Master's thesis](https://fys.bozack.dk/docs/master/), 
then uploaded to replace 
  [the old figure on WikiMedia Commons](https://commons.wikimedia.org/wiki/File:Sc_history.gif) 
that I was inspired to update into
  [this new version](https://commons.wikimedia.org/wiki/File:Timeline_of_Superconductivity_from_1900_to_2015.svg). 
Later it was used for a front page of the book 
  [Handbook of Superconductivity: Fundamentals and Materials, Volume One, by Cardwell, Larbalestier, and Braginski](https://www.taylorfrancis.com/books/edit/10.1201/9780429179181/)
then used in many other places, and latest in my own 
  [PhD thesis](https://fys.bozack.dk/phd/).


Example of the figure, here generated with the colors that were used in my Master's thesis (and WikiMedia Commons), showing data points with pressure-only superconductivity with simple asterisks (instead of showing the full pressure value included in the label), marking the axis unit changes with grey backgrounds and smaller arrow marker labels, and including both legend and information boxes inside the axis box:

<img src="Superconductivity_Timeline_figure_example.png" width="100%" alt="Timeline of superconductivity">


## Files

### Main standalone LaTeX file
The main file to compile is `Superconductivity_Timeline_figure.tex`. 
This file calls the LaTeX background files, and the version of the figure file that is the most up to date. 

### Figure version files
Each of the individual files named like `SCtimeline_YYYYversionN.tex` are significant versions of the figure. 
They are kept in history as different files, since I have used the major versions in different places, and hence want to be able to reproduce the older versions once in a while. 
Older versions of these are placed in the `older_versions` folder, to not clog up the main folder.

The main up to date and newest version will always be the last year and number version of the file. 
While writing this, that file is `SCtimeline_2026version6.tex`. 
This most up to date version will also typically be the one that the main standalone TeX file calls.

These figure files (at least the newer versions) also have a changelog as comments directly at the top of the file.

### Standalone LaTeX file for table of data
This file is a separate standalone file called `Superconductivity_Timeline_table.tex`, which also calls the LaTeX background files. 
This file creates a table that contains all the information for each data point in the main figure. 
For now, the data in here is kept up to date with the latest version of the figure, manually. 

The bibliography file `SCtimeline_refs.bib` contains all the references used to create the figure, referenced where relevant in the `Superconductivity_Timeline_table.tex` file.

The compiled PDF of the `Superconductivity_Timeline_table.tex` document is also kept up to date in this repository, for an easy overview.

The script `export_timeline_table_markdown.py` generates a Markdown format file, called `Superconductivity_Timeline_table.md`, directly from the `.tex` file, for easy sharing on pages with Markdown code use (for example Wikimedia Commons). The PDF file will always have a bit more options for information density and nicer layout, though.

### LaTeX background files
The files `PJRthesis.cls`, `PJRbst.bst`, `PJRfncychap.sty`, and `macros.tex` are all old files belonging to my PhD thesis class, which defines looks and macros that I use in many of my figures. 
They are called from the main file, and could probably be replaced with shorter, simpler files, if I ever felt like making things more consise. 

Note that all of these files currently call way more packages and do way more settings than what is needed for this project. I have not had the time to clean this up, yet.

In addition, the file `SCtimeline_project.tcp` is a TeXnicCenter project file, for more efficient editing of the project.

### Other files
The other few files in this directory contain different guides and notes that I use in this project. 
The file `how_to_crop_and_convert_PDF_with_figure.txt` contains commands that I typically use to convert the PDF produced by LaTeX, into different file formats for sharing (for example an SVG version that I can put on WikiMedia Commons). 
The file `git_workflow_cheat_sheet.txt` contains simple copy/paste commands for myself to put into a Bash terminal, to keep this Github repository up to date. 
The file `CleanUp.bat` is a Windows batch file that cleans up files created during LaTeX compile, both auxilliary files and output files (other than PDF).


## Compilation

Compile the standalone files (`Superconductivity_Timeline_figure.tex` and `Superconductivity_Timeline_table.tex`) with a LaTeX → PS → PDF approach, since the files depend on the PSTricks packages. 

You can use the suggested conversion commands listed in the `how_to_crop_and_convert_PDF_with_figure.txt` file to get other file format versions of the figure output, after that.


