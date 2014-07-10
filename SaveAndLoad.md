Saving and loading plot sets
============================

SeqPlots allows to save the plot sets as binary R files. This allows to quickly load pre-calculated set for replotting. Furthermore, the saved plot sets can be shared with other SePlots users.

Load or save plotset
--------------------

Following controls are available on "Load or save plotset" panel:

-   **`Load saved plot set`** - this drop-down list allows to select a plotset.
    Once the Rdata binary file is selected the **plot grid** will be shown instantaneously.
    Selecting the file reveals two additional buttons:

    - **`Remove dataset`** - this button deletes the selected saved plot set from user data.

    - **`Download plotset`** - this button saves a copy of the plotset in selected location.

-   **`Save current plot set`** - this control allows to save the current plot set. Once the desired name of the 
    file is put to the text input the `Save` button will appear. You can use it after
    calculating the plot set. It is also possible to save a copy of loaded plot sets. The plot set binary files 
    can be renamed simply by loading them, saving a copy and deleting original source file.

All saved dataset can be found in `data location`/publicFiles. Any SeqPlots Rdata binaries put in the folder will become available for loading in **`Load saved plot set`** control. 

> ![The view on the "Load or save plotset" panel](img/10_00.png)

Plot set files structure
------------------------

The plot sets files can be also directly loaded in R. This allows further processing and customization of the plots. Data structure is a nested list, which elements be accessed by `[[` R operator. The nesting goes as follow:

- **feature** - R list

    - **track** - R list


        - means - numeric vector giving mean for each (binned) genomic position
        - stderror - numeric vector giving standard error for each (binned) genomic position
        - conint - numeric vector
        - means - numeric vector
        - means - numeric vector