\name{DrugSignatureLoaderAbstract}
\alias{DrugSignatureLoaderAbstract}
\title{Base class for loading a drug signature}
\description{
Base class for loading a drug signature (\link{Gene-expression-signature}).\cr
Base class for the constructor parameter \code{drugSignatureLoader} of the
classes \code{BinChenConnectivityScoreListApplyerParallel}, \code{BinChenConnectivityScoreListApplyerSync},
and \code{BinChenDiseaseDGEDrugListConnectivityScore}.
\cr
This package provides two implementations: \code{DrugSignatureLoaderByDrugName} and \code{DrugSignatureLoaderByFilename}.
}
\usage{
DrugSignatureLoaderImpl <- R6Class(
  "DrugSignatureLoaderImpl",
  inherit = DrugSignatureLoaderAbstract,
  public = list(
    load = function(drug_name) {
      # do something
    }
  )
)
}
\arguments{
  \item{drug_name}{
    Name of the drug signature to be loaded. It may also refer to the filename.
    \itemize{
      \item Type: \code{character}.
    }
  }
  \item{disease_drug_common_genes (argument of the \code{init} method)}{
    List of genes to load from the drug DGE. The base class provides the method \code{init(disease_drug_common_genes)}, which stores this list
    in the private field \code{disease_drug_common_genes}. \code{BinChenDiseaseDGEDrugListConnectivityScore} calls it before loading the signatures.
    \itemize{
      \item Type: \code{vector}.
    }
  }
}
\value{
Data frame. Columns: \code{gene_id}, \code{estimate} (the t-value of the drug \link{DGE}).\cr
See \link{Gene-expression-signature} for additional info.
}
\examples{
DrugSignatureLoaderImpl <- R6Class(
  "DrugSignatureLoaderImpl",
  inherit = DrugSignatureLoaderAbstract,
  public = list(
    load = function(drug_name) {
      # do something
    }
  )
)
}
