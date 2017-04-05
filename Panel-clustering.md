The function `paGenPanMat` creates a _boolean_ matrix representing gene to panel membership.


```r
mat <- paGenPanMat (pad, logical = FALSE)
dim (mat)
```

```
# [1] 3757  179
```

```r
mat[1:5, 1:4]
```

```
#       Agranulocytosis Amyotrophic lateral sclerosis/motor neuron disease
# A2ML1               0                                                  0
# AAAS                0                                                  0
# AAGAB               0                                                  0
# AARS                0                                                  0
# AARS2               0                                                  0
#       Anophthalmia/microphthamia A- or hypo-gammaglobulinaemia
# A2ML1                          0                             0
# AAAS                           0                             0
# AAGAB                          0                             0
# AARS                           0                             0
# AARS2                          0                             0
```

We can use such matrix to define a distance
(_euclidean_ here but may be in this case a _correlation distance_ would be more suitable)
across panels.
Then we can cluster them to find how similar are them.


```r
d <- dist (t (mat))
k <- hclust (d)
```

We can plot a dendrogram to represent the cluster doing


```r
png ("plots/panel_cluster.png", width = 2000, height = 1000)
plot (k, hang = -1, main = "Euclidean distance", sub = "", xlab = "panels")
dev.off ()
```

```
# png 
#   2
```

![](plots/panel_cluster.png)

Or a svg version:


```r
svg ("plots/panel_cluster.svg", width = 30, height = 15)
plot (k, hang = -1, main = "Euclidean distance", sub = "", xlab = "panels")
dev.off ()
```

```
# png 
#   2
```


Find the [SVG plot here](plots/panel_cluster.svg)

