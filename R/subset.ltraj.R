#' Subset a trajectory based on associated data
#'
#' Subset a \code{ltraj} based on a condition over the descriptive parameters of
#' the ltraj or its infolocs.
#'
#' @param x An object of class \code{ltraj}.
#' @param subset Logical expression indicating elements or rows to keep: missing
#'     values are taken as false.
#' @param rec Logical, whether to recompute the ltraj parameters or not
#'     (defaults to \code{FALSE}).
#' @param ... Further arguments to be passed to or from other methods.
#' @return A subset of the initial trajectory, as an object of class
#'     \code{ltraj}.
#' @seealso See \code{\link[adehabitatLT]{which.ltraj}} to identify the
#'     relocations fullfilling a condition.
#' @author Mathieu Basille \email{mathieu@@basille.org}
#' @export
#' @examples
#' ## Load puechcirc data and add some infolocs:
#' data(puechcirc, package = "adehabitatLT")
#' set.seed(42)
#' info <- list(
#'     data.frame(A = rnorm(80), B = runif(80), C = rpois(80, 1)),
#'     data.frame(A = rnorm(69, 10), B = runif(69, 10, 11), C = rpois(69, 2)),
#'     data.frame(A = rnorm(66, -10), B = runif(66, -10, -9), C = rpois(66, 3)))
#' ## Watch the row names:
#' info <- mapply(function(x, y) {
#'     row.names(x) <- row.names(y)
#'     return(x)
#' }, info, puechcirc, SIMPLIFY = FALSE)
#' infolocs(puechcirc) <- info
#'
#' ## Check the data:
#' puechcirc
#'
#' ## Subset on trajectory parameters:
#' which.ltraj(puechcirc, "dist > 400")
#' subset(puechcirc, dist > 400)
#'
#' ## Subset on trajectory infolocs:
#' which.ltraj(puechcirc, "C == 4")
#' subset(puechcirc, C == 4, rec = TRUE)
subset.ltraj <- function (x, subset, rec = FALSE, ...)
{
    ## Check that x is a ltraj
    if (!inherits(x, "ltraj"))
        stop("x should be of class \"ltraj\"")
    ## If no 'subset', returns the ltraj
    if (missing(subset))
        return(x)
    ## Converts to a data.frame
    x <- ld(x)
    ## Code from subset.data.frame
    r <- if (missing(subset))
        rep_len(TRUE, nrow(x))
    else {
        e <- substitute(subset)
        r <- eval(e, x, parent.frame())
        if (!is.logical(r))
            stop("'subset' must be logical")
        r & !is.na(r)
    }
    ## Subset the data frame, drop levels that are now absent
    x <- droplevels(x[r, ])
    ## Return the subsetted ltraj, recomputed or not (or NULL if no relocations
    ## left)
    if (nrow(x) == 0)
    {
        NULL
    } else dl(x, strict = rec)
}
