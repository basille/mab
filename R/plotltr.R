#' Changes in Traject Parameters Over Time
#'
#' Modification of \code{\link[adehabitatLT]{plotltr}} with four new arguments
#' to allow a better control by the user (note that arguments \code{pch} and
#' \code{cex} have been removed and are now used in \code{ppar}).
#'
#' Also corrects a bug if the burst contains \code{infolocs}, in which case
#' other attributes (notably \code{burst} and \code{id}) were lost.
#'
#' @param x An object of class \code{ltraj}.
#' @param which A character string giving any syntactically correct R expression
#'     implying the descriptive elements in \code{x} or the variables in the
#'     optional attribute \code{infolocs}.
#' @param by Character, replaces \code{perani}. Either \code{"burst"} (identical
#'     to \code{perani = FALSE}) or \code{"id"} (identical to \code{perani =
#'     TRUE}).
#' @param mfrow A vector of the form \code{c(nr, nc)}, which allows the user to
#'     define the numbers of rows (\code{nr}) and columns (\code{nc}) in the
#'     device (the default uses \code{n2mfrow(length(id))} if \code{length(id)
#'     <= 12}, and \code{mfrow = c(3, 4)} otherwhise).
#' @param addlines Logical.  Indicates whether lines should be added to the
#'     plot.
#' @param lpar A list of arguments that allows the user to modify line display,
#'     using any argument available to \code{lines}. Default is \code{list()},
#'     i.e. an empty list.
#' @param addpoints Logical.  Indicates whether points should be added to the
#'     plot.
#' @param ppar A list of arguments that allows the user to modify point display,
#'     using any argument available to \code{points}. Default is \code{list(pch
#'     = 21, col = "black", bg = "white")}.
#' @param ... Additional parameters to be passed to the generic function
#'     \code{plot}.
#' @returns No return value, function called for graphical output.
#' @seealso See \code{\link[adehabitatLT]{plotltr}} for further details on the
#'     initial function.
#' @author Initial function by Clement Calenge, modified by Mathieu Basille
#'     \email{mathieu@@basille.org}
#' @export
#' @importFrom grDevices n2mfrow
#' @importFrom graphics lines par points
#' @examples
#' data(puechcirc, package = "adehabitatLT")
#'
#' adehabitatLT::plotltr(puechcirc, "cos(rel.angle)")
#' plotltr(puechcirc, "cos(rel.angle)")
#' plotltr(puechcirc, "cos(rel.angle)", ppar = list(pch = 2, cex = 2),
#'     lpar = list(lty = 2, lwd = 2), mfrow = c(2, 2))
#'
#' adehabitatLT::plotltr(puechcirc, "dist")
#' plotltr(puechcirc, "dist")
#' plotltr(puechcirc, "dist", ppar = list(pch = 3, col = "blue"),
#'     lpar = list(lty = 3, col = "red"), by = "id")
#'
#' adehabitatLT::plotltr(puechcirc, "dx")
#' plotltr(puechcirc, "dx")
#' plotltr(puechcirc, "dx", ppar = list(col = rep(1:8, each = 6)),
#'     addlines = FALSE)
plotltr <- function(x, which = "dist", by = c("burst", "id"), mfrow,
    addlines = TRUE, lpar = list(), addpoints =  TRUE, ppar =
        list(pch = 16, cex = 0.7), ...)
{
    if (!inherits(x, "ltraj"))
        stop("x should be of class ltraj")
    ## Match the 'by' argument
    by <- match.arg(by)
    ## Check that one of addlines/addpoints is TRUE
    if (isFALSE(addlines) & isFALSE(addpoints))
        stop("One of 'addlines' or 'addpoints' must be TRUE.")
    ## End of modification
    ## Allows user interaction with  'perani' and 'mfrow'
    ## opar <- par(mfrow = n2mfrow(length(x)))
    ## Use of 'by' instead of 'perani'
    if (by == "id") {
        x <- bindltraj(x)
    }
    if(missing(mfrow)) {
        if(length(x) > 12)
            mfrow = c(3, 4)
        else
            mfrow = n2mfrow(length(x))
    }
    if(length(x) > prod(mfrow))
        opar <- par(mfrow = mfrow, ask = TRUE)
    else
        opar <- par(mfrow = mfrow)
    ## End of modification
    on.exit(par(opar))
    toto <- lapply(x, function(i) {
        ## Keep 'id' and 'burst' attributes
        ## if (!is.null(attr(i, "infolocs")))
        ##     i <- cbind(i, attr(i, "infolocs"))
        if (!is.null(attr(i, "infolocs"))) {
            id <- attr(i, "id")
            burst <- attr(i, "burst")
            i <- cbind(i, attr(i, "infolocs"))
            attr(i, "id") <- id
            attr(i, "burst") <- burst
        }
        ## End of modification
        ex <- parse(text = which)
        coin <- eval(ex, envir = i)
        ## plot(i$date, coin, main = attr(i, "burst"), xlab = "Time",
        ##     ylab = which, pch = pch, cex = cex, ...)
        plot(i$date, coin, main = attr(i, "burst"), xlab = "Time",
            ylab = which, type="n", ...)
        if (addlines)
            ## Allows line modification
            ## lines(i$date, coin)
            do.call(lines, c(list(i$date, coin), lpar))
            ## End of modification
        if (addpoints)
            ## Allows point modification
            do.call(points, c(list(i$date, coin), ppar))
            ## End of modification
    })
    invisible()
}
