# Subset a trajectory by frequency of relocations or bursts

Subset only bursts that satisfy a condition, either on the number of
relocations per burst (counting NAs or not) or the number of bursts per
individual.

## Usage

``` r
# S3 method for class 'ltraj'
nsubset(
  x,
  n,
  by = c("loc", "burst"),
  comp = c(">=", ">", "==", "<", "<="),
  na.rm = TRUE,
  ...
)

nsubset(x, ...)
```

## Arguments

- x:

  An object of class `ltraj`.

- n:

  An integer; either a single value or the same number of values than
  returned by `length(x)`.

- by:

  Either `"loc"` or `"burst"`.

- comp:

  The sign of the inequality, one of `">="` (default), `">"`, `"=="`,
  `"<"` or `"<="`.

- na.rm:

  Logical; whether NAs should be counted (default) or not (in which
  case, they will be counted as any relocation).

- ...:

  Further arguments passed to or from other methods.

## Value

A subset of the initial trajectory, as an object of class `ltraj`.

## Author

Mathieu Basille <mathieu@basille.org>

## Examples

``` r
## Load ltraj data from adehabitatLT:
data(puechcirc, package = "adehabitatLT")
## Check the number of relocations and NAs:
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
sapply(puechcirc, nrow) # Total relocations, including NAs
#> [1] 80 69 66
sapply(puechcirc, function(i) sum(is.na(i[, 1]))) # Total NAs
#> [1] 16 17 19
sapply(puechcirc, nrow) - sapply(puechcirc, function(i)
    sum(is.na(i[, 1]))) # True relocations (non-NAs)
#> [1] 64 52 47

## Keep only bursts with at least 60 true relocations:
nsubset(puechcirc, n = 60)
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
#> 
## If the threshold is raised to 70, returns NULL:
nsubset(puechcirc, n = 70)
#> NULL
## That's because there are no burst with at least 70 true relocations. We can
## use `na.rm` argument if we want to work on total number of relocations,
## including NAs:
nsubset(puechcirc, n = 70, na.rm = FALSE)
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
#> 

## n can also be a specific number for each burst:
nsubset(puechcirc, n = c(60, 60, 40))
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
#> 2 JE93 JE930827       66  19 1993-08-27 19:20:00 1993-08-28 06:10:00
#> 

## Keep only individuals with exactly 2 bursts:
nsubset(puechcirc, n = 2, by = "burst", comp = "==")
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
#> 
```
