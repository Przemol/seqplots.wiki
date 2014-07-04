Welcome to **SeqPlots**
=======================
> An interactive tool for visualizing track signals and sequence motif densities along genomic features using average plots and heatmaps.

#####Examples

![Main1.png](https://bitbucket.org/repo/k7kBAM/images/773953458-Main1.png) ![lineplot-ex_ex.png](https://bitbucket.org/repo/k7kBAM/images/2864127041-lineplot-ex_ex.png) ![heatmap_ex.png](https://bitbucket.org/repo/k7kBAM/images/1431698088-heatmap_ex.png)

Content list
------------
1. [**Quick start**](Quick start)
2. Installation
    * **[Mac OS X app](Installation - Mac OS X app)**
    * **[R package](Installation - R package)**
    * **[Deployment on the server](Installation - Deployment on the server)**
3. [**Adding and managing files**](Adding and managing files)
4. [**Creating new plot sets**](Creating new plot sets)
5. [**Viewing and manipulating plots**](Viewing and manipulating plots)
6. [**Heatmaps**](Heatmaps)
7. [**Output files and batch operations**](Outputs)
8. [**Advanced options**](AdvOup)
9. [**Error messages explained**](Errors explained)
10. [**Version history**](Version History)
11. [Feature requests and bugs reporting](#markdown-header-issues-and-bugs)
12. [Source code and related projects](#markdown-header-source-code)
13. [**Explanation of terms used in documentation**](Terms)
14. [References](#markdown-header-references)

Summary
-------
The SeqPlots is a web browser tool for plotting average track signals (e.g. read coverage) and sequence motif densities over user specified genomic features. The data can be visualized in linear plots with error estimates or as series of heatmaps that can be sorted and clustered. The softward can be run locally on a desktop or deployed on a server. The software allows easy data sharing capabilities, as well as ability to store pre-calculated result matrixes, that combine many sequencing experiments and in-silico generated tracks with multiple different features. These binaries can be further used to generate new combination plots on fly, run automated batch operations or share with colleagues, who can adjust their plotting parameters without loading actual tracks and recalculating numeric values.

Availability
------------
The software is available as a Mac OS X (10.6 or higher) app bundle combing R, all required packages and scripts([subproject home]). For other operating systems there is R package available ([subproject home]). The project can be deployed on server using free and open sourced (GPL licensed) Shiny Server (https://github.com/rstudio/shiny-server), making it available for multiple clients. Just clone this repo to Shiny Server application directory and set up data location: ```git clone https://przemol@bitbucket.org/przemol/seqplots.git```.

Key features
------------
-	Easy to use (do not require R or shell expertise)
-	Generates publication quality plots out of the box
-	Implemented using Shiny R framework providing internet browser reactive GUI and session based connectivity (websocets)
-	Rich Internet client application providing searchable file database (Data Tables) and easy upload interface (jQuery File Upload)
-	Stores series matrixes (n experiments and m genomic features) as binary files
-	Tracks are converted to binary BigWiggle format for rapid data extraction and efficient storage
-	Accepts Wiggle, BedGraph, BigWiggle, and GFF and BED formats
-	Can calculate motif density from reference genome packages
-	Plots average signals or heatmaps
-	Supports data sharing and collaboration
-	Recycles old calculations, provides storage/search engine for tracks and features
-	Dual web server/desktop design
-	Supports both point and anchored plots
-	Extensively tested and actively developed

Issues and bugs
---------------
Please visit [**issues tracker**](../issues) to view currently know issue. To report new issue/bug/feature request please click [**here**](../issues/new). If issue is connected to file upload please attach the file in the form.

Source code
-----------
If you require code repository access please email me. The code will become public upon release.
This repository contains only Shiny framework server code [R] and client browser code/libraries [HTML5, CSS3 and JavaScript]. There are two derivative projects for desktop end users:

-	[SeqPlots OSX App](https://bitbucket.org/przemol/seqplots_osxapp)
-	[SeqPlots Bioconductor R package]()
 
References
----------
***
> Have fun!

