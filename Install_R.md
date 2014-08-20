Installation: R package
=========

> The R package will run SeqPlots locally on desktop computers running Windows or Linux operating systems.  The R package is also recommended for R users running Mac OS X machines.

**System requirements:**

* R 3.1 or higher 

Installation
------------

To install SeqPlots from Bioconductor (available soon), start R and enter:

```{.r}
source("http://bioconductor.org/biocLite.R")
biocLite("SeqPlots")
```

Local package installation:

```{.r}
#install/update dependencies
source("http://bioconductor.org/biocLite.R")
biocLite(c("shiny", "DBI", "RSQLite", "RJSONIO", "GenomicRanges", "rtracklayer", 
    "BSgenome", "methods","plotrix", "fields", "grid", "kohonen", "Cairo", "BiocStyle"))
#install SeqPlots from local source
install.packages("/path/to/seqplots.zip", repos=NULL)
```

To install SeqPlots development package, start R and enter:

```{.r}
install.packages('devtools')
devtools::install_bitbucket(repo='SeqPlots_Rpackage', username='przemol', 
auth_user=readline('User?> '), password=readline('Password?> '), dependencies=TRUE)
```

Usage
-----

From R prompt run:

```{.r}
library(seqplots)
seqplots()
```

After a successful initiation the user interface will be opened in your default web browser. For further usage please refer to [quick start guide](Quick%20start) or specific chapters of [documentation](..).

The `seqplots` function accepts "root" argument, which allows to change the data location folder (by default your home directory will be used), e.g.:

```{.r}
seqplots(root='/path/to/data/location')
```

### Additional genome packages ###
Genomic packages can be installed using standard bioconductor installer (Internet connection required). For example, to instal human reference genome (hg19):

```{.r}
source("http://bioconductor.org/biocLite.R")
biocLite("BSgenome.Hsapiens.UCSC.hg19")
```

<<<<<<< HEAD
Corresponding genome packages are required before uploading files for plotting. 
A full list of supported genomes is avilable here: http://www.bioconductor.org/packages/release/BiocViews.html#___BSgenome

=======
Corresponding genome packages are required before uploading the files for plotting. 
Full list of supported genomes is avilable here: http://www.bioconductor.org/packages/release/BiocViews.html#___BSgenome
>>>>>>> ef020ca0ad03d7e85f8bd3e07bc86f4f23939b7e
