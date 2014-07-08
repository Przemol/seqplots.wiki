Installation: Mac OS X app
==========================

> Mac OS X bundle is an easy way to use SeqPlots for Mac OS X users. It contains R binaries and packages that SeqPlost depends on. Additionally, the reference sequences for *Caenorhabditis elegans* is included. The sequences for other popular model organisms can be downloaded using graphical user interface.

**System requirements**

* Mac OS X Snow Leopard (10.6) or higher

Installation
------------

1. Downaload the installation disk image from http://bitbucket.org/przemol/seqplots/downloads/SeqPlots_0.9.1.dmg
2. Double-click on DMG file  to mount the image
3. Drag and drop SeqPlots.app to applications

    > ![DMG image mounted in OS X](img/03_01.png)

Usage
-----

After starting SeqPlots the welcome screen displaying software version, currently installed genomes and data folder location would appear. 

> ![SeqPlots Mac OS X bindle - the welcome screen](img/03_02.png)

This screen allows you to set up following options:

* Change your data location folder (by default your home directory will be used)
* Install new genomes. Using this option requires Internet connection. Corresponding genome packages are required before uploading the files for plotting. Full list of supported genomes is available here: http://www.bioconductor.org/packages/release/BiocViews.html#___BSgenome

    > ![Genomic packages installer window](img/03_03.png)

Press **`START`** button to initiate SeqPlots. If initiation was successful the user interface should open in your default web browser.

For further usage please refer to [quick start guide](Quick%20start) or specific chapters of [documentation](..).

The window in the background allows you to asses if SeqPlots is running properly and exit the application at any moment.

> ![SeqPlots Mac OS X bindle - the diagnostic window](img/03_04.png)

The "moving" animation progress bar indicates that SeqPlots is running. Press "Cancel" to stop it. Pressing "Details" will reveal small text window that displays diagnostic and error messages.

The package content
-------------------

* Platypus (http://www.sveinbjorn.org/platypus) wrapper
* R (http://www.r-project.org/) branch 3.1 for Snow leopard (http://r.research.att.com/snowleopard/R-3.1-branch/R-3.1-branch-snowleopard-sa-x86_64.tar.gz)
* SeqPlots dependency packages (including Shiny, rtracklayer and BSgenome)
* Full genome sequences for Caenorhabditis elegans (UCSC version ce10) - BSgenome.Celegans.UCSC.ce10 R package
* SeqPlots package

