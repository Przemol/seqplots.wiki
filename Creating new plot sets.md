Running the plot-set jobs
=========================

The **file collection modal** allows choosing signal tracks and feature files from the collection to calculate average plots and heat maps. Press `New plot set` button to bring it up. If you wish tu upload more files please refer to [adding new files documantation](Adding%20and%20managing%20files).This window have three tabs:

* `Tracks` gather signal files, that is Wiggle, BigWiggle and BedGraph
* `Features` gather genomic feature files, that is BED, GFF and GTF
* `Sequence features` allows to set up the sequence motif density track

> ![Screenshot 2014-07-02 22.39.58.png](https://bitbucket.org/repo/k7kBAM/images/55607231-Screenshot%202014-07-02%2022.39.58.png)

Selecting files
---------------

Both `Tracks` and `Features` tabs allow to review all the information about files, filter them and sort by any column. The "Search:" dialog allows to quickly filter the files by any field, while dropdowns below the file grid allow for more advanced filtering on specific columns. 

Files are selected by clicking on file name, or any other part of the row beside `Show comment` and `Download` or `Remove` buttons. Chosen files are highlighted in light blue. Clicking the file name again will cancel the selection. At least one signal track or motif and one feature file must be selected before starting the calculation.

Setting up plot options
-----------------------

The set of options controlling the plot settings is available below the file grid/motif option:

1. **`Bin track @ [bp]:`** - this numeric input determines the resolution of data acquisition; the default value 10 means that 10bp intervals within the plotting range will be summarized by calculating the mean. Higher values increases the speed of calculation and produces smoother plots. See the [explanations](Terms).
2. **`Choose the plot type`** - this radio box determines the mode of plots
    * *`Point Features`* - plot a range around feature start or end depending on it's directionality, see [explanations](Terms)
    * *`Midpoint Features`* - calculates the middle point of the feature and plot a range around it 
    * *`Anchored Features`* - scale the features to given pseudo-length and plots the range upstream of the beginning and downstream of the end
3. **`Ignore strand`** - the directionality (strand) will be ignored, that its `+`, `-` and `*` ranges will be centered on start and plotted in the same direction
4. **`Ignore zeros`** - the signal values equal to 0 in the track will be ignored, that is will be excluded from mean and errors calculation
5. **`Calculate heatmap`** - this checkbox determines if heat map matrix should be saved; uncheck it will speed up calculation calculation, but only average plots will be feasible in this plot set.
6. **`Plotting distances in [bp]`** - the distances in to be plotted:
    * *`Upsteram`* - the plotting distance in base pairs upstream to the feature 
    * *`Anchored`* - the pseudo-length, to which the features will be extended or shrunk using linear approximation (only for anchored plots)
    * *`Downstream`* - the plotting distance in base pairs downstream to the feature

Plotting sequence motif density
-------------------------------

`Sequence features` tab allows to calculate and plot the motif density around genomic features using the reference sequence package. Motif plots can be mixed with track files' signal plots. The following options can be set here:

1. **`DNA motif`** - the DNA motif 
1. **`Sliding window size in base pairs [bp]`** - the size of the sliding window for motif calculation. The value (number of matching motifs within the window) is reported in the middle of the window, e.g. if window is set to 200bp, DNA motif is "GC" and there are 8 CpGs in first 200 bp of the chromosome the value 8 will be reported at 100th bp.
1. **`Display name`** - The name of the motif that will be shown in key and heatmap labels. Leave blank to use `DNA motif` value. 
1. **`Plot heatmap or error estimates`** - this checkbox determines if heatmap matrix and error estimates should be calculated. If unchecked much faster algorithm will be used for motif density calculation, but only the average plot without the error estimates will be available.
1. **`Match reverse complement as well`** - determined if reverse complement motif should be reported as well. For example the TATA motif will report both TATA and ATAT with this option selected.

> ![Clipboard04.png](https://bitbucket.org/repo/k7kBAM/images/2164713333-Clipboard04.png)

Clicking `Add` button adds the motif to plot set, while `Reset All` clears the motif selection. On the right side from motif setting panel is the list summary of included motifs.

Starting the plot set calculation
---------------------------------
The option are executed by pressing `Run calculation` button. This dismisses the **file collection modal** and brings up the calculation dialog, which shows the progress. On Linux and Mac OS X (systems supporting fork based parallelization) the calculation can be stopped using the `Cancel` button - this will bring back all settings in **file collection modal**.

> ![Clipboard02.png](https://bitbucket.org/repo/k7kBAM/images/1283019962-Clipboard02.png)

After the successful execution the **plot array** will appear. In case of error the informative error pop-up will explain the problem. Please reffer to error section for further information.

> ![Clipboard03.png](https://bitbucket.org/repo/k7kBAM/images/3789744061-Clipboard03.png)