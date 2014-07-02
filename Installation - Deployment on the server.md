# Deployment on the server #
> The server version is designed to be used by advanced users, who would like to provide shared SeqPlots service to a group of people.

##### System requirements
* R 3.1 or higher
* Shiny Server 1.0  


## **Installation**
1\. Install and configure the Shiny Server by following the instructions on https://github.com/rstudio/shiny-server

2\. Install SeqPlots R package and dependences by following the instruction here [here](Installation%20-%20R%20package)

3\. Copy SeqPlots files to Shiny Server application folder:
```
#!sh
cp -r $(Rscript -e "cat(system.file('seqplots', package='seqplots'))") /srv/shiny-server/
```
4\. Set up SeqPlots **data location** by running from R: 
```
#!r 
seqplots(root='/path/to/data/location')
```
5\. Edit first line of `/srv/shiny-server/shiny/server_config.R`, so the environment variable `root` matches the **data location**; for example:

```
#!r

Sys.setenv('root'='/var/shiny-server/DATA')
```


## **Usage**
After successful installation the SeqPlost web GUI will be available at `your_server_name:3838/seqplots_dev/`.

For further usage please refer to [quick start guide](Quick%20start) or specific chapters of [documentation](..).

--------------------------------
##### Additional genome packages
Genomic packages can be installed using standard bioconductor installer (Internet connection required). For example, to instal human reference genome (hg19):

```
#!r
source("http://bioconductor.org/biocLite.R")
biocLite("BSgenome.Hsapiens.UCSC.hg19")
```
Corresponding genome packages are required before uploading the files for plotting. 
Full list of supported genomes is avilable here: http://www.bioconductor.org/packages/release/BiocViews.html#___BSgenome

------------------------------
##### Alternative installation
SeqPlots can be directly cloned into Shiny Server application folder from git repository by using `git clone https://przemol@bitbucket.org/przemol/seqplots.git`. The following dependences must be installed in R:
 