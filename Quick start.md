Quick start guide
=================

1. Start the SeqPlots. Refer to installation guides for platform specific information. After successful initiation the web interface should automatically open in your default web browser. If you are web server user just navigate your browser to server address.
    ![The SeqPlots interface in web browser](https://bitbucket.org/repo/k7kBAM/images/1909426000-Screen%20Shot%202014-02-13%20at%206.44.40%20PM.png "Optional title")


2. Upload some feature (BED or GFF) and track (BigWig or WIG) files. They can be gzip compressed (e.g. file1.bed.gz). Press green "Add files..." button or just drag and drop files into the window. The ready to upload files will show up in upload window, where you select user name, reference genome and optionally add some comments.
    >
    >![Screen Shot 2014-02-13 at 7.07.50 PM.png](https://bitbucket.org/repo/k7kBAM/images/937999285-Screen%20Shot%202014-02-13%20at%207.07.50%20PM.png)


3. When all is done press blue "Start upload" button. After upload and processing is done the green "SUCCESS" label should show. It means that file is on the registered and ready to use. Occasionally the file might be mot formatted properly or chromosome names might not agree with reference genome. In such case a verbose error will window appears and file as labeled as "ERROR". For further information please refer to [**errors chapter**](Errors explained).

    >![Screen Shot 2014-02-13 at 7.03.11 PM.png](https://bitbucket.org/repo/k7kBAM/images/2173913735-Screen%20Shot%202014-02-13%20at%207.03.11%20PM.png)


4. Dismiss upload window and press blue "New plot set" button on side panel. This will bring up file management window. In file management window select ant least one file from "Features" tab and either one or more file from "Tracks" file or sequence motif(s). The sequence motifs and tracks can be processed and plotted together.

    >![Screen Shot 2014-02-13 at 7.35.03 PM.png](https://bitbucket.org/repo/k7kBAM/images/1516552367-Screen%20Shot%202014-02-13%20at%207.35.03%20PM.png)


5. When you decided which files/motifs to plot it is time to set up the processing options. You can find these in the button of plotting window. For first plot you should do just fine with default options, to learn more check [**this**](Running the plot-set jobs) section.

    >![Screen Shot 2014-02-13 at 7.29.30 PM.png](https://bitbucket.org/repo/k7kBAM/images/3663675725-Screen%20Shot%202014-02-13%20at%207.29.30%20PM.png)


6. After options are set up press blue "Run calculation" button. This will dismiss the file management modal and show processing window. Here you can observe the progress of the task and optionally cancel it if no longer required (or you forgot to add some very important file to the plot-set).

    >![Screen Shot 2014-02-13 at 7.56.24 PM.png](https://bitbucket.org/repo/k7kBAM/images/3471340513-Screen%20Shot%202014-02-13%20at%207.56.24%20PM.png)


7. After some time the calculation will finish (fingers crossed, without the error) and you will be able to see plot set array. In here you can choose which feature-track or feature-motif pairs to plot. Choose one or more checkboxes and press grey "Replot" button (or RETURN from your keyboard). You can also check "Reactive plotting" checkbook just next to it - it will automatically apply changes to plots as soon you make them.

    >![Screen Shot 2014-02-13 at 8.12.37 PM.png](https://bitbucket.org/repo/k7kBAM/images/1359290414-Screen%20Shot%202014-02-13%20at%208.12.37%20PM.png)
    >>![Screen Shot 2014-02-13 at 8.01.31 PM.png](https://bitbucket.org/repo/k7kBAM/images/652904441-Screen%20Shot%202014-02-13%20at%208.01.31%20PM.png)


8. Congratulation! Your First plot is complete, you can see the preview of it on the side panel.
    
    >![Screen Shot 2014-02-13 at 8.17.26 PM.png](https://bitbucket.org/repo/k7kBAM/images/347966363-Screen%20Shot%202014-02-13%20at%208.17.26%20PM.png)


9. You are able to set up labels, titles, font sizes, legends and may more on side panel tabs, take a look at [**this**](Viewing and manipulating plots) chapter.

    >![Screen Shot 2014-02-13 at 8.28.06 PM.png](https://bitbucket.org/repo/k7kBAM/images/3056906905-Screen%20Shot%202014-02-13%20at%208.28.06%20PM.png)


10. By clicking the plot preview you can enlarge it for better view. When everything is ready you can get the plot as PDF bt clicking green "Line plot" button just on the top of side panel.
    ![Plot_2014-02-13_20-31-31.png](https://bitbucket.org/repo/k7kBAM/images/369573870-Plot_2014-02-13_20-31-31.png)


11. You can also visualize the signal as a heatmap. Please note that heatmap plotting is possible only for single feature file or files containing exactly the same number of genomic ranges (which will become the rows of heat map). For heatmap you can choose to sort and/or cluster it using k-means. To learn more about heatmaps click (**here**).
    ![Screen Shot 2014-02-13 at 8.47.00 PM.png](https://bitbucket.org/repo/k7kBAM/images/721186730-Screen%20Shot%202014-02-13%20at%208.47.00%20PM.png)


12. Similarly to line plot you can grab the heatmap PDF using 'Heatmap' button just on the top of side panel.
Just attached to it, there is small button allowing you to get cluster definitions.
    ![download_heatmap.png](https://bitbucket.org/repo/k7kBAM/images/3722291814-download_heatmap.png)

