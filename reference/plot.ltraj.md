# Graphical Display of an Object of Class "ltraj"

New arguments to allow a better control by the user, plus a computation
of xlim/ylim that ensures that the bounding box of the maps are the same
for each burst (see parameter `center`). Also enables the plot of a
`SpatialPoints(DataFrame)` in the background.

## Usage

``` r
# S3 method for class 'ltraj'
plot(
  x,
  id = unique(unlist(lapply(x, attr, which = "id"))),
  burst = unlist(lapply(x, attr, which = "burst")),
  by = c("burst", "id", "none"),
  na.rm = TRUE,
  spixdf = NULL,
  spoldf = NULL,
  spotdf = NULL,
  xlim = NULL,
  ylim = NULL,
  center = FALSE,
  addpoints = TRUE,
  addlines = TRUE,
  box = FALSE,
  final = TRUE,
  mfrow,
  ppar = list(pch = 21, col = "black", bg = "white"),
  lpar = list(),
  spixdfpar = list(col = gray((240:1)/256)),
  spoldfpar = list(col = "green"),
  spotdfpar = list(pch = 3, col = "darkgreen"),
  ...
)
```

## Arguments

- x:

  An object of class `ltraj`.

- id:

  A character vector containing the identity of the individuals of
  interest.

- burst:

  A character vector containing the burst levels of interest.

- by:

  Character, replaces `perani`. Either `"burst"` (identical to
  `perani = FALSE`), `"id"` (identical to `perani = TRUE`), or `"none"`
  to plot all bursts at once.

- na.rm:

  Logical, whether to remove missing locations.

- spixdf:

  An object of class `SpatialPixelsDataFrame`.

- spoldf:

  An object of class `SpatialPolygons`.

- spotdf:

  An object of class `SpatialPoints`.

- xlim:

  The range to be encompassed by the x axis.

- ylim:

  The range to be encompassed by the y axis.

- center:

  Logical, whether to center each plot around the current burst (default
  = `FALSE`).

- addpoints:

  Logical. If `TRUE` (defaults), points corresponding to each relocation
  are drawn.

- addlines:

  Logical. If `TRUE` (defaults), points corresponding to each relocation
  are drawn.

- box:

  Logical, whether to add a `box` after plotting each individual plot
  (useful when a map overlaps the plot borders, default = `FALSE`).

- final:

  Logical. If `TRUE` (defaults), the initial and final relocations of
  each burst are indicated in blue and red, respectively.

- mfrow:

  A vector of the form `c(nr, nc)`, which allows the user to define the
  numbers of rows (`nr`) and columns (`nc`) in the device (the default
  uses `n2mfrow(length(id))` if `length(id) <= 12`, and
  `mfrow = c(3, 4)` otherwhise).

- ppar:

  A list of arguments that allows the user to modify point display,
  using any argument available to `points`. Default is
  `list(pch = 21, col = "black", bg = "white")`. See Details.

- lpar:

  A list of arguments that allows the user to modify line display, using
  any argument available to `lines`. Default is
  [`list()`](https://rdrr.io/r/base/list.html), i.e. an empty list. See
  Details.

- spixdfpar:

  A list of arguments that allows the user to modify
  SpatialPixelsDataFrame display, using any argument available to
  `image`. Default is `list(col = gray((240:1)/256))`.

- spoldfpar:

  A list of arguments that allows the user to modify SpatialPolygons
  display, using any argument available to `plot`. Default is
  `list(col = "green")`.

- spotdfpar:

  A list of arguments that allows the user to modify SpatialPoints
  display, using any argument available to `plot`. Default is
  `list(pch = 3, col = "darkgreen")`.

- ...:

  Arguments to be passed to the generic function `plot`.

## Value

No return value, function called for graphical output.

## Details

It is possible to use point and line parameters globally for every
trajectory displayed. In this case, `ppar` and `lpar` need just be a
list of graphical parameters, such as
`list(pch = 21, col = "black", bg = "white")`. It is also possible to
use parameters for single bursts or individual, using atomic vectors
with the same numbers of named elements than bursts/id, such as
`list(col = c(b1 = "blue", b2 = "red"))`. Finally, it is also possible
to use parameters for single steps, using as graphical parameter a list
of vectors of length equal to each trajectory. Such information can be
based on `infolocs`, see Examples.

## See also

See [`plot.ltraj`](https://rdrr.io/pkg/adehabitatLT/man/plot.ltraj.html)
for further details on initial function.

## Author

Initial function by Clement Calenge, modified by Mathieu Basille
<mathieu@basille.org>

## Examples

``` r
data(puechcirc, package = "adehabitatLT")

## Point and line parameters
plot(puechcirc, ppar = list(pch = 2, cex = .5), lpar = list(lty = 2,
    col = grey(.5)))

## Point and line parameters by burst
plot(puechcirc, ppar = list(col = c(CH930824 = "blue", CH930827 = "green",
    JE930827 = "red"), pch = 20), lpar = list(col = c(CH930824 = "blue",
    CH930827 = "green", JE930827 = "red")))


## Parameter 'by', 'mfrow' and 'id'
plot(puechcirc, by = "id", mfrow = c(1, 2))

plot(puechcirc, id = "JE93")

plot(puechcirc, by = "none", ppar = list(col = c(CH930824 = "blue",
    CH930827 = "green", JE930827 = "red"), pch = 20), lpar = list(col =
    c(CH930824 = "blue", CH930827 = "green", JE930827 = "red")))


## Using parameters for single steps
info <- list(data.frame(col = sample(c("red",
         "grey"), 80, rep = TRUE), stringsAsFactors = FALSE),
         data.frame(col = sample(c("blue", "darkred"),
             69, rep = TRUE), stringsAsFactors = FALSE),
         data.frame(col = sample(c("darkgreen", "purple"),
             66, rep = TRUE), stringsAsFactors = FALSE))
info <- mapply(function(x, y) {
    row.names(x) <- row.names(y)
    return(x)
}, info, puechcirc, SIMPLIFY = FALSE)
infolocs(puechcirc) <- info

## By burst (default)
plot(puechcirc, ppar = list(pch = 19, col = infolocs(puechcirc,
    "col", simplify = TRUE)), lpar = list(col = infolocs(puechcirc,
    "col", simplify = TRUE)), na.rm = FALSE)


## By individual
## Original function call
adehabitatLT::plot.ltraj(puechcirc)

## Corresponds to
plot(puechcirc, by = "id", box = TRUE, center = TRUE)

plot(puechcirc, by = "id",
    ppar = list(pch = 19, col = infolocs(puechcirc, "col", by = "id",
        simplify = TRUE)),
    lpar = list(col = infolocs(puechcirc, "col", by = "id",
        simplify = TRUE)), na.rm = FALSE)


## Using a SpatialPixelsDataFrame
data(puechabonsp, package = "adehabitatMA")
plot(puechcirc, spixdf = puechabonsp$map[,1])

plot(puechcirc, spixdf = puechabonsp$map[,1],
    ppar = list(pch = 2, cex = .5), lpar = list(lty = 2, col = "white"),
    spixdfpar = list(col = gray((1:240)/256)))


## Using a SpatialPolygonsDataFrame and a SpatialPointsDataFrame
cont <- adehabitatMA::getcontour(puechabonsp$map[,1])
plot(puechcirc, spoldf = cont)

plot(puechcirc, spoldf = cont, ppar = list(pch = 2, cex = .5),
    lpar = list(lty = 2, col = grey(.5)), spoldfpar = list(col = "cornsilk",
        border = grey(.5)))

plot(puechcirc, spotdf = puechabonsp$relocs)
```
