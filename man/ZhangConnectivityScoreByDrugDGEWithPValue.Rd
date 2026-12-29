\name{ZhangConnectivityScoreByDrugDGEWithPValue}
\alias{ZhangConnectivityScoreByDrugDGEWithPValue}
\title{Compute Connectivity Score and P-Value Between Disease and Drug Using the Connection Strength Method}
\description{
Computes the connectivity score between a disease and a drug by \link{ZhangConnectivityScoreByDrugDGE},
together with its two-tailed p-value computed by \link{ZhangConnectivityScorePValue}.
\cr
The connectivity score distribution of the null hypothesis is not computed by this class, because it
only depends on the number of genes of the two signatures: it must be computed once by
\link{ZhangRandomConnectivityScoreDistribution} and then passed to every drug of the list.
}
\usage{
zhangConnectivityScoreByDrugDGEWithPValue <- ZhangConnectivityScoreByDrugDGEWithPValue$new()
zhangConnectivityScoreByDrugDGEWithPValue$compute(disease_signature_down_regulated_genes,
disease_signature_up_regulated_genes, drug_signature, random_connectivity_score_distribution)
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
  \item{drug_signature}{
    Drug signature. It must contain at least as many genes as the disease signature.
    \itemize{
      \item Type: \code{data.frame}
      \item Columns: \code{gene_id}, \code{estimate} (estimate = t-value)
    }
  }
  \item{random_connectivity_score_distribution}{
    Connectivity score distribution of the null hypothesis, computed by
    \link{ZhangRandomConnectivityScoreDistribution} on the same number of genes as the two signatures.
    \itemize{
      \item Type: \code{numeric} vector
    }
  }
}
\value{
Numeric vector of two elements: the connectivity score, ranging from -1 to +1, and its two-tailed
p-value, ranging from 0 to 1.
}
\seealso{
\link{ZhangConnectivityScoreByDrugDGE}, \link{BinChenCMapScoreByDrugDGEWithPValue}
}
\examples{
disease_signature_down_regulated_genes <- data.frame(gene_id = c(1, 2, 18))
disease_signature_up_regulated_genes <- data.frame(gene_id = c(3, 17))
drug_signature <- data.frame(gene_id = c(1, 2, 3, 9, 10, 17, 18),
                              estimate = c(1.13360404, 0.41307894, -1.08978928, 0.93707215, -1.22276393, 0.79162811, -0.59307306))

# The signatures of the null hypothesis are drawn at random, so the seed is set to make the example
# reproducible. The distribution is computed once for all the drugs of the list.
set.seed(1)
zhangRandomConnectivityScoreDistribution <- ZhangRandomConnectivityScoreDistribution$new()
random_connectivity_score_distribution <-
  zhangRandomConnectivityScoreDistribution$compute(n_disease_signature_genes = 5,
                                                   n_drug_signature_genes = 7,
                                                   random_distribution_size = 10^4)

zhangConnectivityScoreByDrugDGEWithPValue <- ZhangConnectivityScoreByDrugDGEWithPValue$new()
zhangConnectivityScoreByDrugDGEWithPValue$compute(disease_signature_down_regulated_genes,
                                                  disease_signature_up_regulated_genes,
                                                  drug_signature,
                                                  random_connectivity_score_distribution)
# Output: -0.2800 0.5418
}
