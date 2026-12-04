# Changes in Traject Parameters Over Time

Modification of
[`plotltr`](https://rdrr.io/pkg/adehabitatLT/man/plotltr.html) with four
new arguments to allow a better control by the user (note that arguments
`pch` and `cex` have been removed and are now used in `ppar`).

## Usage

``` r
plotltr(
  x,
  which = "dist",
  by = c("burst", "id"),
  mfrow,
  addlines = TRUE,
  lpar = list(),
  addpoints = TRUE,
  ppar = list(pch = 16, cex = 0.7),
  ...
)
```

## Arguments

- x:

  An object of class `ltraj`.

- which:

  A character string giving any syntactically correct R expression
  implying the descriptive elements in `x` or the variables in the
  optional attribute `infolocs`.

- by:

  Character, replaces `perani`. Either `"burst"` (identical to
  `perani = FALSE`) or `"id"` (identical to `perani = TRUE`).

- mfrow:

  A vector of the form `c(nr, nc)`, which allows the user to define the
  numbers of rows (`nr`) and columns (`nc`) in the device (the default
  uses `n2mfrow(length(id))` if `length(id) <= 12`, and
  `mfrow = c(3, 4)` otherwhise).

- addlines:

  Logical. Indicates whether lines should be added to the plot.

- lpar:

  A list of arguments that allows the user to modify line display, using
  any argument available to `lines`. Default is
  [`list()`](https://rdrr.io/r/base/list.html), i.e. an empty list.

- addpoints:

  Logical. Indicates whether points should be added to the plot.

- ppar:

  A list of arguments that allows the user to modify point display,
  using any argument available to `points`. Default is
  `list(pch = 21, col = "black", bg = "white")`.

- ...:

  Additional parameters to be passed to the generic function `plot`.

## Value

No return value, function called for graphical output.

## Details

Also corrects a bug if the burst contains `infolocs`, in which case
other attributes (notably `burst` and `id`) were lost.

## See also

See [`plotltr`](https://rdrr.io/pkg/adehabitatLT/man/plotltr.html) for
further details on the initial function.

## Author

Initial function by Clement Calenge, modified by Mathieu Basille
<mathieu@basille.org>

## Examples

``` r
data(puechcirc, package = "adehabitatLT")

adehabitatLT::plotltr(puechcirc, "cos(rel.angle)")

plotltr(puechcirc, "cos(rel.angle)")
plotltr(puechcirc, "cos(rel.angle)", ppar = list(pch = 2, cex = 2),
    lpar = list(lty = 2, lwd = 2), mfrow = c(2, 2))


adehabitatLT::plotltr(puechcirc, "dist")

plotltr(puechcirc, "dist")
plotltr(puechcirc, "dist", ppar = list(pch = 3, col = "blue"),
    lpar = list(lty = 3, col = "red"), by = "id")


adehabitatLT::plotltr(puechcirc, "dx")

plotltr(puechcirc, "dx")
plotltr(puechcirc, "dx", ppar = list(col = rep(1:8, each = 6)),
    addlines = FALSE)
```
