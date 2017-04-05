

[PanelApp]: https://panelapp.extge.co.uk/crowdsourcing/PanelApp/Login "PanelApp Home Page"

[Ensembl]: http://www.ensembl.org/index.html "Ensembl web site"
[Biomart]: http://www.ensembl.org/biomart/martview "Ensembl Biomart web site"


Download data
================================================================================

All __CURATED ????__ data in the current release of [PanelApp] can be downloaded using the `paDownload` function.


```r
library (panelappR)
pad <- paDownload ()
```

`pad` is a __list__ containing the following data frames:

- panels
- disorders
- genes
- evidences
- publications
- phenotypes
- ensembl

The function `paAnnotate` will download gene annotation from [Ensembl]-[Biomart]
and incorporate such information in the `ensembl` element of the `pad` list.


```r
head(pad$ensembl)
```

```
#   GeneSymbol EnsembleGeneIds
# 1      A2ML1 ENSG00000166535
# 2       AAAS ENSG00000094914
# 3      AAGAB ENSG00000103591
# 4       AARS ENSG00000090861
# 5       AARS         LRG_359
# 6      AARS2 ENSG00000124608
```


```r
pad <- paAnnotate (pad)
```


```r
head(pad$ensembl)
```

```
#   GeneSymbol EnsembleGeneIds hgnc_symbol    hgnc_id chromosome_name
# 1      A2ML1 ENSG00000166535       A2ML1 HGNC:23336              12
# 2       AAAS ENSG00000094914        AAAS HGNC:13666              12
# 3      AAGAB ENSG00000103591       AAGAB HGNC:25662              15
# 4       AARS ENSG00000090861        AARS    HGNC:20              16
# 5       AARS         LRG_359        <NA>       <NA>            <NA>
# 6      AARS2 ENSG00000124608       AARS2 HGNC:21022               6
#   start_position end_position strand   gene_biotype
# 1        8822472      8887001      1 protein_coding
# 2       53307456     53324864     -1 protein_coding
# 3       67201033     67255195     -1 protein_coding
# 4       70252295     70289543     -1 protein_coding
# 5             NA           NA     NA           <NA>
# 6       44299654     44313326     -1 protein_coding
```

By default `paAnnotate` will query the __latest__ version of [Ensembl]. 
The option `latestVersion = FALSE` will download the annotation from
[Ensembl version 80](http://may2015.archive.ensembl.org)
which was the first used to develop PanelApp.
This is interesting as the internal _gene universe_ used in [PanelApp]
is still using the original _ensembl 80_ IDs,
and at some point it may not be clear how to update those IDs to newer Ensembl versions,
or how they should be converted to some other data base. 


```r
pad0 <- paAnnotate (pad, latestVersion = FALSE)
```

As in this example,
`paAnnotate` overwrites the annotation columns in `pad$ensembl`
if it is called over an already annotated list.



