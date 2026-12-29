\name{ZhangRandomConnectivityScoreDistribution}
\alias{ZhangRandomConnectivityScoreDistribution}
\title{Compute the Random Connectivity Score Distribution of the Connection Strength Method}
\description{
Computes the connectivity score distribution of the null hypothesis of
\link{ZhangConnectivityScoreByDrugDGE}, that is the distribution of the connectivity scores of
random disease signatures. The distribution is needed by \link{ZhangConnectivityScorePValue} to
compute the p-value of an observed connectivity score.
\cr
Every random disease signature is built by the procedure 1 of the paper of Zhang S.D. and Gant T.W.
"A simple and robust method for connecting small-molecule drugs using gene-expression signatures"
(BMC Bioinformatics, 2008): its genes are drawn without replacement from the genes of the drug
signature, and each one of them is up-regulated or down-regulated with the same probability.
\cr
The distribution depends only on the number of genes of the two signatures, and not on the estimates
of the drug signature, because the directions of the random disease signature genes are random.
The same distribution can therefore be reused for every drug whose signature covers the same number
of genes, which is the usual case when the connectivity score is computed for a list of drugs.
\cr
Unlike \link{RandomConnectivityScoreDistributionAbstract}, which serves
\link{BinChenCMapScoreByDrugRank}, this class does not need the number of up-regulated and
down-regulated genes separately, but only their total, and it has no parallel implementation,
because it does not recompute the connectivity score for every random signature.
}
\usage{
zhangRandomConnectivityScoreDistribution <- ZhangRandomConnectivityScoreDistribution$new()
zhangRandomConnectivityScoreDistribution$compute(n_disease_signature_genes,
n_drug_signature_genes, random_distribution_size)
}
\arguments{
  \item{n_disease_signature_genes}{
    Number of genes of the disease signature, that is the number of up-regulated genes plus the
    number of down-regulated genes. It cannot be greater than \code{n_drug_signature_genes}.
    \itemize{
      \item Type: \code{numeric}
    }
  }
  \item{n_drug_signature_genes}{
    Number of genes of the drug signature.
    \itemize{
      \item Type: \code{numeric}
    }
  }
  \item{random_distribution_size}{
    Number of random connectivity scores to compute. The paper uses \code{10^5}.
    \itemize{
      \item Type: \code{numeric}
    }
  }
}
\value{
Numeric vector of \code{random_distribution_size} connectivity scores, each one ranging from -1 to +1.
}
\seealso{
\link{ZhangConnectivityScorePValue}, \link{ZhangConnectivityScoreByDrugDGEWithPValue}
}
\examples{
# The signatures are drawn at random, so the seed is set to make the example reproducible.
set.seed(1)
zhangRandomConnectivityScoreDistribution <- ZhangRandomConnectivityScoreDistribution$new()
random_connectivity_score_distribution <-
  zhangRandomConnectivityScoreDistribution$compute(n_disease_signature_genes = 150,
                                                   n_drug_signature_genes = 10174,
                                                   random_distribution_size = 10^4)
summary(random_connectivity_score_distribution)
# Output:
#       Min.    1st Qu.     Median       Mean    3rd Qu.       Max.
# -1.784e-01 -3.204e-02 -2.518e-04 -8.382e-05  3.145e-02  1.669e-01
}
