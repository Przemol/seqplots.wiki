Plotting and adjusting heatmaps
===============================

Heatmaps can be more informative comparing to average plots. If the variability in signal along given genomic feature comes from different biological classes the average plot might not be sufficient for proper examination of the signal or even misleading. SeqPlots implements heatmap plotting in similar way to Galaxy, plotting track-feature pairs as sub-heatmaps horizontally aligned on single figure. All sub-heatmaps must have the same number of data rows, hence in single plot mode simultaneous plotting is possible only on single feature or features containing exact same number of ranges. The heatmaps can be sorted and clustered by k-means, hierarchical clustering and super self organising maps (SupreSOM).

> ![heanmap_good_ex.png](https://bitbucket.org/repo/k7kBAM/images/1895213226-heanmap_good_ex.png)

Heatmap setup tab
-----------------

This tab groups heatmap specific options, that allows to manipulate various data processing and graphical options.

> ![Screenshot 2014-07-03 16.10.16.png](https://bitbucket.org/repo/k7kBAM/images/1049253805-Screenshot%202014-07-03%2016.10.16.png) ![Screenshot 2014-07-03 16.55.59.png](https://bitbucket.org/repo/k7kBAM/images/3021189414-Screenshot%202014-07-03%2016.55.59.png)


* **`Preview heatmap`** - this checkbox indicates whether the preview of average plot or heatmap will be produced, its state is linked to `Line plot` and `Heatmap` buttons above the option tabs. It can be toggled from keyboard by using Ctrl/Cmd+H key combination
* **`Sort heatmap rows by mean signal`** - sorts the heatmap rows based on the mean value of each row across all sub-heatmps. The highest values on top. Turned off by default.
* **`Clustering algorithm`** - determines which clustering algorithm (k-means, hierarchical or SupreSOM) will be used to produce the clusters or turns of the clustering while *`do not cluster`* is selected. K-means by default.
* **`Choose individual heatmaps for sorting/clustering`** - similarly to `Colors`, `Label` and `Priority/Order`, which also works for heatmaps, this checkbox reveals new control on on **plot set grid** that determines if given sub-heatmap should be included in plotting and/or clustering. The excluded sub-plots will be plotted and clustered/ordered along with other sub-heatmaps, but their values would not influence the clustering/sorting. By default all sub-heatmaps are included. Following example shows hierarchical clustering on both heatmaps included (left) and second heatmap excluded (right):

    >  ![inc2.png](https://bitbucket.org/repo/k7kBAM/images/4155982567-inc2.png) ![icnc_ex.png](https://bitbucket.org/repo/k7kBAM/images/4073327971-icnc_ex.png)

* **`Heatmaps have individual color keys`** - this option determines if each sub-heatmap should have separate color key (plotted below the heatmap) or single, common key should be calculated for all sub-plots (plotted rightmost). By default all sub-heatmap have its own color keys. The example below show the difference between separate (left) and common (right) color keys:

    > ![indi.png](https://bitbucket.org/repo/k7kBAM/images/1010978368-indi.png) ![common.png](https://bitbucket.org/repo/k7kBAM/images/3557177120-common.png)

* **`Set default color key limits`** - this option determines the limits in mapping the numerical values to the colors. The range of generated is dependent on these options. Values smaller and lower than given limits will not produce further increase of heatmap color range, but will be plotted in the same color as closest limit value. If this checkbox is not selected, these values are auro-generated using **`Color key scaling`** parameter. If it is of two numerical fields are shown to hard set the limits. 
    * **`Color key scaling`** - this slider influence how color key limits are generated. For example, 0.01 (default value) calculates limits using data range from 1-99 percentile of available data points. 0.1 uses data range from 10-90 percentile. The general formula for limit is: [quantile(data, `Color key scaling`); quantile(data, 1-`Color key scaling`)]
    * **`min`** and **`max`** numeric inputs - in opposite to auto generating color key limits they can be directly given as numeric values

* **`Set individual color key limits`** - this option is similar to manual set up of color key limits, but allows to set up different values for individual sub-heatmaps. When this checkbox is selected **`min`** and **`max`** numeric inputs are revealed on **plot set grid** 
* **`Set default colorspace`** - When this option is selected three color pickers are being shown. This allows to set up custom color mappings for heatmaps. The following example below shows standard jet colors (left), default blue color mapping after selecting the checkbox (middle) and custom color selection (right):

   > ![normal_col.png](https://bitbucket.org/repo/k7kBAM/images/723133847-normal_col.png) ![blue-col.png](https://bitbucket.org/repo/k7kBAM/images/2321306585-blue-col.png) ![custm-col.png](https://bitbucket.org/repo/k7kBAM/images/2384556079-custm-col.png)

Other options controlling heatmap appearance
--------------------------------------------

Many options from other tabs influence heatmap output. Here we provide the list of these inputs, please refer to ["Viewing and manipulating plots"](Viewing%20and%20manipulating%20plots) for further reference.

* **Titles and axis panel** 
    * `X-axis label` - Label shown below horizontal axis, drawn separately for each sub-heatmap; default empty
    * `Y-axis label` - Label shown next to vertical axis, drawn separately for each sub-heatmap; default empty
    * `Labels font size` - Font size for axis labels and main labels of sub-heatmaps; default 16 points
    * `Axis font size` - Controls axis ticks font size; default 14 points
    * `Set X-axis limits` - Set hard plotting limits for X-axis; default values are whole range chosen during plot set calculation

* **Guide lines and data scaling panel**
    * `Transform signal` - if set to *`Log2 transform`* performs log2 transformation of the signal prior to plotting; default setting is *`Do not transform`*
    * `Show vertical guide line` - show the vertical line at point 0 - beginning of the feature or midpoint and end of the pseudo-length scaled features (only for anchored plots); turn on by default

* **Keys, labels and colors panel**
    * `Colors` - for hetmaps this input allows to control the color mapping of specific sub-heatmaps. The map allways start with white (for low color key limit) and finishes with selected color (for high color key limit).
    * `Label` - allows to set up custom sub-heatmap top labels
    * `Priority/Order` - The feature-track pairs with the highest priority will be plotted as left-most sub-heatmaps. 
    * `Legend font size` - control the font size of common color key, inactive if heatmaps have individual color keys; 12 default 


Cluster report
--------------

Users can download a feature data annotated with cluster IDs. The file is in CSV format (editable in Excel) and contains following columns:

* ```chromosome``` - the name of chromosome, contig or scaffold
* ```start``` - start of the feature (1 based chromosomal coordinate)
* ```end``` - end of the feature (1 based chromosomal coordinate)	
* ```width``` - width of the feature in base pairs
* ```strand``` - strand	of the feature
* ```metadata_...``` - the annotation columns driven from original GFF/BED e.g. gene name, score, group 
* ```originalOrder``` - number of feature (row) in GFF/BED, can be used to restore original order after sorting on cluster ID
* ```ClusterID``` - the numeric ID of the cluster, topmost cluster on heatmap annotated with 1, and the bottom cluster with k, where k equals to number of clusters selected, exported only if clustering is enabled
* ```SortingOrder``` - the order imposed on heatmap by sorting by mean row(s) values, exported only if sorting is enabled
* ```FinalOrder``` -  the final order of heatmap's rows, this can be influenced by sorting and clustering; 1 indicates topmost row

Sample report:

```
#!
chromosome	start	end		width	strand	metadata_group	originalOrder	ClusterID	SortingOrder	FinalOrder
chrI		9065087	9070286	5200	+		g1				1				1			3				3
chrI		5171285	5175522	4238	-		g1				2				3			50				43
chrI		9616508	9618109	1602	-		g1				3				3			13				43
chrI		3608395	3611844	3450	+		g1				4				3			11				12
```