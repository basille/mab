# Place Missing Values in Objects of Class `ltraj`

Modification of
[`setNA`](https://rdrr.io/pkg/adehabitatLT/man/setNA.html) that does not
allow a numeric for `date.ref` anymore. In addition, a warning is issued
if the length of `date.ref` is not 1 or the length of the `ltraj`
object. See [`setNA`](https://rdrr.io/pkg/adehabitatLT/man/setNA.html)
for further details on the function and all available arguments.

## Usage

``` r
setNA(
  ltraj,
  date.ref,
  dt,
  tol = dt/10,
  units = c("sec", "min", "hour", "day"),
  ...
)
```

## Arguments

- ltraj:

  An object of class `ltraj`.

- date.ref:

  An object of class `POSIXt`.

- dt:

  The time lag between relocations.

- tol:

  The tolerance, which measures the imprecision in the timing of data
  collection.

- units:

  A character string indicating the time units for `dt` and `tol`.

- ...:

  Additional arguments to be passed to the function `rec`.

## Value

An object of class `ltraj`.

## See also

See [`setNA`](https://rdrr.io/pkg/adehabitatLT/man/setNA.html) for
further details on the initial function.

## Author

Initial function by Clement Calenge, modified by Mathieu Basille
<mathieu@basille.org>

## Examples

``` r
data(porpoise, package = "adehabitatLT")
foc <- porpoise[1]

## The list foc does not contain any missing value:
foc
#> 
#> *********** List of class ltraj ***********
#> 
#> Type of the traject: Type II (time recorded)
#> * Time zone: UTC *
#> Regular traject. Time lag between two locs: 86400 seconds
#> 
#> Characteristics of the bursts:
#>    id burst nb.reloc NAs          date.begin            date.end
#> 1 GUS   GUS       64   0 2004-01-20 11:00:00 2004-03-23 11:00:00
#> 
plotNAltraj(foc, addlines = FALSE, ppar = list(pch = 15))


## We remove the second to tenth relocation
foc[[1]] <- foc[[1]][-c(2:10),]
foc <- rec(foc)

## The missing values are not visible:
foc
#> 
#> *********** List of class ltraj ***********
#> 
#> Type of the traject: Type II (time recorded)
#> * Time zone: UTC *
#> Irregular traject. Variable time lag between two locs
#> 
#> Characteristics of the bursts:
#>    id burst nb.reloc NAs          date.begin            date.end
#> 1 GUS   GUS       55   0 2004-01-20 11:00:00 2004-03-23 11:00:00
#> 
plotNAltraj(foc, addlines = FALSE, ppar = list(pch = 15))


## The porpoise is located once a day.
## We use the first relocation as the reference date
foc2 <- setNA(foc, foc[[1]]$date[1], 24*3600)

## Missing values are now present
foc2
#> 
#> *********** List of class ltraj ***********
#> 
#> Type of the traject: Type II (time recorded)
#> * Time zone: UTC *
#> Regular traject. Time lag between two locs: 86400 seconds
#> 
#> Characteristics of the bursts:
#>    id burst nb.reloc NAs          date.begin            date.end
#> 1 GUS   GUS       64   9 2004-01-20 11:00:00 2004-03-23 11:00:00
#> 
plotNAltraj(foc2, addlines = FALSE, ppar = list(pch = 15))
```
