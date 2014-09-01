Welcome to **SeqPlots**
=======================
> An interactive tool for visualizing track signals and sequence motif densities along genomic features using average plots and heatmaps.

![Examples of Seq Plots interface and outputs](https://github.com/Przemol/seqplots/wiki/img/01_01.png)
[Examples of Seq Plots interface and outputs](img/01_01.png)
Content list
------------
1. [**Quick start**](QuickStart)
2. Installation
    * **[Mac OS X app](Install_OSX)**
    * **[R package](Install_R)**
    * **[Deployment on the server](Install_server)**
3. [**Adding and managing files**](Files)
4. [**Creating new plot sets**](PlotSets)
5. [**Viewing and manipulating plots**](Plotting)
6. [**Heatmaps**](Heatmaps)
7. [**Output files and batch operations**](Outputs)
8. [**Saving and loading plot sets**](SaveAndLoad)
9. [**Advanced options**](AdvOup)
10. [**Error messages explained**](Errors)
11. [**Version history**](Versions)
12. [Feature requests and bugs reporting](#markdown-header-issues-and-bugs)
13. [Source code and related projects](#markdown-header-source-code)
14. [**Explanation of terms used in documentation**](Terms)
15. [References](#markdown-header-references)

Summary
-------
SeqPlots is a web browser tool for plotting average track signals (e.g. read coverage) and sequence motif densities over user specified genomic features. The data can be visualized in linear plots with error estimates or as series of heatmaps that can be sorted and clustered. The software can be run locally on a desktop or deployed on a server and allows easy data sharing.  SeqPlots pre-calculates and stores binary result matrices, allowing rapid plot generation.  Plots can also be run in batch.   

Availability
------------
Standalone versions of SeqPlots are available as a Mac OS X (10.6 or higher) app bundle combing R, all required packages and scripts([subproject home]) or as an R package ([subproject home]). SeqPlots can also be deployed on a server using free and open sourced (GPL licensed) Shiny Server (https://github.com/rstudio/shiny-server), making it available for multiple clients. For the server version, clone this repo to Shiny Server application directory and set up data location: ```git clone https://przemol@bitbucket.org/przemol/seqplots.git```.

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

-	[SeqPlots OSX App](https://bitbucket.org/przemol/seqplots_osxapp)
-	[SeqPlots Bioconductor R package]()
 
References
----------

***