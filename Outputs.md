Downloading output files and batch operations
=================================

Plots can be downladed as PDFs by clicking `Line plot` or `Heatmap` buttons in the "Download:" section of the **tool panel** (above the plot preview).

> ![Download:" section of tool panel with `Line plot` and `Heatmap` buttons](img/09_01.png)

The small buttons next to `Line plot` and `Heatmap` produce additional output files:

* the `i` button next to `Line plot` downloads the PDF containing average plot keys
* `cluster diagram` button next to `Heatmap` downloads a cluster report giving cluster assignments and sorting order for each feature as a comma separated value (CSV) spreadsheet.

The cluster report contains following columns:

* ```chromosome``` - the name of chromosome, contig or scaffold
* ```start``` - start of the feature (1 based chromosomal coordinate)
* ```end``` - end of the feature (1 based chromosomal coordinate)	
* ```width``` - width of the feature in base pairs
* ```strand``` - strand	of the feature
* ```metadata_...``` - annotation columns present in the original GFF/BED e.g. gene name, score, group 
* ```originalOrder``` - number of feature (row) in GFF/BED, can be used to restore original order after sorting on cluster ID
* ```ClusterID``` - the numeric ID of the cluster.  The topmost cluster on the heatmap is annotated with 1, and the bottom cluster with k, where k equals to number of clusters selected, exported only if clustering is enabled
* ```SortingOrder``` - the order imposed on heatmap by sorting by mean row(s) values, exported only if sorting is enabled
* ```FinalOrder``` -  the final order of heatmap's rows, this can be influenced by sorting and clustering; 1 indicates topmost row

Sample report:
\footnotesize

```
chromosome	start	end		width	strand	metadata_group	originalOrder	ClusterID	SortingOrder	FinalOrder
chrI		9065087	9070286	5200	+		g1				1				1			3				3
chrI		5171285	5175522	4238	-		g1				2				3			50				43
chrI		9616508	9618109	1602	-		g1				3				3			13				43
chrI		3608395	3611844	3450	+		g1				4				3			11				12
```

\normalsize

Table view:
\scriptsize

| chromosome  | start     | end       | width     | strand | metadata_group | originalOrder | ClusterID | SortingOrder | FinalOrder |
| ----------- | --------- | --------- | --------- | ------ | -------------- | ------------- | --------- | ------------ | ---------- |
| chrI        | 9065087   | 9070286   | 5200      | +      | g1             | 1				      | 1			    | 3	           | 3          |
| chrI        | 5171285	  | 5175522	  | 4238      |	-		   | g1             | 2				      | 3			    | 50				   | 43         |
| chrI		    | 9616508	  | 9618109	  | 1602	    | -		   | g1				      | 3				      | 3			    | 13				   | 43         |
| chrI		    | 3608395	  | 3611844	  | 3450	    | +		   | g1				      | 4				      | 3			    | 11				   | 12         |

\normalsize

PDF output size
---------------
The last tab (`Batch operation and setup`) on the **tool panel** includes batch operations and various other settings including PDF output size. By default the output PDF will be A4 landscape. This can be changed using the drop-down list to following settings:

* `user defined` - this option reveals two numeric inputs that allows to set output PDF width and height. The values must be given in inches.
* `Legal rotated` - US Legal landscape: 14" by 8.5"
* `A4` - A4 portrait: - 8.27" × 11.69"
* `Letter` - US Letter portrait: 8.5" × 11"
* `Legal` - US Legal portrait: 8.5" × 14"
* `Executive` - a.k.a Monarch paper: 7.25 × 10.5"

> ![The view on top part of batch operation and setup panel](img/09_02.png)

Batch operations 
----------------
Controls to plot multiple plots at once are located on the `Batch operation and setup` tab, just below PDF paper options. It is possible to output the plots to multipage PDF, plot an array of plots on a single page (for average plots) or mix these options together.

> ![The view on bottom part of batch operation and setup panel](img/09_03.png)

The first drop-down controls the type of the plot - either average or heatmap. The second drop down determines the strategy to traverse the **plot grid**. The options include:

* `single` - every single feature-track pair will be plotted on separate plot
* `rows` - the **plot grid** will be traversed by rows, which means one plot that contains all tracks per feature will be prepared
* `columns` - the **plot grid** will be traversed by columns, which means one plot that contains all features per tracks will be prepared

The `multi plot grid` option controls how many plots will be placed on each page of the PDF output, e.g. 1x1 means one plot per one page, while 3x4 means 3 columns and 4 rows of plots. If number of plots exceeds the number of slots on page the new page will be added to the PDF.

`Filter names` will apply a filter to plot titles, which are based on on uploaded file names. For example, if you uploaded 100 files starting with a prefix of "my_experiment_", you can remove this fragment from each plot title and/or heatmap caption by putting this string in `Filter names`. 

Finally, pressing `Get PDF` produces the final output file. Please see example below:

> ![Batch plot usage example - multiple average plots aranged in 6x2 plot grid](img/09_04.png)
