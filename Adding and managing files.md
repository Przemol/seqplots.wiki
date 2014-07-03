Adding and managing files
=========================

##### Supported file formats

Tracks:

* BigWig - http://genome.ucsc.edu/FAQ/FAQformat.html#format6.1
* Wigggle - http://genome.ucsc.edu/goldenPath/help/wiggle.html
* BedGrapg - http://genome.ucsc.edu/goldenPath/help/bedgraph.html

Features:

* BED - http://genome.ucsc.edu/FAQ/FAQformat.html#format1
* GFF - http://genome.ucsc.edu/FAQ/FAQformat.html#format3
* GTF (with .gff extantion) - http://genome.ucsc.edu/FAQ/FAQformat.html#format4

Files must be formatted according to UCSC guidelines. All widely used chromosome names conventions are accepted, e.g. for human files either 'chr1' or '1' can be used, however these conventions should not be mixed within single files.

------------------------------------------------------------------------------------------

Adding files
------------

Pressing the `Add files` button brings up the **file upload panel**.

> ![Screenshot 2014-07-02 21.52.02.png](https://bitbucket.org/repo/k7kBAM/images/222306480-Screenshot%202014-07-02%2021.52.02.png) 

It is possible to drag and drop files here. Alternatively, pressing `Add files...` button opens system file selection menu. Before starting the upload two mandatory and one optional information must be provided about each file. 

* User ID
* Reference genome - drop-down menu containing reference genome package currently installed in R
* Comments (optional)

The contents of the text field can be copied across files by clicking the icon left from the field. The default values can be set using `Set defaults...` button. Default values are stored using the browser cookies, and the settings will be remembered across different sessions as long as the same web browser is used. The file extensions that are not supported will raise an error.

> ![Screenshot 2014-07-02 22.03.54.png](https://bitbucket.org/repo/k7kBAM/images/273357120-Screenshot%202014-07-02%2022.03.54.png)

There are `Start` and `Cancel` buttons available for each file. Pressing them start the upload process and removes the file from upload list respectively. To apply these operations to all files simultaneously, press  `Start upload` or `Cancel upload` buttons at the top of **file upload modal**. 

During the upload process the progress bar and upload speed information are being displayed. After the upload is completed SeqPlots gives a feedback. in case of unsuccessful upload the informative error message is given. The errors can occur when the file was misformatted or chromosome names did not matched the reference genome. For more information please refer to [errors documantation](Errors%20explained)

> ![Screenshot 2014-07-02 22.25.59.png](https://bitbucket.org/repo/k7kBAM/images/2597297486-Screenshot%202014-07-02%2022.25.59.png)

To dismiss this modla click on `X` or whatever outside of it.

------------------------------------------------------------------------------------------

Downloading and removing files
------------------------------
Clicking the `New plot set` button brings up the **file collection modal**. The primary function of this window is to choose signal tracks and feature files to use for calculating the plots. However, it provides basic file management capabilities. It is possible to review all the information about files, filter them and sort by any column. The red `x` button on the right site of file table removes a single file from the collection, while `Remove selected files` button will erase all selected files.

> ![Screenshot 2014-07-02 22.39.58.png](https://bitbucket.org/repo/k7kBAM/images/55607231-Screenshot%202014-07-02%2022.39.58.png)
