# Subset a trajectory based on associated data

Subset a `ltraj` based on a condition over the descriptive parameters of
the ltraj or its infolocs.

## Usage

``` r
# S3 method for class 'ltraj'
subset(x, subset, rec = FALSE, ...)
```

## Arguments

- x:

  An object of class `ltraj`.

- subset:

  Logical expression indicating elements or rows to keep: missing values
  are taken as false.

- rec:

  Logical, whether to recompute the ltraj parameters or not (defaults to
  `FALSE`).

- ...:

  Further arguments to be passed to or from other methods.

## Value

A subset of the initial trajectory, as an object of class `ltraj`.

## See also

See
[`which.ltraj`](https://rdrr.io/pkg/adehabitatLT/man/which.ltraj.html)
to identify the relocations fullfilling a condition.

## Author

Mathieu Basille <mathieu@basille.org>

## Examples

``` r
## Load puechcirc data and add some infolocs:
data(puechcirc, package = "adehabitatLT")
set.seed(42)
info <- list(
    data.frame(A = rnorm(80), B = runif(80), C = rpois(80, 1)),
    data.frame(A = rnorm(69, 10), B = runif(69, 10, 11), C = rpois(69, 2)),
    data.frame(A = rnorm(66, -10), B = runif(66, -10, -9), C = rpois(66, 3)))
## Watch the row names:
info <- mapply(function(x, y) {
    row.names(x) <- row.names(y)
    return(x)
}, info, puechcirc, SIMPLIFY = FALSE)
infolocs(puechcirc) <- info

## Check the data:
puechcirc
#> 
#> *********** List of class ltraj ***********
#> 
#> Type of the traject: Type II (time recorded)
#> * Time zone: Europe/Paris *
#> Regular traject. Time lag between two locs: 600 seconds
#> 
#> Characteristics of the bursts:
#>     id    burst nb.reloc NAs          date.begin            date.end
#> 1 CH93 CH930824       80  16 1993-08-24 17:00:00 1993-08-25 06:10:00
#> 2 CH93 CH930827       69  17 1993-08-27 19:10:00 1993-08-28 06:30:00
#> 3 JE93 JE930827       66  19 1993-08-27 19:20:00 1993-08-28 06:10:00
#> 
#> 
#>  infolocs provided. The following variables are available:
#> [1] "A" "B" "C"

## Subset on trajectory parameters:
which.ltraj(puechcirc, "dist > 400")
#>     id    burst results
#> 1 CH93 CH930824      35
#> 2 CH93 CH930824      44
#> 3 CH93 CH930824      70
#> 4 CH93 CH930824      71
#> 5 CH93 CH930824      72
#> 6 CH93 CH930827      64
#> 7 JE93 JE930827      52
subset(puechcirc, dist > 400)
#> Warning: Parameters of the trajectory are not recomputed.
#> 
#> *********** List of class ltraj ***********
#> 
#> Type of the traject: Type II (time recorded)
#> * Time zone: Europe/Paris *
#> Regular traject. Time lag between two locs: 600 seconds
#> 
#> Characteristics of the bursts:
#>     id    burst nb.reloc NAs          date.begin            date.end
#> 1 CH93 CH930824        5   0 1993-08-24 22:40:00 1993-08-25 04:50:00
#> 2 CH93 CH930827        1   0 1993-08-28 05:40:00 1993-08-28 05:40:00
#> 3 JE93 JE930827        1   0 1993-08-28 03:50:00 1993-08-28 03:50:00
#> 
#> 
#>  infolocs provided. The following variables are available:
#> [1] "A" "B" "C"

## Subset on trajectory infolocs:
which.ltraj(puechcirc, "C == 4")
#>      id    burst results
#> 1  CH93 CH930824      44
#> 2  CH93 CH930824      80
#> 3  CH93 CH930827       1
#> 4  CH93 CH930827      24
#> 5  CH93 CH930827      30
#> 6  CH93 CH930827      32
#> 7  CH93 CH930827      55
#> 8  JE93 JE930827      21
#> 9  JE93 JE930827      44
#> 10 JE93 JE930827      47
#> 11 JE93 JE930827      48
#> 12 JE93 JE930827      55
#> 13 JE93 JE930827      58
#> 14 JE93 JE930827      61
subset(puechcirc, C == 4, rec = TRUE)
#> 
#> *********** List of class ltraj ***********
#> 
#> Type of the traject: Type II (time recorded)
#> * Time zone: Europe/Paris *
#> Irregular traject. Variable time lag between two locs
#> 
#> Characteristics of the bursts:
#>     id    burst nb.reloc NAs          date.begin            date.end
#> 1 CH93 CH930824        2   0 1993-08-25 00:10:00 1993-08-25 06:10:00
#> 2 CH93 CH930827        5   2 1993-08-27 19:10:00 1993-08-28 04:10:00
#> 3 JE93 JE930827        7   2 1993-08-27 22:40:00 1993-08-28 05:20:00
#> 
#> 
#>  infolocs provided. The following variables are available:
#> [1] "A" "B" "C"
```
