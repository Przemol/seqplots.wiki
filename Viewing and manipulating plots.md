Plotting
========
> This section focuses on average (line) plots and options common between these and heatmaps. For heatmap options please refer to heatmps documentation.

Previewing plot
---------------

After calculating or loading plot set select the pairs of features and tracks/motifs using **plot array** checkboxes. Clicking on the column name (tracks/motifs) toggles the whole column selection, Similarly clicking on row name (features) toggles the whole row selection. Clicking on top-left most cell of **plot array** toggles the selection of whole array.

> ![Clipboard10.png](https://bitbucket.org/repo/k7kBAM/images/4052916832-Clipboard10.png)

If at least one pair on **plot array** is selected pressing `Line plot` button produces average plot preview and `Heatmap` button the heatmap preview. Finally, pressing `refresh` button or [RETURN] key from keyboard applies the new selection and options. These operations are done automatically in [reactive mode](AdvancedOptions).

> ![Clipboard05.png](https://bitbucket.org/repo/k7kBAM/images/2659621116-Clipboard05.png)

Below the plotting buttons are seven panels. On application start the first panel responsible for bringing file upload, management and plot set calculation modals is active. The further three panels hold common plot settings.
 
Titles and axis panel 
--------------------- 

This panel groups settings influencing the plot main title, axis labels, various font sizes plus vertical and horizontal plot limits.

* `Title` - The main title of the plot, shown in top-center part of the figure; default empty
* `X-axis label` - Label shown below horizontal axis; default empty
* `Y-axis label` - Label shown below vertical axis; default empty
* `Title font size` - Font size of the title in points (point = ~1/72 an inch for standard A4 output); default 20 points
* `Labels font size` - Font size of axis labels in points; default 16 points
* `Axis font size` - Controls axis ticks font size, that is size of the numbers indicating position in base pairs on X-axis and means signal value on X-axis; default 14 points
* `Set X-axis limits` - Set hard plotting limits for X-axis; default values are whole range chosen during plot set calculation
* `Set Y-axis limits` - Set hard plotting limits for Y-axis; default values are a range between lowest and highest mean signal extended by error estimate

> ![Clipboard06.png](https://bitbucket.org/repo/k7kBAM/images/2242237196-Clipboard06.png)

Guide lines and data scaling
----------------------------

Controls in this panel controls the display of guide lines and error estimates, and allows to log scale the signal prior to plotting.

* `Transform signal` - if set to `*Log2 transform*` performs log2 transformation of the signal prior to plotting; default setting is `*Do not transform*`
* `Show vertical guide line` - show the vertical line at point 0 - beginning of the feature or midpoint and end of the pseudo-length scaled features (only for anchored plots); turn on by default
* `Show horizontal guide line` - show the horizontal line at user determined height; turn off by default
* `Show error estimates` - show error standard error and 95% confidence interval as fields, if turned off only the line representing the mean signal is shown; turn on by default

> ![Clipboard08.png](https://bitbucket.org/repo/k7kBAM/images/1283370241-Clipboard08.png)

Keys, labels and colors panel
-----------------------------

This panel groups two types of controls. `Colors`, `Label` and `Priority/Order` are a checkboxes revealing further controls on **plot set grid**, specific for a feature-track pair or sub-heatmap. `Show plot key`, `Show error estimate key` and `Legend font size` re global controls specific for average plots. Inputs on **plot set grid** do not have specific labels, but the tooltip explaining their meaning is shown on mouse cursor hover.


* `Colors` - checkboxes revealing a color picker on **plot set grid**. This input allows to control the colors of specific feature-track pair average plots or or sub-heatmaps. In browser supporting the color picker 'e.g Chrome' the system dialog will show up. In other browsers (e.g. Firefox) the javaScript color picker will be initialized.
* `Label` - checkboxes revealing a label text input **plot set grid**. This controls the names shown on the **key** with average plots or the heatmap top labels.
* `Priority/Order` - checkboxes revealing numeric input on **plot set grid**. These number determine the order of average plots and hetamaps. Feature-track pair with the highest priority will be listed on the top of **key** for average plots and left-most for heatmaps.
* `Show plot key` - shows the key giving the color to feature-track pair label mapping. If turned on the additional drop-down allows to choose the position on the plot, top-right by default
* `Show error estimate key` - shows the key gexplaining the meaning of error fields. If turnedon the additional drop-down allows to choose the position on the plot, top-left by default 
* `Legend font size` - set the size of font used to plot the keys; 12 default 

> ![Clipboard09.png](https://bitbucket.org/repo/k7kBAM/images/935999094-Clipboard09.png)

> ![Screenshot 2014-07-03 15.28.23.png](https://bitbucket.org/repo/k7kBAM/images/3110269793-Screenshot%202014-07-03%2015.28.23.png)