
# Superconductivity Timeline Figure

Source files for the superconductivity timeline figure.


## Overview

TODO: Describe the purpose and scope of the figure.


## Files

TODO: Describe the main LaTeX files, macros, and custom classes and stylesheets.

### Main standalone TeX file
The main file to compile is `Superconductivity_Timeline_figure.tex`. This file calls the LaTeX background files, and the version of the figure file that is the most up to date. Compile this file with a LaTeX → PS → PDF approach, since the files depend on the PSTricks packages.

### Figure version files
Each of the individual files named like `SCtimeline_YYYYversionN.tex` are significant versions of the figure. They are kept in history as different files, since I have used the major versions in different places, and hence want to be able to reproduce the older versions once in a while. 

The main up to date and newest version will always be the last year and number version of the file. While writing this, that file is `SCtimeline_2026version6.tex`. This most up to date version will also typically be the one that the main standalone TeX file calls.

These figure files (at least the newer versions) also have a changelog as comments directly at the top of the file.

### LaTeX background files
The files `PJRthesis.cls`, `PJRbst.bst`, `PJRfncychap.sty`, and `macros.tex` are all old files belonging to my PhD thesis class, which defines looks and macros that I use in many of my figures. They are called from the main file, and could probably be replaced with shorter, simpler files, if I ever felt like making things more consise. 


## Compilation

TODO: Document the commands and tools required to compile
the figure.


## Version history

TODO: Summarise the major revisions of the timeline.


## References and acknowledgements

TODO: Add relevant references and acknowledgements.


## Licence

TODO: Specify the licence for the source code and figure.

