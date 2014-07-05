Welcome to **SeqPlots**
=======================
> An interactive tool for visualizing track signals and sequence motif densities along genomic features using average plots and heatmaps.

##### Examples

  ![Examples of Seq Plots interfce and outputs](https://bitbucket.org/repo/k7kBAM/images/2611294191-t.png)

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
SeqPlots is a web browser tool for plotting average track signals (e.g. read coverage) and sequence motif densities over user specified genomic features. The data can be visualized in linear plots with error estimates or as series of heatmaps that can be sorted and clustered. The software can be run locally on a desktop or deployed on a server and allows easy data sharing.  SeqPlots pre-calculates and stores binary result matrices, allowing rapid plot generation.  Plots can also be run in batch.   

Availability
------------
Standalone versions of SeqPlots are available as a Mac OS X (10.6 or higher) app bundle combing R, all required packages and scripts([subproject home]) or as an R package ([subproject home]). SeqPlots can also be deployed on a server using free and open sourced (GPL licensed) Shiny Server (https://github.com/rstudio/shiny-server), making it available for multiple clients. For the server version, clone this repo to Shiny Server application directory and set up data location: ```git clone https://przemol@bitbucket.org/przemol/seqplots.git```.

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
