#' Removes the missing values in a trajectory
#'
#' Modified version of \code{\link[adehabitatLT]{na.omit.ltraj}} that can be
#' used to remove missing relocations from a trajectory. Adds two parameters: 1)
#' \code{rec} to recompute descriptive parameters on the fly, and 2)
#' \code{complete.steps} to keep only complete steps (i.e. made of 3 consecutive
#' points).
#'
#' \code{complete.steps = TRUE} specifically removes all lines where any of
#' \code{x}, \code{y}, \code{dx}, \code{dy}, \code{rel.angle} & \code{dist} is
#' NA, while \code{complete.steps = TRUE} (defaults) only checks locations
#' themselves (\code{x} & \code{y}).
#'
#' @param object An object of class \code{ltraj}.
#' @param rec Logical, whether to recompute descriptive parameters of the
#'     trajectory after removing NAs. \code{FALSE} (defaults) thus keeps initial
#'     parameters.
#' @param complete.steps Logical, whether to keep only complete steps,
#'     i.e. steps characterized by start and end points, and turning angle
#'     (i.e. relative angle to the previous step).
#' @param ... Further arguments not used.
#' @returns An object of class \code{ltraj}, without missing locations or steps.
#' @seealso See \code{\link[adehabitatLT]{na.omit.ltraj}} for further details on
#'     the initial function.
#' @author Initial function by Clement Calenge, modified by Mathieu Basille
#'     \email{mathieu@@basille.org}.
#' @exportS3Method stats::na.omit
#' @method na.omit ltraj
#' @name na.omit.ltraj
#' @examples
#' ## Loading the data
#' data(puechcirc, package = "adehabitatLT")
#' puechcirc
#'
#' ## Removes NAs (and comparison with original function)
#' na.omit(puechcirc)
#' adehabitatLT::na.omit.ltraj(puechcirc)
#'
#' ## Compare outputs with 'rec = FALSE' or 'rec = TRUE'
#' head(ld(na.omit(puechcirc, rec = FALSE)))
#' head(ld(na.omit(puechcirc, rec = TRUE)))
#'
#' ## Only keep complete steps
#' na.omit(puechcirc, complete.steps = TRUE)
na.omit.ltraj <- function(object, rec = FALSE, complete.steps = FALSE,
    ...)
{
    ## Check ltraj
    if (!inherits(object, "ltraj"))
        stop("object should be an object of class ltraj")
    ## Get typeII attribute
    typeII <- attr(object, "typeII")
    ## Get the position of non NAs (based on x + dx + rel.angle if
    ## 'complete.steps = TRUE')
    if (complete.steps)
        non_nas <- lapply(object, function(i) !(is.na(i$x) | is.na(i$y) |
            is.na(i$dx) | is.na(i$dy) | is.na(i$rel.angle) | is.na(i$dist)))
    else non_nas <- lapply(object, function(i) !(is.na(i$x) | is.na(i$y)))
    ## Get infolocs from the ltraj
    info <- infolocs(object)
    if (!is.null(info)) {
        ## Remove infolocs from the ltraj
        object <- removeinfo(object)
        ## If there is infolocs, remove corresponding lines with NAs in the
        ## trajectory
        info <- mapply(function(x, y) {
            x[y, , drop = FALSE]
        }, info, non_nas, SIMPLIFY = FALSE)
    }
    ## Remove NAs from the ltraj
    object <- mapply(function(x, y) {
        x[y, , drop = FALSE]
    }, object, non_nas, SIMPLIFY = FALSE)
    ## Set back class and ltraj attributes
    class(object) <- c("ltraj", "list")
    attr(object, "typeII") <- typeII
    attr(object, "regular") <- is.regular(object)
    ## Recompute ltraj parameters
    if (rec)
        object <- rec(object)
    ## Associate infolocs without NAs
    if (!is.null(info))
        infolocs(object) <- info
    return(object)
}
