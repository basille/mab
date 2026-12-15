# Draw random steps from trajectories

Draw random steps from an object of class `ltraj` using empirical
distributions of step lengths and turning angles.

## Usage

``` r
rdSteps(
  x,
  n.steps = 10,
  rand.dis = NULL,
  only.others = FALSE,
  simult = FALSE,
  dist.max = Inf,
  strata = NULL,
  mask = NULL,
  seed = NULL
)
```

## Arguments

- x:

  An object of class `ltraj`.

- n.steps:

  The number of random steps to draw for each observed step (defaults to
  10).

- rand.dis:

  The random distributions for step lengths and turning angles to use.
  If `NULL` (default), it uses `x` as a basis; otherwise, another
  `ltraj` object can be provided, or a data.frame with columns `"dist"`,
  `"rel.angle"` and `"id"`.

- only.others:

  Logical, draws step lengths and turning angles from all other
  individuals, excluding the current one.

- simult:

  Logical, whether to draw step lengths and turning angles
  simultaneously, i.e. both measurements come from a single observed
  step, instead of being drawn independently.

- dist.max:

  Only draw step lengths and turning angles using steps shorter than
  this threshold. Default is `Inf`, i.e. all steps are kept.

- strata:

  Character. How to name the stratas. In all cases, a new column
  `strata` is created. If `NULL`, a series of integer from 1 to the
  total number of steps (on every individuals) is used; if
  `"row.names"`, the row names are used; otherwise the column provided
  is used.

- mask:

  A `SpatialPolygons` used to redraw steps that end outside of the
  polygon. Use with caution: there is absolutely no guarantee that the
  function is not caught in an endless loop (warnings are issued if
  there are long or very long loops). Note that it is assumed that steps
  are in the same projection as the mask (if it is not the case, project
  the mask first using
  [`spTransform`](https://edzer.github.io/sp/reference/spTransform.html)).

- seed:

  A single value, interpreted as an integer, or `NULL` (defaults).
  Setting a specific seed allows for reproducible analyses (see
  examples), otherwise new random step lengths and turning angles are
  sampled at each call.

## Value

A data frame, with new columns `case` (1 for observed steps and 0 for
random steps) and `strata` (a unique value for each set of paired
observed and random steps).

## Details

Note that 1) only complete steps are kept (i.e. steps characterized by
start and end points, and turning angle (i.e. relative angle to the
previous step); and 2) the information stored in `infolocs` is
transfered to all random steps within a strata (i.e. it assumes it is
the same for all steps within a strata).

## Author

Mathieu Basille <mathieu@basille.org>

## Examples

``` r
## Load the data
data(puechcirc, package = "adehabitatLT")

## Simple example to check the distributions of step lengths and turning
## angles
bla <- rdSteps(puechcirc)
boxplot(bla$rel.angle ~ bla$case)

boxplot(bla$dist ~ bla$case)


## Reproducibility and alternative random distributions

## 1) Default: using the same ltraj for the random distributions:
bla <- rdSteps(puechcirc, seed = 42)

## 2) Explicitly use the same ltraj for the random distributions:
bli <- rdSteps(puechcirc, rand.dis = puechcirc, seed = 42)

## Check that 2) is the same as 1)
all.equal(bla, bli)
#> [1] TRUE

## 3) Use specific distributions in a data.frame (here we select from the same
## steps as the initial trajectory, for comparison):
rand <- subset(ld(puechcirc), !(is.na(x) | is.na(dx) | is.na(rel.angle)) &
    dist <= Inf, select = c("dist", "rel.angle", "id"))
blo <- rdSteps(puechcirc, rand.dis = rand, seed = 42)

## Check that 3) is the same as 1)
all.equal(bla, blo)
#> [1] TRUE
```
