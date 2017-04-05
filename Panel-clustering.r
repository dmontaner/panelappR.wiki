


##' The function `paGenPanMat` creates a _boolean_ matrix representing gene to panel membership.
mat <- paGenPanMat (pad, logical = FALSE)
dim (mat)
mat[1:5, 1:4]

##' We can use such matrix to define a distance
##' (_euclidean_ here but may be in this case a _correlation distance_ would be more suitable)
##' across panels.
##' Then we can cluster them to find how similar are them.
d <- dist (t (mat))
k <- hclust (d)


##' We can plot a dendrogram to represent the cluster doing
png ("plots/panel_cluster.png", width = 2000, height = 1000)
plot (k, hang = -1, main = "Euclidean distance", sub = "", xlab = "panels")
dev.off ()
##' ![](plots/panel_cluster.png)
##' 


##' Or a svg version:
svg ("plots/panel_cluster.svg", width = 30, height = 15)
plot (k, hang = -1, main = "Euclidean distance", sub = "", xlab = "panels")
dev.off ()
##' 
##' Find the [SVG plot here](plots/panel_cluster.svg)
##' 
