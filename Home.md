# Welcome to **SeqPlots**, the interactive tool for visualizing track signal and sequence motif density along genomic features using average plots and heatmaps.

##Content list
1. Quick start
2. Installation
    * Mac OS X app
    * R package
    * Deployment on the server
3. Adding and managing files
4. Viewing and manipulating plots
5. Heatmap specific parameters
6. Output and batch operations
7. [Error messages explained](https://bitbucket.org/przemol/seqplots/wiki/Errors%20explained)

##Summary
The SeqPlots is universal, web browser based tool for plotting average track signal (e.g. reads coverage) and sequence motif density over user specified genomic features. The data are visualized on linear plot, with error estimates as fields, or as series of heatmaps that can be sorted and clustered. The dual-purpose implementation allows running the software locally on desktop or deploying it on server. The unique features of our software are collaboration and data sharing capabilities, as well as ability to store pre-calculated result matrixes, that combine many sequencing experiments and in-silico generated tracks with multiple different features. These binaries can be further used to generate new combination plots on fly, run automated batch operations or share with colleagues, who can adjust their plotting parameters without loading actual tracks and recalculating numeric values.

##Availability
The software is available as a Mac OS X (10.6 or higher) app bundle combing R, all required packages and scripts([subproject home]). For other operating systems there is R package available ([subproject home]). The project can be deployed on server using free and open sourced (GPL licensed) Shiny Server (https://github.com/rstudio/shiny-server), making it available for multiple clients. Just clone this repo to Shiny Server application directory and set up data location.

```
git clone https://przemol@bitbucket.org/przemol/seqplots.git/wiki
```



## Issues and bugs
Please visit https://bitbucket.org/przemol/seqplots/issues to view currently know issue. To report new issue/bug/feature request please click [**here**](https://bitbucket.org/przemol/seqplots/issues/new). If issue is connected to file upload please attach the file in the form.

## Wiki features

This wiki uses the [Markdown](http://daringfireball.net/projects/markdown/) syntax.

The wiki itself is actually a git repository, which means you can clone it, edit it locally/offline, add images or any other file type, and push it back to us. It will be live immediately.

Go ahead and try:

```
$ git clone https://przemol@bitbucket.org/przemol/seqplots.git/wiki
```

Wiki pages are normal files, with the .md extension. You can edit them locally, as well as creating new ones.

## Syntax highlighting


You can also highlight snippets of text (we use the excellent [Pygments][] library).

[Pygments]: http://www.pygments.org/


Here's an example of some Python code:

```
#!python

def wiki_rocks(text):
    formatter = lambda t: "funky"+t
    return formatter(text)
```


You can check out the source of this page to see how that's done, and make sure to bookmark [the vast library of Pygment lexers][lexers], we accept the 'short name' or the 'mimetype' of anything in there.
[lexers]: http://pygments.org/docs/lexers/


Have fun!