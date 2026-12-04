# Highlighting the Patterns in Missing Values in Trajects

Modification of
[`plotNAltraj`](https://rdrr.io/pkg/adehabitatLT/man/showNAltraj.html)
with five new arguments to allow for a better control by the user.

## Usage

``` r
plotNAltraj(
  x,
  by = c("burst", "id"),
  addlines = TRUE,
  mfrow,
  ppar = list(pch = 16, cex = 0.3),
  lpar = list(),
  ...
)
```

## Arguments

- x:

  An object of class `ltraj`.

- by:

  Character. Either `"burst"` (defaults) to draw one plot per burst, or
  or `"id"` to group values by individual.

- addlines:

  Logical. Indicates whether lines should be added to the plot.

- mfrow:

  A vector of the form `c(nr, nc)`, which allows the user to define the
  numbers of rows (`nr`) and columns (`nc`) in the device (the default
  uses `n2mfrow(length(id))` if `length(id) <= 12`, and
  `mfrow = c(3, 4)` otherwhise).

- ppar:

  A list of arguments that allows the user to modify point display,
  using any argument available to `points`. Default is
  `list(pch = 21, col = "black", bg = "white")`.

- lpar:

  A list of arguments that allows the user to modify line display, using
  any argument available to `lines`. Default is
  [`list()`](https://rdrr.io/r/base/list.html), i.e. an empty list.

- ...:

  Further arguments to be passed to the generic function `plot`.

## Value

No return value, function called for graphical output.

## See also

See
[`plotNAltraj`](https://rdrr.io/pkg/adehabitatLT/man/showNAltraj.html)
for further details on initial function.

## Author

Initial function by Clement Calenge, modified by Mathieu Basille
<mathieu@basille.org>.

## Examples

``` r
data(puechcirc, package = "adehabitatLT")
adehabitatLT::plotNAltraj(puechcirc)

plotNAltraj(puechcirc, by = "id", addlines = FALSE, mfrow = c(1,
    2), ppar = list(pch = 15, cex = 0.5))
```
