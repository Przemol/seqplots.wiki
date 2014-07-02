# Mac OS X app #

->THIS TEXT IS IN THE CENTER!<- 

> Mac OS X bundle is an easy way to use SeqPlots for Mac OS X users. It contains R binaries and packages that SeqPlost depends on. Additionally, the reference sequences for *Caenorhabditis elegans* is included. The sequences for other popular model organisms can be downloaded using graphical user interface.

##### System requirements
* Mac OS X Snow Leopard (10.6) or higher
* The X Window System - installation required for Mac OS X Mountain Lion (10.8) - http://support.apple.com/kb/ht5293

## **Installation**
1. Downaload the installation disk image from http://bitbucket.org/przemol/seqplots/downloads/SeqPlots_0.9.1.dmg
2. Double-click on DMG file  to mount the image
3. Drag and drop SeqPlots.app to applications
> ![Screenshot 2014-07-01 15.08.42.png](https://bitbucket.org/repo/k7kBAM/images/3478722245-Screenshot%202014-07-01%2015.08.42.png)

## **Usage**
After starting SeqPlots the welcome screen displaying software version, currently installed genomes and data folder location would appear. 
> ![Screenshot 2014-07-01 15.21.52.png](https://bitbucket.org/repo/k7kBAM/images/3209579872-Screenshot%202014-07-01%2015.21.52.png)

This screen allows you to set up following options:

* Change your data location folder (by default your home directory will be used)
* Install new genomes. Using this option requires Internet connection. Corresponding genome packages are required before uploading the files for plotting. Full list of supported genomes is avilable here: http://www.bioconductor.org/packages/release/BiocViews.html#___BSgenome
> ![Screenshot 2014-07-01 15.29.31.png](https://bitbucket.org/repo/k7kBAM/images/3935983808-Screenshot%202014-07-01%2015.29.31.png)

Press **START** button to initiate SeqPlots. If initiation was successful the user interface should open in your default web browser.

For further usage please refer to [quick start guide](Quick%20start) or specific chapters of [documentation](..).


The window in the background allows you to asses if SeqPlots is running properly and exit the application at any moment.
> ![Screenshot 2014-07-01 15.38.43.png](https://bitbucket.org/repo/k7kBAM/images/2040458354-Screenshot%202014-07-01%2015.38.43.png)

The "moving" animation progress bar indicates that SeqPlots is running. Press "Cancel" to stop it. Pressing "Details" will reveal small text window that displays diagnostic and error messages. It can be usefull 



### The package includes:
* Platypus (http://www.sveinbjorn.org/platypus) wrapper
* R (http://www.r-project.org/) branch 3.1 for Snow leopard (http://r.research.att.com/snowleopard/R-3.1-branch/R-3.1-branch-snowleopard-sa-x86_64.tar.gz)
* SeqPlots dependency packages (including Shiny, rtracklayer and BSgenome)
* Full genome sequences for Caenorhabditis elegans (UCSC version ce10) - BSgenome.Celegans.UCSC.ce10 R package
* SeqPlots package