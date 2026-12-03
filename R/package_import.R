## Import all functions from adehabitatLT and adehabitatHR
#' @import adehabitatLT
#' @import adehabitatHR
NULL

## Import specific non-exported functions from adehabitatLT:
.checkp4 <- utils::getFromNamespace(".checkp4", "adehabitatLT")
.convtime <- utils::getFromNamespace(".convtime", "adehabitatLT")
.ltraj2traj <- utils::getFromNamespace(".ltraj2traj", "adehabitatLT")
.traj2df <- utils::getFromNamespace(".traj2df", "adehabitatLT")

## Import specific non-exported functions from adehabitatLT:
.boundaryk <- utils::getFromNamespace(".boundaryk", "adehabitatHR")
.fbboun <- utils::getFromNamespace(".fbboun", "adehabitatHR")
.kernelUDs <- utils::getFromNamespace(".kernelUDs", "adehabitatHR")
.makegridUD <- utils::getFromNamespace(".makegridUD", "adehabitatHR")
