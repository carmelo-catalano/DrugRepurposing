\name{ZhangConnectivityScorePValue}
\alias{ZhangConnectivityScorePValue}
\title{Compute the Two-Tailed P-Value of the Connection Strength Connectivity Score}
\description{
Computes the p-value of a connectivity score computed by \link{ZhangConnectivityScoreByDrugDGE},
against the connectivity score distribution of the null hypothesis computed by
\link{ZhangRandomConnectivityScoreDistribution}.
\cr
The p-value is the proportion of the random connectivity scores whose absolute value is not lower
than the absolute value of the observed connectivity score, as defined by the equation 5 of the paper
of Zhang S.D. and Gant T.W. "A simple and robust method for connecting small-molecule drugs using
gene-expression signatures" (BMC Bioinformatics, 2008).
\cr
The p-value is two-tailed, so it does not depend on the sign of the connectivity score: it measures
how strong the connection between the disease and the drug is, and not its direction. A drug that
reverses the disease and a drug that mimics it with the same strength get the same p-value, and
their connectivity scores tell them apart.
\cr
Unlike \link{ConnectivityScorePValue}, which serves \link{BinChenCMapScoreByDrugRank} and returns the
proportion of the random connectivity scores lower than the observed one, this class compares
absolute values.
}
\usage{
zhangConnectivityScorePValue <- ZhangConnectivityScorePValue$new()
zhangConnectivityScorePValue$compute(connectivity_score, random_connectivity_score_distribution)
}
\arguments{
  \item{connectivity_score}{
    Observed connectivity score, computed by \link{ZhangConnectivityScoreByDrugDGE}.
    \itemize{
      \item Type: \code{numeric}
    }
  }
  \item{random_connectivity_score_distribution}{
    Connectivity score distribution of the null hypothesis, computed by
    \link{ZhangRandomConnectivityScoreDistribution} on the same number of genes as the observed
    connectivity score.
    \itemize{
      \item Type: \code{numeric} vector
    }
  }
}
\value{
Float number ranging from 0 to 1, representing the two-tailed p-value of the connectivity score.
}
\seealso{
\link{ZhangConnectivityScoreByDrugDGEWithPValue}
}
\examples{
random_connectivity_score_distribution <- c(-0.8, -0.5, -0.3, -0.2, -0.1, 0.1, 0.2, 0.4, 0.6, 0.7)
zhangConnectivityScorePValue <- ZhangConnectivityScorePValue$new()
zhangConnectivityScorePValue$compute(0.5, random_connectivity_score_distribution)
# Output: 0.4
zhangConnectivityScorePValue$compute(-0.5, random_connectivity_score_distribution)
# Output: 0.4
}
