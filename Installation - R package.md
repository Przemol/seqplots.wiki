# R package #

> R package is the best way to use SeqPlots on desktop computers when operating system is Windows or Linux. It is also the recommended method for R users Mac OS X.

##### System requirements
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

```
#!r

library(seqplots)
seqplots()
```


If initiation was successful the user interface should open in your default web browser. For further usage please refer to [quick start guide](Quick%20start) or specific chapters of [documentation](..).

--------------

The seqplots function accepts "root" argument, which allows to change the data location folder (by default your home directory will be used), e.g.:


```
#!r

seqplots(root='/path/to/data/location')
```

Genomic packages can be installed using standard bioconductor installer (Internet connection required). For example, to instal human reference genome (hg19):

```
#!r

source("http://bioconductor.org/biocLite.R")
biocLite("BSgenome.Hsapiens.UCSC.hg19")
```


Corresponding genome packages are required before uploading the files for plotting. Full list of supported genomes is avilable here: http://www.bioconductor.org/packages/release/BiocViews.html#___BSgenome
> ![Screenshot 2014-07-01 15.29.31.png](https://bitbucket.org/repo/k7kBAM/images/3935983808-Screenshot%202014-07-01%2015.29.31.png)