

```r
library (panelappR)
load ("data/panelapp_data.RData")
```

# Export PanelApp Data

## XLS format

The function `paExport.xlsx` saves the data frames in `pad` into a unique _xlsx_ file.
The different data frames are allocated in different sheets of the file.

Currently the "publications" and "phenotypes" data sets are not saved into the _xlsx_ spreadsheet.
This is because those 2 data frames contain text field with _tab_ and _newline_ symbols which break the _XLS_ format. 



```r
paExport.xlsx (pad, file = "data/data_panelapp.xlsx")
```

## SQLite format

The function `paExport.sqlite` saves the data frames in `pad` into a unique _sqlite_ file.
The `protect`  parameter should be set to FALSE if you want to overwrite the _sqlite_ file.


```r
paExport.sqlite (pad, file = "data/panelap_data.sqlite", protect = FALSE)
```

```
# Writing table: panels
# Writing table: disorders
# Writing table: genes
# Writing table: evidences
# Writing table: publications
# Writing table: phenotypes
# Writing table: ensembl
```

