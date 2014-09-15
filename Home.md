Welcome to **SeqPlots**
=======================
> An interactive tool for visualizing track signals and sequence motif densities along genomic features using average plots and heatmaps.

![Examples of Seq Plots interface and outputs](https://github.com/Przemol/seqplots/wiki/img/00_IntroS.png)

:exclamation: RELEASE NOTE :exclamation:

SeqPlots is in pre-release (alpha) stage. The software is provided for testing purposes. Please report the problem, bugs, unexpected behaviors and missing features on GitHub.

Summary
-------
SeqPlots is a web browser tool for plotting average track signals (e.g. read coverage) and sequence motif densities over user specified genomic features. The data can be visualized in linear plots with error estimates or as series of heatmaps that can be sorted and clustered. The software can be run locally on a desktop or deployed on a server and allows easy data sharing.  SeqPlots pre-calculates and stores binary result matrices, allowing rapid plot generation.  Plots can also be run in batch.   

Availability
------------
SeqPlots is primarily distributed as R package available on platforms and operating systems supported by R project. Standalone SeqPlot bundle, combing R and all required packages, is available as for Mac OS X (10.6 or higher). SeqPlots can also be deployed on a server using free and open sourced (GPL licensed) Shiny Server (https://github.com/rstudio/shiny-server), making it available for multiple clients. To deploy server version, clone the core_master branch of SeqPlots repository into your Shiny Server application directory.

Key features
------------
-	Easy to use web interface (R or shell expertise not required)
-	Web server or desktop versions
-	Generates publication quality plots out of the box
-	Plots average signals or heatmaps
-	Accepts Wiggle, BedGraph, BigWiggle, and GFF and BED formats
-	Calculates motif density from reference genome packages
-	Tracks and features are searchable and old calculations stored
-	Converts tracks to binary BigWiggle format for rapid data extraction and efficient storage
-	Implemented using Shiny R framework providing internet browser reactive GUI and session based connectivity (websocets)

Issues and bugs
---------------
Please visit [**issue tracker**](../issues) to view currently know issues. To report a new issue/bug/feature request please click [**here**](../issues/new). If the issue is connected to file upload please attach the file in the form.

Source code
-----------
If you require code repository access, please request by email. The code will become public upon release.
This repository contains only Shiny framework server code [R] and client browser code/libraries [HTML5, CSS3 and JavaScript]. There are two derivative projects for desktop end users:

-	[SeqPlots OSX App]()
-	[SeqPlots Bioconductor R package]()
-	[SeqPlots Server core]()
 
References
----------

-   R Core Team (2014). R: A language and environment for statistical computing. R Foundation for Statistical Computing, Vienna, Austria. URL http://www.R-project.org/.

-   Bioconductor: Open software development for computational biology and bioinformatics R. Gentleman, V. J. Carey, D. M. Bates, B.Bolstad, M.Dettling, S. Dudoit, B. Ellis, L. Gautier, Y. Ge, and others 2004, Genome Biology, Vol. 5, R80.  URL http://www.bioconductor.org/.

- RStudio and Inc. (2014). shiny: Web Application Framework for R. R package version 0.10.1. http://CRAN.R-project.org/package=shiny

-  


- Publication describing the BEADS algorithm:
 
    Cheung, M-S., Down, T.A., Latorre, I., and Ahringer, J. (2011) [Systematic bias in deep sequencing data and its correction by BEADS](http://www.ncbi.nlm.nih.gov/pubmed/21646344) *Nucleic Acids Research* 39(15):e103

- Original Python/Java implementation:
http://beads.sourceforge.net/