Installation: R package
=========

> The R package will run SeqPlots locally on desktop computers running Windows or Linux operating systems.  The R package is also recommended for R users running Mac OS X machines.

**System requirements:**

* R 3.1 or higher 

Installation
------------

Install seqplots from from Bioconductor:

```{r}
source("http://bioconductor.org/biocLite.R")
biocLite("seqplots")
```

To use GitHub development version (in order to solve dependencies install from Bioconductor first):

```{r}
if (!require("devtools")) install.packages("devtools")
devtools::install_github('przemol/seqplots', build_vignettes=FALSE)
To install SeqPlots from Bioconductor (available soon), start R and enter:
```




Usage
-----

**To start web browser GUI:**

```{r}
library(seqplots)
run()
```

After a successful initiation the user interface will be opened in your default web browser. For further usage please refer to [quick start guide](QuickStart) or specific chapters of [documentation](Home).

The `seqplots` function accepts "root" argument, which allows to change the data location folder (by default your home directory will be used), e.g.:

```{.r}
run(root='/path/to/data/location')
```

**To start with R scripting mode:**

```{r}
?getPlotSetArry
```


### Additional genome packages ###
Genomic packages can be installed using standard bioconductor installer (Internet connection required). For example, to instal human reference genome (hg19):

```{.r}
source("http://bioconductor.org/biocLite.R")
biocLite("BSgenome.Hsapiens.UCSC.hg19")
```

Genome packages are required before uploading files for plotting. 
Full list of supported genomes is avilable here: http://www.bioconductor.org/packages/release/BiocViews.html#___BSgenome