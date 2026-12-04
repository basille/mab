# Removes the missing values in a trajectory

Modified version of
[`na.omit.ltraj`](https://rdrr.io/pkg/adehabitatLT/man/na.omit.ltraj.html)
that can be used to remove missing relocations from a trajectory. Adds
two parameters: 1) `rec` to recompute descriptive parameters on the fly,
and 2) `complete.steps` to keep only complete steps (i.e. made of 3
consecutive points).

## Usage

``` r
# S3 method for class 'ltraj'
na.omit(object, rec = FALSE, complete.steps = FALSE, ...)
```

## Arguments

- object:

  An object of class `ltraj`.

- rec:

  Logical, whether to recompute descriptive parameters of the trajectory
  after removing NAs. `FALSE` (defaults) thus keeps initial parameters.

- complete.steps:

  Logical, whether to keep only complete steps, i.e. steps characterized
  by start and end points, and turning angle (i.e. relative angle to the
  previous step).

- ...:

  Further arguments not used.

## Value

An object of class `ltraj`, without missing locations or steps.

## Details

`complete.steps = TRUE` specifically removes all lines where any of `x`,
`y`, `dx`, `dy`, `rel.angle` & `dist` is NA, while
`complete.steps = TRUE` (defaults) only checks locations themselves (`x`
& `y`).

## See also

See
[`na.omit.ltraj`](https://rdrr.io/pkg/adehabitatLT/man/na.omit.ltraj.html)
for further details on the initial function.

## Author

Initial function by Clement Calenge, modified by Mathieu Basille
<mathieu@basille.org>.

## Examples

``` r
## Loading the data
data(puechcirc, package = "adehabitatLT")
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

## Removes NAs (and comparison with original function)
na.omit(puechcirc)
#> 
#> *********** List of class ltraj ***********
#> 
#> Type of the traject: Type II (time recorded)
#> * Time zone: Europe/Paris *
#> Regular traject. Time lag between two locs: 600 seconds
#> 
#> Characteristics of the bursts:
#>     id    burst nb.reloc NAs          date.begin            date.end
#> 1 CH93 CH930824       64   0 1993-08-24 17:00:00 1993-08-25 06:10:00
#> 2 CH93 CH930827       52   0 1993-08-27 19:40:00 1993-08-28 06:30:00
#> 3 JE93 JE930827       47   0 1993-08-27 19:20:00 1993-08-28 06:10:00
#> 
adehabitatLT::na.omit.ltraj(puechcirc)
#> 
#> *********** List of class ltraj ***********
#> 
#> Type of the traject: Type II (time recorded)
#> * Time zone: Europe/Paris *
#> Irregular traject. Variable time lag between two locs
#> 
#> Characteristics of the bursts:
#>     id    burst nb.reloc NAs          date.begin            date.end
#> 1 CH93 CH930824       64   0 1993-08-24 17:00:00 1993-08-25 06:10:00
#> 2 CH93 CH930827       52   0 1993-08-27 19:40:00 1993-08-28 06:30:00
#> 3 JE93 JE930827       47   0 1993-08-27 19:20:00 1993-08-28 06:10:00
#> 

## Compare outputs with 'rec = FALSE' or 'rec = TRUE'
head(ld(na.omit(puechcirc, rec = FALSE)))
#>        x       y                date  dx  dy      dist  dt    R2n  abs.angle
#> 1 700151 3158187 1993-08-24 17:00:00  NA  NA        NA 600      0         NA
#> 3 700291 3158404 1993-08-24 17:20:00 -50 -64  81.21576 600  66689 -2.2339993
#> 4 700241 3158340 1993-08-24 17:30:00  40 172 176.58992 600  31509  1.3422997
#> 5 700281 3158512 1993-08-24 17:40:00 -21 -26  33.42155 600 122525 -2.2502101
#> 6 700260 3158486 1993-08-24 17:50:00  36  48  60.00000 600 101282  0.9272952
#> 7 700296 3158534 1993-08-24 18:00:00 -25 -48  54.12024 600 141434 -2.0509714
#>   rel.angle   id    burst
#> 1        NA CH93 CH930824
#> 3        NA CH93 CH930824
#> 4 -2.706886 CH93 CH930824
#> 5  2.690675 CH93 CH930824
#> 6 -3.105680 CH93 CH930824
#> 7 -2.978267 CH93 CH930824
head(ld(na.omit(puechcirc, rec = TRUE)))
#>        x       y                date  dx  dy      dist   dt    R2n  abs.angle
#> 1 700151 3158187 1993-08-24 17:00:00 140 217 258.24213 1200      0  0.9978302
#> 3 700291 3158404 1993-08-24 17:20:00 -50 -64  81.21576  600  66689 -2.2339993
#> 4 700241 3158340 1993-08-24 17:30:00  40 172 176.58992  600  31509  1.3422997
#> 5 700281 3158512 1993-08-24 17:40:00 -21 -26  33.42155  600 122525 -2.2502101
#> 6 700260 3158486 1993-08-24 17:50:00  36  48  60.00000  600 101282  0.9272952
#> 7 700296 3158534 1993-08-24 18:00:00 -25 -48  54.12024  600 141434 -2.0509714
#>   rel.angle   id    burst
#> 1        NA CH93 CH930824
#> 3  3.051356 CH93 CH930824
#> 4 -2.706886 CH93 CH930824
#> 5  2.690675 CH93 CH930824
#> 6 -3.105680 CH93 CH930824
#> 7 -2.978267 CH93 CH930824

## Only keep complete steps
na.omit(puechcirc, complete.steps = TRUE)
#> 
#> *********** List of class ltraj ***********
#> 
#> Type of the traject: Type II (time recorded)
#> * Time zone: Europe/Paris *
#> Regular traject. Time lag between two locs: 600 seconds
#> 
#> Characteristics of the bursts:
#>     id    burst nb.reloc NAs          date.begin            date.end
#> 1 CH93 CH930824       46   0 1993-08-24 17:30:00 1993-08-25 05:00:00
#> 2 CH93 CH930827       34   0 1993-08-27 21:20:00 1993-08-28 05:50:00
#> 3 JE93 JE930827       32   0 1993-08-27 20:00:00 1993-08-28 06:00:00
#> 
```
