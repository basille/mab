#' Recalculates the descriptive parameters of a ltraj
#'
#' Modified version of \code{\link[adehabitatLT]{rec}} that keeps the original
#' \code{row.names}. Also throws an error if the \code{row.names} are different
#' between the ltraj and its infolocs.
#'
#' @param x An object of class \code{ltraj}.
#' @param slsp A character string used for the computation of the turning
#'     angles.
#' @returns An object of class \code{ltraj}.
#' @seealso See \code{\link[adehabitatLT]{rec}} for further details on the
#'     function and all available arguments.
#' @author Initial function by Clement Calenge, modified by Mathieu Basille
#'     \email{mathieu@@basille.org}
#' @export
#' @examples
#' data(puechcirc, package = "adehabitatLT")
#' (bli <- adehabitatLT::rec(puechcirc))
#' (bla <- rec(puechcirc))
#' head(puechcirc[[2]])
#' head(bli[[2]])
#' head(bla[[2]])
rec <- function (x, slsp = c("remove", "missing"))
{
    if (!inherits(x, "ltraj"))
        stop("x should be of class \"ltraj\"")
    lif <- infolocs(x)
    p4s <- .checkp4(x)
    if (!is.null(lif)) {
        ## Simply stop if row.names are different between ltraj and its
        ## infolocs
        for (i in 1:length(x)) {
        ##     if (!all(row.names(x[[i]]) %in% row.names(lif[[i]]))) {
        ##         x[[i]] <- x[[i]][row.names(x[[i]]) %in%
        ##           row.names(lif[[i]]), drop = FALSE]
        ##         attr(x[[i]], "infolocs") <- lif[[i]]
        ##     }
        ##     if (!all(row.names(lif[[i]]) %in% row.names(x[[i]]))) {
        ##         lif[[i]] <- lif[[i]][row.names(lif[[i]]) %in%
        ##           row.names(x[[i]]), drop = FALSE]
        ##         attr(x[[i]], "infolocs") <- lif[[i]]
        ##     }
	if (!all(row.names(lif[[i]]) == row.names(x[[i]])))
             stop("The infolocs component should have the same row.names
as the ltraj object")
        }
    }
    slsp <- match.arg(slsp)
    if (attr(x, "typeII")) {
        y <- .traj2df(.ltraj2traj(x))
        if (!is.null(lif)) {
            infol <- do.call("rbind", lif)
            al <- as.ltraj(xy = y[, c("x", "y")], date = y$date,
                id = y$id, burst = y$burst, slsp = slsp, typeII = TRUE,
                infolocs = infol, proj4string = p4s)
        }
        else {
            al <- as.ltraj(xy = y[, c("x", "y")], date = y$date,
                id = y$id, burst = y$burst, slsp = slsp, typeII = TRUE,
                infolocs = lif, proj4string = p4s)
        }
        ## Get the row names from the initial ltraj
        for (i in 1:length(al))
            row.names(al[[i]]) <- row.names(x[[i]])
        return(al)
    } else {
        attr(x, "typeII") <- TRUE
        y <- .traj2df(.ltraj2traj(x))
        if (!is.null(infolocs(x))) {
            infol <- do.call("rbind", infolocs(x))
            al <- as.ltraj(xy = y[, c("x", "y")], id = y$id,
                burst = y$burst, slsp = slsp, typeII = FALSE,
                infolocs = infol, proj4string = p4s)
        }
        else {
            al <- as.ltraj(xy = y[, c("x", "y")], id = y$id,
                burst = y$burst, slsp = slsp, typeII = FALSE,
                proj4string = p4s)
        }
        ## Get the row names from the initial ltraj
        for (i in 1:length(al))
            row.names(al[[i]]) <- row.names(x[[i]])
        return(al)
    }
}
