\name{ZhangConnectivityScoreListApplyerAbstract}
\alias{ZhangConnectivityScoreListApplyerAbstract}
\title{Base Class for Computing the Connection Strength Connectivity Score for All Input Drugs}
\description{
Base class for the constructor parameter \code{zhangConnectivityScoreListApplyer} of the class \code{\link{ZhangDiseaseSignatureDrugListConnectivityScore}}.\cr
This class computes the connectivity score for all input drugs by the connection strength method of \code{\link{ZhangConnectivityScoreByDrugDGEWithPValue}}.\cr
The package includes two implementations: \code{\link{ZhangConnectivityScoreListApplyerParallel}} and \code{\link{ZhangConnectivityScoreListApplyerSync}}.
}
\usage{
ZhangConnectivityScoreListApplyerImpl <- R6Class(
  "ZhangConnectivityScoreListApplyerImpl",
  inherit = ZhangConnectivityScoreListApplyerAbstract,
  public = list(
    compute = function(disease_signature_down_regulated_genes,
                       disease_signature_up_regulated_genes,
                       drug_signatures,
                       random_connectivity_score_distribution) {
      # do something
    }
  )
)
}
\arguments{
  \item{disease_signature_down_regulated_genes}{
    Disease signature down-regulated genes.\cr
    See \link{Gene-expression-signature} for more details.
    \itemize{
      \item Type: \code{data.frame}
      \item Column: \code{gene_id}
    }
  }
  \item{disease_signature_up_regulated_genes}{
    Disease signature up-regulated genes.\cr
    See \link{Gene-expression-signature} for more details.
    \itemize{
      \item Type: \code{data.frame}
      \item Column: \code{gene_id}
    }
  }
  \item{drug_signatures}{
    A table (data.frame) containing drug signatures.
    It must contain two columns:
    \itemize{
        \item \code{name}: The name of the drug.
        \item \code{signature_reference}: Either a data.frame containing the \link{Gene-expression-signature}, or a reference (e.g., a filename) used by the signature loader class to retrieve the data.
    }
    \itemize{
      \item Type: \code{data.frame}
      \item Columns: \code{name} (drug name), \code{signature_reference}
    }
  }
  \item{random_connectivity_score_distribution}{
    Random connectivity score distribution.\cr
    \code{random_connectivity_score_distribution} is compared with the connectivity score for p-value computation.\cr
    See \code{\link{ZhangRandomConnectivityScoreDistribution}} for additional details.
    \itemize{
      \item Type: \code{numeric vector}
    }
  }
}
\value{
\code{data.frame}. \code{drug name}, \code{connectivity score}, \code{p.value}.\cr
See example in \code{\link{ZhangConnectivityScoreListApplyerSync}}.
}
\examples{
ZhangConnectivityScoreListApplyerImpl <- R6Class(
  "ZhangConnectivityScoreListApplyerImpl",
  inherit = ZhangConnectivityScoreListApplyerAbstract,
  public = list(
    compute = function(disease_signature_down_regulated_genes,
                       disease_signature_up_regulated_genes,
                       drug_signatures,
                       random_connectivity_score_distribution) {
      # do something
    }
  )
)
}
