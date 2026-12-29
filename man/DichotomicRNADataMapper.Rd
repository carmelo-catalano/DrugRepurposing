\name{DichotomicRNADataMapper}
\alias{DichotomicRNADataMapper}
\title{Select and label the samples of a dichotomic RNA data analysis}
\description{
Prepares RNA data for a differential gene expression analysis (\link{DGE}) between two groups of samples: control and test (altered state).
\cr
Given a table of RNA data and a map that assigns each sample to a group, this class removes the excluded samples from
the table and creates the factor containing the status of the remaining samples.
\cr
This class is used by \code{\link{DichotomicDGE}} and \code{\link{DichotomicVoomDGE}}.
}
\usage{
dichotomicRNADataMapper <- DichotomicRNADataMapper$new()
dichotomicRNADataMapper$map(rna_seq, sample_01_map)
}
\arguments{
  \item{rna_seq}{
    Table of RNA data analysis (RNA-Seq, Microarray, or other types). Each column represents an RNA analysis sample, and each row corresponds to a gene.
    \cr
    Row names are gene IDs; column names are experiment IDs. This class does not use the column names, so they are optional.
    \itemize{
      \item Type: \code{matrix}.
    }
  }
  \item{sample_01_map}{
    The map must have the same length as the number of columns in the \code{rna_seq} table; the length is not checked.
    Each character represents the type of the corresponding column in the
    \code{rna_seq} table (i.e., the group):
    0 = control sample, 1 = test sample (altered state), X = excluded sample.
    Instead of using 0 and 1, you can label samples as C (control) and T (test).
    \cr
    The two notations cannot be mixed, and the letters must be uppercase.
    An error is raised if the map contains other characters or has fewer than two characters.
    \cr
    At least two samples must not be excluded; otherwise, \code{gene_expressions} is not a valid table for the analysis.
    \itemize{
      \item Type: \code{character}.
    }
  }
}
\value{
List containing two items:
\itemize{
  \item \code{gene_expressions}: the \code{rna_seq} matrix without the excluded samples.
  \item \code{sample_statuses}: factor containing the status of each column of \code{gene_expressions}.
  The levels are \code{"Control"} (first level) and \code{"TestSample"}.
}
}
\seealso{
\code{\link{DichotomicDGE}}, \code{\link{DichotomicVoomDGE}}
}
\examples{
rna_seq <- matrix(c(
  7, 4, 6, 7,
  817, 480, 513, 497,
  30, 18, 14, 20
), nrow = 3, byrow = TRUE)
colnames(rna_seq) <- c("GSM1", "GSM2", "GSM3", "GSM4") # experiment name
rownames(rna_seq) <- c(100287102, 653635, 102466751) # gene id

# GSM1, GSM4 = test samples; GSM3 = control; GSM2 = excluded
sample_01_map <- "1X01" # equivalent to "TXCT"

dichotomicRNADataMapper <- DichotomicRNADataMapper$new()
dichotomicRNADataMapper$map(rna_seq, sample_01_map)

# Output:
# $gene_expressions
#           GSM1 GSM3 GSM4
# 100287102    7    6    7
# 653635     817  513  497
# 102466751   30   14   20
#
# $sample_statuses
# [1] TestSample Control    TestSample
# Levels: Control TestSample
}
