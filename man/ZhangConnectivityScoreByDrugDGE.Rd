\name{ZhangConnectivityScoreByDrugDGE}
\alias{ZhangConnectivityScoreByDrugDGE}
\title{Compute Connectivity Score Between Disease and Drug Using the Connection Strength Method}
\description{
Computes the connectivity score between a disease and a drug. The connectivity score represents the correlation
between the disease and the drug. The score ranges from -1 to +1.\cr
A positive value indicates that the drug behaves similarly to the disease.\cr
A negative value indicates that the drug behaves conversely to the disease.\cr
A higher positive score implies stronger correlation, while a higher negative score
indicates greater anticorrelation.
\cr
This class is an alternative to \link{BinChenCMapScoreByDrugDGE} and to
\code{PharmacoGx::connectivityScore}, used by \link{PharmacoGxDiseaseSignatureDrugListConnectivityScore}.
It implements the connection strength method developed by Zhang S.D. and Gant T.W. in their paper:
"A simple and robust method for connecting small-molecule drugs using gene-expression signatures"
(BMC Bioinformatics, 2008). Lin K. et al., in "A comprehensive evaluation of connectivity methods
for L1000 data" (Briefings in Bioinformatics, 2020), report this method as the most accurate one
on LINCS L1000 data, in particular for signatures of 10 to 200 genes.
\cr
The drug signature is the reference profile: its genes are ranked by increasing absolute value of
the estimate, so that the most differentially expressed gene gets the highest rank, and the sign of
the rank is the direction of the regulation. The disease signature is the query signature: it is
unordered, so all of its genes have the same weight, \code{+1} when up-regulated and \code{-1} when
down-regulated. The connection strength is the sum of the signed ranks of the disease signature
genes, each multiplied by its own weight, and it is normalized by the highest connection strength
that a disease signature of the same size could reach on the same drug signature.
\cr
The genes of the disease signature that are missing from the drug signature give no contribution to
the connection strength, but they are still counted by the normalization. Scores computed on drug
signatures that cover the same genes are therefore comparable, while scores computed on drug
signatures of different sizes are not.
}
\usage{
zhangConnectivityScoreByDrugDGE <- ZhangConnectivityScoreByDrugDGE$new()
zhangConnectivityScoreByDrugDGE$compute(disease_signature_down_regulated_genes,
disease_signature_up_regulated_genes, drug_signature)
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
}
\details{
The genes of the disease signature are not required to be ordered, because the method gives them all
the same weight. The same \code{gene_id} cannot be both up-regulated and down-regulated.
}
\value{
Float number ranging from -1 to +1, representing the connectivity score.
}
\seealso{
\link{ZhangConnectivityScoreByDrugDGEWithPValue}, \link{BinChenCMapScoreByDrugDGE},
\link{PharmacoGxDiseaseSignatureDrugListConnectivityScore}
}
\examples{
disease_signature_down_regulated_genes <- data.frame(gene_id = c(1, 2, 18))
disease_signature_up_regulated_genes <- data.frame(gene_id = c(3, 17))
drug_signature <- data.frame(gene_id = c(1, 2, 3, 9, 10, 17, 18),
                              estimate = c(1.13360404, 0.41307894, -1.08978928, 0.93707215, -1.22276393, 0.79162811, -0.59307306))
zhangConnectivityScoreByDrugDGE <- ZhangConnectivityScoreByDrugDGE$new()
zhangConnectivityScoreByDrugDGE$compute(disease_signature_down_regulated_genes, disease_signature_up_regulated_genes, drug_signature)
# Output: -0.28
}
