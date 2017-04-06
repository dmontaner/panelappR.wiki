


##' Many text fields in [PanelApp] may contain white spaces at the beginning or at the end.
##' Generally it is important to find those values and correct them.
##' 
##' Whites at the beginning or at the end are particularly problematic in fields containing ID values 
##' as they may break matching across different tables or databases.
##' 
##' The function `paNeedsTrim` in the `panelappR` library
##' is devised to spot such elements in [PanelApp] which need some trimming.
##' `paNeedsTrim` basically filters out the the properly formatted data,
##' and returns the subset of rows in the tables of the `pad` list which need
##' trimming in some of their columns.
##' 
##' `paNeedsTrim` returns text formatted tables where the text has been wrapped around double quotes.
##' Thus it should be easier to spot the untrimmed values.

nt <- paNeedsTrim (pad)

for (ta in names (nt)) {
    tabla <- nt[[ta]]
    if (nrow (tabla) > 0) {
        cat ("\n====================", ta, "====================\n")
        print (nrow (tabla))
        print (head (tabla))
    }
}
