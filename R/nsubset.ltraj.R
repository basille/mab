#' Subset a trajectory by frequency of relocations or bursts
#'
#' Subset only bursts that satisfy a condition, either on the number of
#' relocations per burst (counting NAs or not) or the number of bursts per
#' individual.
#'
#' @param x An object of class \code{ltraj}.
#' @param n An integer; either a single value or the same number of values than
#'     returned by \code{length(x)}.
#' @param by Either \code{"loc"} or \code{"burst"}.
#' @param comp The sign of the inequality, one of \code{">="} (default),
#'     \code{">"}, \code{"=="}, \code{"<"} or \code{"<="}.
#' @param na.rm Logical; whether NAs should be counted (default) or not (in
#'     which case, they will be counted as any relocation).
#' @param ... Further arguments passed to or from other methods.
#' @return A subset of the initial trajectory, as an object of class
#'     \code{ltraj}.
#' @author Mathieu Basille \email{mathieu@@basille.org}
#' @export
#' @examples
#' ## Load ltraj data from adehabitatLT:
#' data(puechcirc, package = "adehabitatLT")
#' ## Check the number of relocations and NAs:
#' puechcirc
#' sapply(puechcirc, nrow) # Total relocations, including NAs
#' sapply(puechcirc, function(i) sum(is.na(i[, 1]))) # Total NAs
#' sapply(puechcirc, nrow) - sapply(puechcirc, function(i)
#'     sum(is.na(i[, 1]))) # True relocations (non-NAs)
#'
#' ## Keep only bursts with at least 60 true relocations:
#' nsubset(puechcirc, n = 60)
#' ## If the threshold is raised to 70, returns NULL:
#' nsubset(puechcirc, n = 70)
#' ## That's because there are no burst with at least 70 true relocations. We can
#' ## use `na.rm` argument if we want to work on total number of relocations,
#' ## including NAs:
#' nsubset(puechcirc, n = 70, na.rm = FALSE)
#'
#' ## n can also be a specific number for each burst:
#' nsubset(puechcirc, n = c(60, 60, 40))
#'
#' ## Keep only individuals with exactly 2 bursts:
#' nsubset(puechcirc, n = 2, by = "burst", comp = "==")
nsubset.ltraj <- function(x, n, by = c("loc", "burst"),
    comp = c(">=", ">", "==", "<", "<="), na.rm = TRUE, ...)
{
    ## Check that x is a ltraj
    if (!inherits(x, "ltraj"))
        stop("x should be an object of class ltraj.")
    ## Check that n is either a single value or the same number of values than
    ## returned by length(x)
    if (!(length(n) == 1 | length(n) == length(x)))
        stop("n should either be a single value, or the same number of values than returned by 'length(x)'")
    ## Check that n only contains positive integers
    if (!all(abs(n - round(n)) < .Machine$double.eps^0.5) | any(n <= 0))
        stop("n should only contain positive integers.")
    ## Match 'by' and 'comp' arguments
    by <- match.arg(by)
    comp <- match.arg(comp)
    ## by 'burst'
    if (by == "burst") {
        ## Frequency of each id
        tx <- table(id(x))
        ## Does each freq validate the comparison?
        comp <- sapply(paste(tx, comp, n), function(t) eval(parse(text = t)))
        ## If all FALSE, return NULL
        if (any(comp == TRUE))
        {
            tx <- names(tx)[comp]
            x[id(x) %in% tx]
        } else NULL
    }
    ## by 'loc'
    else if (by == "loc") {
        ## Frequency of locs for each burst
        nx <- sapply(x, nrow)
        ## 'na.rm == TRUE' compares the number of non-NAs
        if (na.rm == TRUE)
            nx <- nx - sapply(x, function(i) sum(is.na(i[, 1])))
        ## Does each freq validate the comparison?
        comp <- sapply(paste(nx, comp, n), function(t) eval(parse(text = t)))
        ## If all FALSE, return NULL
        if (any(comp == TRUE))
        {
            x[comp]
        } else NULL
    }
}

#' @rdname nsubset.ltraj
#' @export
nsubset <- function(x, ...) {
    UseMethod("nsubset")
}
