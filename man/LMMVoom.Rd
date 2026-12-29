\name{LMMVoom}
\alias{LMMVoom}
\title{Transform RNA-Seq data for Linear Mixed Model (LMM) computation}
\description{
Transforms RNA-Seq data to prepare it for Linear Mixed Model (LMM) computation. This class applies the following functions in order: \code{DGEList}, \code{calcNormFactors}, and \code{voomWithDreamWeights}.
}
\usage{
lmmVoom <- LMMVoom$new()
lmmVoom$compute(rna_seq_data, rna_seq_metadata, formula)
}
\arguments{
  \item{rna_seq_data}{
    Table of RNA-Seq data. Each column represents an RNA-Seq sample, and each row corresponds to a gene.
    \cr
    Row names are gene IDs; column names are sample IDs.
    \cr
    This package has been tested on Illumina RNA-Seq data downloaded from \url{https://www.ncbi.nlm.nih.gov/}.
    \itemize{
      \item Type: \code{data.frame} or \code{matrix}.
    }
  }
  \item{rna_seq_metadata}{
    RNA-Seq metadata table associated with the RNA-Seq data table.\cr
    The metadata contain the control/altered state of the samples, along with additional conditions (e.g., sample origin).\cr
    For each RNA-Seq sample column in the RNA-Seq data table, there must be a corresponding row in the \code{rna_seq_metadata} table.\cr
    The rows of \code{rna_seq_metadata} must be in the same order as the columns of \code{rna_seq_data}.\cr
    The status column must be a factor, and the first level of the factor must correspond to the \code{"control"} state.\cr
    This package has been tested on Illumina RNA-Seq data downloaded from \url{https://www.ncbi.nlm.nih.gov/}.
    \cr
    See example below.
    \itemize{
      \item Type: \code{data.frame}.
    }
  }
  \item{formula}{
    The formula for LMM computation. The formula includes fixed effects and random effects to account
    for all the conditions under which the RNA experiments were performed.
    \itemize{
      \item Type: \code{R formula}.
    }
  }
}
\value{
An \code{EList} object, similar to the result of \code{limma::voom()}, containing transformed count data as log2-counts per million (\code{logCPM}) and weights.
}
\examples{
rna_seq_data <- data.frame(
  GSM1 = c(262, 281897, 463, 12301, 284, 2966, 4842, 9966),
  GSM2 = c(116, 337026, 261, 3277, 132, 2006, 3699, 12406),
  GSM3 = c(111, 111736, 193, 862, 88, 1371, 2536, 1531),
  GSM4 = c(162, 219471, 281, 5990, 280, 2241, 4527, 12941),
  GSM5 = c(82, 471, 981, 590, 380, 241, 427, 941),
  GSM6 = c(92, 9471, 201, 1990, 80, 41, 1527, 2941),
  GSM7 = c(192, 2191, 181, 3990, 480, 1241, 7527, 1941)
)
rownames(rna_seq_data) <- c(1, 2, 3, 9, 10, 11, 12, 13) # gene id

# rna_seq_data =
#      GSM1     GSM2      GSM3     GSM4     GSM5   GSM6   GSM7
# 1    262      116       111      162      82     92     192
# 2    281897   337026    111736   219471   471    9471   2191
# 3    463      261       193      281      981    201    181
# 9    12301    3277      862      5990     590    1990   3990
# 10   284      132       88       280      380    80     480
# 11   2966     2006      1371     2241     241    41     1241
# 12   4842     3699      2536     4527     427    1527   7527
# 13   9966     12406     1531     12941    941    2941   1941

rna_seq_metadata <- data.frame(
  accession = c("GSM1", "GSM2", "GSM3", "GSM4", "GSM5", "GSM6", "GSM7"),
  tissue = c("Spinal Cord Lumbar", "Spinal Cord Lumbar", "Spinal Cord Lumbar",
             "Spinal Cord Lumbar", "Spinal Cord Lumbar", "Cerebellum", "Cerebellum"),
  subject_id = c("NEUEL133AK6", "NEUYV496XLP", "NEUZU200WEQ", "NEUEC006FND",
                 "NEUKM699KKH", "NEUJZ255ZC5", "NEUJZ233ZL3"),
  # the first level of the factor must be the control state
  tissue_status = factor(c("ALS Spectrum MND", "ALS Spectrum MND", "ALS Spectrum MND",
                           "Non-Neurological Control", "ALS Spectrum MND", "ALS Spectrum MND",
                           "Non-Neurological Control"),
                         levels = c("Non-Neurological Control", "ALS Spectrum MND"))
)

# rna_seq_metadata =
# accession   tissue                  subject_id     tissue_status
# GSM1        Spinal Cord Lumbar      NEUEL133AK6    ALS Spectrum MND
# GSM2        Spinal Cord Lumbar      NEUYV496XLP    ALS Spectrum MND
# GSM3        Spinal Cord Lumbar      NEUZU200WEQ    ALS Spectrum MND
# GSM4        Spinal Cord Lumbar      NEUEC006FND    Non-Neurological Control
# GSM5        Spinal Cord Lumbar      NEUKM699KKH    ALS Spectrum MND
# GSM6        Cerebellum              NEUJZ255ZC5    ALS Spectrum MND
# GSM7        Cerebellum              NEUJZ233ZL3    Non-Neurological Control

formula <- ~ tissue_status + (1 | tissue)
lmmVoom <- LMMVoom$new()
lmmVoom$compute(rna_seq_data, rna_seq_metadata, formula)

# output (main fields of the EList object):
# E =
#        GSM1      GSM2     GSM3     GSM4     GSM5      GSM6     GSM7
# 1  10.30365  9.976018 11.63378 10.06086 12.59401 11.042379 11.85436
# 2  20.37228 21.474335 21.60262 20.46023 15.10880 17.720375 15.36335
# 3  11.12390 11.142499 12.42907 10.85355 16.16653 12.165633 11.76947
# 9  15.85402 14.790212 14.58526 15.26502 15.43348 15.469913 16.22800
# 10 10.41976 10.161681 11.30048 10.84842 14.79944 10.841914 13.17403
# 11 13.80202 14.082298 15.25442 13.84681 14.14356  9.886037 14.54351
# 12 14.50901 14.964947 16.14150 14.86106 14.96746 15.087954 17.14360
# 13 15.55034 16.710641 15.41361 16.37628 16.10650 16.033334 15.18860

# weights =
#           [,1]      [,2]      [,3]      [,4]      [,5]      [,6]      [,7]
# [1,] 0.4409249 0.4863005 1.1617038 0.3977491 1.1617038 1.1617038 1.1617038
# [2,] 0.1582984 0.1582984 0.2265048 0.1582984 0.8670567 0.1755474 0.4522236
# [3,] 1.0170845 0.4969018 0.5916448 0.4217290 1.1617038 0.4484734 1.1617038
# [4,] 0.9388690 2.9085460 1.0820005 0.8651252 0.4536179 1.5789853 3.9729521
# [5,] 0.4738479 0.4068242 1.1617038 0.4788961 1.1617038 1.1617038 0.6061342
# [6,] 3.9729521 1.2847860 0.4393519 3.3053245 0.8145202 0.4713957 0.4860368
# [7,] 1.0472707 3.3644774 0.9768666 0.6524188 0.4460646 1.4113921 3.9729521
# [8,] 0.4312058 1.0671494 2.7258834 0.8304930 0.5497254 3.9729521 3.9729521
}
