#! /usr/bin/Rscript --vanilla

## z_make_all.r
## 2017-04-05 dmontaner@gmail.com
## spin .r scripts and knit .Rmd scripts. Just .md files created.

date ()
Sys.info ()[c("nodename", "user")]
commandArgs ()
rm (list = ls ())
R.version.string ##"R version 3.3.3 (2017-03-06)"
library (tools)
library (knitr); packageDescription ("knitr", fields = "Version") #"1.15.1"

set.seed (20170330)

##opts_chunk$set (comment = "#",  fig.show = "asis", warning = FALSE)   ## symbol preceding the R output. Needs to load knitr
opts_chunk$set (comment = "#")   ## symbol preceding the R output. Needs to load knitr

library (panelappR)
load ("data/panelapp_data.RData")
load ("data/panelapp_data_0.RData")

################################################################################

### CREATE MD FILES
.ficheros <- dir ()
.ficheros

for (.fichero in .ficheros) {
    print (.fichero)
    ## if (file_ext (.fichero) == "Rmd") {
    ##     knit (.fichero)
    ## }
    if (file_ext (.fichero) == "r") {
        spin (.fichero, report = FALSE)
    }
}


###EXIT
warnings ()
sessionInfo ()
q ("no")
