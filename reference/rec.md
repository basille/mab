# Recalculates the descriptive parameters of a ltraj

Modified version of
[`rec`](https://rdrr.io/pkg/adehabitatLT/man/as.ltraj.html) that keeps
the original `row.names`. Also throws an error if the `row.names` are
different between the ltraj and its infolocs.

## Usage

``` r
rec(x, slsp = c("remove", "missing"))
```

## Arguments

- x:

  An object of class `ltraj`.

- slsp:

  A character string used for the computation of the turning angles.

## Value

An object of class `ltraj`.

## See also

See [`rec`](https://rdrr.io/pkg/adehabitatLT/man/as.ltraj.html) for
further details on the function and all available arguments.

## Author

Initial function by Clement Calenge, modified by Mathieu Basille
<mathieu@basille.org>

## Examples

``` r
data(puechcirc, package = "adehabitatLT")
(bli <- adehabitatLT::rec(puechcirc))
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
(bla <- rec(puechcirc))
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
head(puechcirc[[2]])
#>        x       y                date dx dy dist  dt   R2n abs.angle rel.angle
#> 2     NA      NA 1993-08-27 19:10:00 NA NA   NA 600    NA        NA        NA
#> 3     NA      NA 1993-08-27 19:20:00 NA NA   NA 600    NA        NA        NA
#> 4     NA      NA 1993-08-27 19:30:00 NA NA   NA 600    NA        NA        NA
#> 5 700354 3158514 1993-08-27 19:40:00 NA NA   NA 600 38034        NA        NA
#> 6     NA      NA 1993-08-27 19:50:00 NA NA   NA 600    NA        NA        NA
#> 7     NA      NA 1993-08-27 20:00:00 NA NA   NA 600    NA        NA        NA
head(bli[[2]])
#>         x       y                date dx dy dist  dt R2n abs.angle rel.angle
#> 81     NA      NA 1993-08-27 19:10:00 NA NA   NA 600  NA        NA        NA
#> 82     NA      NA 1993-08-27 19:20:00 NA NA   NA 600  NA        NA        NA
#> 83     NA      NA 1993-08-27 19:30:00 NA NA   NA 600  NA        NA        NA
#> 84 700354 3158514 1993-08-27 19:40:00 NA NA   NA 600  NA        NA        NA
#> 85     NA      NA 1993-08-27 19:50:00 NA NA   NA 600  NA        NA        NA
#> 86     NA      NA 1993-08-27 20:00:00 NA NA   NA 600  NA        NA        NA
head(bla[[2]])
#>        x       y                date dx dy dist  dt R2n abs.angle rel.angle
#> 2     NA      NA 1993-08-27 19:10:00 NA NA   NA 600  NA        NA        NA
#> 3     NA      NA 1993-08-27 19:20:00 NA NA   NA 600  NA        NA        NA
#> 4     NA      NA 1993-08-27 19:30:00 NA NA   NA 600  NA        NA        NA
#> 5 700354 3158514 1993-08-27 19:40:00 NA NA   NA 600  NA        NA        NA
#> 6     NA      NA 1993-08-27 19:50:00 NA NA   NA 600  NA        NA        NA
#> 7     NA      NA 1993-08-27 20:00:00 NA NA   NA 600  NA        NA        NA
```
