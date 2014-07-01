# R package #

> R package installation is the best way to use SeqPlots on desktop computers when operating system is Windows or Linux. It would be also a method of choice if R software is already installed. SeqPlots runs or all platforms supporting R.

### System requirements
* R 3.1 or higher 

### **Installation**
From R prompt run:

```
#!r

install.packages('devtools')
devtools::install_bitbucket(repo='SeqPlots_Rpackage', username='przemol', auth_user='przemol', password=readline('Password? '), ref ='dev', dependencies="Depends")
```


While available on Bioconductor:

```
#!r

source("http://bioconductor.org/biocLite.R")
biocLite("SeqPlots")
```


### **Usage**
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