\name{ZhangConnectivityScoreListApplyerParallel}
\alias{ZhangConnectivityScoreListApplyerParallel}
\title{Parallel Implementation of the Connection Strength Connectivity Score Computation}
\description{
Implementation of the abstract class \code{\link{ZhangConnectivityScoreListApplyerAbstract}} for the constructor parameter \code{zhangConnectivityScoreListApplyer} of the class \code{\link{ZhangDiseaseSignatureDrugListConnectivityScore}}. \cr
This class computes the connectivity score for all input drugs using parallel computation, which is
available on Unix-like systems only.
It is identical to \code{\link{ZhangConnectivityScoreListApplyerSync}}, except for the parallel computation.
\cr
The drugs of the list are computed in parallel, while the connectivity score distribution of the null
hypothesis is computed only once by \code{\link{ZhangRandomConnectivityScoreDistribution}} and shared
by all of them.
}
\usage{
zhangConnectivityScoreListApplyerParallel <- ZhangConnectivityScoreListApplyerParallel$new()
zhangConnectivityScoreListApplyerParallel$compute(disease_signature_down_regulated_genes,
disease_signature_up_regulated_genes, drug_signatures, random_connectivity_score_distribution)
}
\arguments{
  \item{drugSignatureLoader (constructor argument)}{
    Loader for drug signatures provided in the \code{drug_signatures} argument.
    \cr
    This class uses the \code{signature_reference} column of the \code{drug_signatures} table to load the drug signature.
    \cr
    The \code{signature_reference} field may contain either the signature itself or a reference to it (e.g., a filename).
    \itemize{
      \item Type: class derived from \code{\link{DrugSignatureLoaderAbstract}}.
      \item Default value: Instance of class \code{\link{DrugSignatureLoaderByFilename}}.
    }
  }
  \item{Other arguments}{
    Same as \code{\link{ZhangConnectivityScoreListApplyerAbstract}}.
  }
}
\value{
Data frame. Columns: \code{drug name}, \code{connectivity score}, \code{p.value}.
}
\seealso{
\link{ZhangConnectivityScoreListApplyerSync}, \link{BinChenConnectivityScoreListApplyerParallel}
}
\examples{
# Three drug signatures, written to a temporary directory so that the example is self contained.
drug_signature_directory <- file.path(tempdir(), "zhang_drug_signatures_parallel")
dir.create(drug_signature_directory, showWarnings = FALSE)
drug_names <- c("A-23187", "A-443644", "AG-490")
drug_t_values <- list(c(1.13, 0.41, -1.08, 0.93, -1.22, 0.79, -0.59),
                      c(-0.72, -1.41, 1.05, 0.23, 1.90, -0.33, 0.64),
                      c(0.18, 1.72, -0.95, -1.36, 0.47, 1.11, -0.28))
for (i in seq_along(drug_names)) {
  saveRDS(data.frame(gene_id = c(1, 2, 3, 9, 10, 17, 18), t.value = drug_t_values[[i]]),
          file.path(drug_signature_directory, paste0(drug_names[i], ".Rds")))
}
drug_signatures <- data.frame(name = drug_names,
                              signature_reference = file.path(drug_signature_directory,
                                                              paste0(drug_names, ".Rds")))

disease_signature_down_regulated_genes <- data.frame(gene_id = c(1, 2, 18))
disease_signature_up_regulated_genes <- data.frame(gene_id = c(3, 17))

# The signatures of the null hypothesis are drawn at random, so the seed is set to make the example
# reproducible. The distribution is computed once for all the drugs of the list.
set.seed(1)
random_connectivity_score_distribution <-
  ZhangRandomConnectivityScoreDistribution$new()$compute(n_disease_signature_genes = 5,
                                                         n_drug_signature_genes = 7,
                                                         random_distribution_size = 10^4)

if (!is_windows_os()) {
  zhangConnectivityScoreListApplyerParallel <- ZhangConnectivityScoreListApplyerParallel$new()
  zhangConnectivityScoreListApplyerParallel$compute(disease_signature_down_regulated_genes,
                                                    disease_signature_up_regulated_genes,
                                                    drug_signatures,
                                                    random_connectivity_score_distribution)
}
# output
#       drug connectivity_score p.value
#    A-23187              -0.28  0.5418
#   A-443644               0.40  0.3615
#     AG-490              -0.20  0.6745
}
