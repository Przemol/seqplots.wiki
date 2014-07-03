Output files and batch operations
=================================

The main output format is portable document file (PDF). The files can be fetched by clicking `Line plot` and `Heatmap` buttons in "Download:" section of **tool panel** (above the plot preview).

> ![Screenshot 2014-07-03 22.49.20.png](https://bitbucket.org/repo/k7kBAM/images/2975483058-Screenshot%202014-07-03%2022.49.20.png)

Small buttons next to `Line plot` and `Heatmap` produce additional output files:
* `i` button next to `Line plot` downloads the PDF containing average plot keys
* `cluster indicates` button next to `Heatmap` downloads the comma separated values (CSV) spreadsheet with the cluster report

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

PDF output size
---------------
The last tab on **tool panel** includes bach operation and various setting including PDF output size. By default the output PDF will be horizontal (rotated) A4. This can be changed using the drop-down list to following settings:

* `user defined` - this option reveals two numeri inputs that allows to set output PDF width and height. The values must be given in inches.
* `Legal rotated` - horizontal US Legal paper: 14" by 8.5"
* `A4` - Standard ISO A4 paper: 8.27" × 11.69"
* `Letter` - US Letter paper: 8.5" × 11"
* `Legal` - US Legal paper: 8.5" × 14"
* `Executive` - a.k.a Monarch paper: 7.25 × 10.5"



> ![Screenshot 2014-07-03 23.00.12.png](https://bitbucket.org/repo/k7kBAM/images/4195568431-Screenshot%202014-07-03%2023.00.12.png)