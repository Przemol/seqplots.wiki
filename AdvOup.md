Advanced options
================
Some additional SeqPlots options can be located at very bottom of `Bach operation and setup` tab:

> ![Screenshot 2014-07-03 23.54.46.png](https://bitbucket.org/repo/k7kBAM/images/3398572148-Screenshot%202014-07-03%2023.54.46.png)

* `Keep 1:1 aspect ratio in batch mode` - This option guarantee that the ratio between X- and Y-axis height will be 1, hence the produced plots will be rectangular in batch mode. This prevent stretching the plots while fitting the single row or column to one page. Turned on by default.

* `Always keep 1:1 aspect ratio` - This checkbox extends previous behaviours on single plots - the figures always will be rectangular, no matter the paper size. Turned off by default.

* `Reactive plotting` - While this checkbox is selected, all plotting operation ar executed on fly. That means changing the font size, title caption, etc. will execute the plotting routine and changes will be visible on preview. `Reactive plotting` might be useful for exploratory data analysis using plots. However, it is not recommended while working with big heatmap plots. Touleble from keyboard by pressing [ctrl/cmd+R]. Turned off by default.

* `Use multithreading for calculations` - This option is available only on desktop instances of SeqPlots under Mac OS X and Linux. While turned off R will not fork the child processes for plotting and plot set calculations. It is useful for debugging, since in single process mode all warning/errors will be directly printed to R console. Also might increase the performance for plotting small average plots. Turned off by default.

