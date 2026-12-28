DGEToSignatureMapperAbstract <- R6Class(
  "DGEToSignatureMapperAbstract",
  public = list(
    map = function(dge, parameter) {
      stop("I'm an abstract method, please implement me")
    },
    getSignatureType = function(parameter) {
      stop("I'm an abstract method, please implement me")
    }
  )
)