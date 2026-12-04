# Interactive Display of Objects of Class `ltraj`

Modified version of
[`trajdyn`](https://rdrr.io/pkg/adehabitatLT/man/trajdyn.html), which
allows to 1) increment by `by` points/steps, 2) only display `k`
previous points/steps, 3) show the current step as a vector, 4) to
modify point and line display, 5) show the current burst/loc/(infolocs)
and 6) to update interactively a new or existing variable in `infolocs`.

## Usage

``` r
trajdyn(
  x,
  burst = attr(x[[1]], "burst"),
  na.rm = TRUE,
  hscale = 1,
  vscale = 1,
  addvec = 1,
  by = 1,
  only = Inf,
  recycle = TRUE,
  ppar = list(pch = 16),
  lpar = list(lwd = 2),
  nvar = NULL,
  display = c("guess", "windows", "tk"),
  ...
)
```

## Arguments

- x:

  An object of class `ltraj`.

- burst:

  A character string indicating the burst identity to explore.

- na.rm:

  Logical, whether to remove missing locations.

- hscale:

  Passed to tkrplot.

- vscale:

  Passed to tkrplot.

- addvec:

  Numeric, whether to hihglight the current location (1, default), the
  current step (2) or nothing (0).

- by:

  The number of previous points/steps to increment at each step. Default
  is an increment of 1 point/step.

- only:

  The number of previous points/steps to display. Default is `Inf`, i.e.
  all points/steps.

- recycle:

  Logical. Whether the trajectory should be recycled at the end of the
  display.

- ppar:

  A list of arguments that allows the user to modify point display,
  using any argument available to `points`. Default is `list(pch = 16)`.
  See Details.

- lpar:

  A list of arguments that allows the user to modify line display, using
  any argument available to `lines`. Default is `list(lwd = 2)`. See
  Details.

- nvar:

  A character string giving the name of a variable.

- display:

  Type of display. The default `guess` uses a windows graphics device if
  `getOption('device')=='windows'`, otherwise it uses tk (requiring the
  `tkrplot` package).

- ...:

  Additional arguments to be passed to the function `plot.ltraj`.

## Value

If a `nvar` is provided, return the original ltraj with updated values
in `infolocs(nvar)`. Otherwise, no return value, function called for
graphical output.

## Details

`y` selects the number of previous points/steps to increment at each
step. It defaults to `1`, i.e. an increment of 1 point/step. Choosing
anything different than a positive number sets it back to `1`.

`k` selects the number of previous points/steps to display. It defaults
to `Inf`, i.e. all points/steps. Choosing anything different than a
positive number sets it back to `Inf`.

`v` shows (or removes) the current step as a vector. Note that the
vector connects the current location to the next available location
(even if there are NAs in the data set).

`s` shows the current buffer and localisation numbers, together with the
associated infolocs (if it exists). If a `nvar` is requested, only this
variable is shown.

The argument `nvar` allows to work on a given variable: if a variable of
that name already exists in `infolocs(x)`, the values of the variable
are retrieved from there; otherwise, a variable filled with NAs is used.
If a `nvar` is requested, `d` "deletes" the value and resets it to `NA`;
every other letter not in use in any option is saved in `nvar`. The
letters available are: "c", "e", "f", "h", "j", "m", "t", "u", "w", "x".

On a QWERTY keyboard:

    we t u
      f hj
     xcm

On a AZERTY keyboard:

     e t u
      f hj m
    wxc

It is possible to use point and line parameters globally for every
trajectory displayed. In this case, `ppar` and `lpar` need just be a
list of graphical parameters, such as
`list(pch = 21, col = "black", bg = "white")`. It is also possible to
use parameters for single steps, using as graphical parameter a list of
vectors of length equal to each trajectory. Such information can be
based on `infolocs`, see Example.

## See also

See [`trajdyn`](https://rdrr.io/pkg/adehabitatLT/man/trajdyn.html) for
further details on initial function.

## Author

Initial function by Clement Calenge, modified by Mathieu Basille
<mathieu@basille.org>.

## Examples

``` r
if(interactive()){
data(puechcirc, package = "adehabitatLT")

## Use of `by` and `only` to select the previous k points/steps:
trajdyn(puechcirc, by = 10, only = 20)

## Use of `ppar` and `lpar` globally:
trajdyn(puechcirc, ppar = list(col = "red"), lpar = list(col = "blue"))

## Create some random `infolocs`:
info <- list(data.frame(col = sample(c("red", "grey"),
         80, rep = TRUE), stringsAsFactors = FALSE),
     data.frame(col = sample(c("blue", "darkred"),
         69, rep = TRUE), stringsAsFactors = FALSE),
     data.frame(col = sample(c("darkgreen", "purple"),
         66, rep = TRUE), stringsAsFactors = FALSE))
## Watch the row names:
info <- mapply(function(x, y) {
    row.names(x) <- row.names(y)
    return(x)
}, info, puechcirc, SIMPLIFY = FALSE)
infolocs(puechcirc) <- info

## Use the infolocs to color points and steps:
trajdyn(puechcirc, by = 1, only = 20, ppar = list(pch = 19,
    col = infolocs(puechcirc, "col", simplify = TRUE)),
    lpar = list(col = infolocs(puechcirc, "col", simplify = TRUE)))

## The same without removing the missing locations:
trajdyn(puechcirc, by = 1, only = 20, ppar = list(pch = 19,
    col = infolocs(puechcirc, "col", simplify = TRUE)),
    lpar = list(col = infolocs(puechcirc, "col", simplify = TRUE)),
    na.rm = FALSE)

## Use of `nvar` to dynamically fill in new data:
(newtraj <- trajdyn(puechcirc, nvar = "Var"))
}
```
