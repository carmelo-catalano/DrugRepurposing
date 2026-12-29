\name{ZhangDiseaseSignatureDrugListConnectivityScore}
\alias{ZhangDiseaseSignatureDrugListConnectivityScore}
\title{Compute the Connection Strength Connectivity Score Between a Disease Signature and a Drug List}
\description{
Given a disease signature (see \link{Gene-expression-signature}) and a list of drug signatures,
computes the connectivity score and its two-tailed p-value for every drug of the list, by the
connection strength method of \link{ZhangConnectivityScoreByDrugDGE}.
\cr
The connectivity score distribution of the null hypothesis is computed only once by
\link{ZhangRandomConnectivityScoreDistribution} and shared by all the drugs of the list, because it
depends only on the number of genes of the two signatures.
\cr
It is the alternative to \link{BinChenDiseaseSignatureDrugListConnectivityScoreCore} and to
\link{PharmacoGxDiseaseSignatureDrugListConnectivityScore}. Unlike the Bin Chen chain, it has no
synchronous and parallel facades: the only dependency that has both implementations is
\code{zhangConnectivityScoreListApplyer}, which is injected in the constructor, so the facades would
have nothing else to choose. The class \link{ZhangDiseaseDGEDrugListConnectivityScore} picks the
implementation through its \code{parallel_computation} argument.
}
\usage{
zhangDiseaseSignatureDrugListConnectivityScore <-
  ZhangDiseaseSignatureDrugListConnectivityScore$new(zhangConnectivityScoreListApplyer)
zhangDiseaseSignatureDrugListConnectivityScore$compute(disease_signature, drug_signatures,
n_drug_signatures_genes, random_distribution_size, disease_name, disease_signature_type,
drug_perturbation_time)
}
\arguments{
  \item{disease_signature}{
    A table containing the disease signature. See \link{Gene-expression-signature} for more details.
    \itemize{
      \item Type: \code{data.frame}
      \item Columns: \code{gene_id}, \code{estimate} (estimate = t-value)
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
  \item{n_drug_signatures_genes}{
    Number of genes covered by the drug signatures. It is the size of the reference profile on which
    the connectivity score is normalized, so it must be the same for every drug of the list.
    \itemize{
      \item Type: \code{integer}.
    }
  }
  \item{random_distribution_size}{
    This parameter specifies the size of the random connectivity score distribution generated for p-value computation.
    Higher values provide more precise p-values. \cr
    See \code{\link{ZhangRandomConnectivityScoreDistribution}} for additional details.
    \itemize{
      \item Type: \code{integer}.
      \item Default value: \code{10^5}.
    }
  }
  \item{disease_name}{
    Name of the disease, added to the result as the \code{disease} column.
    \itemize{
      \item Default value: \code{NA} (the column is not added).
    }
  }
  \item{disease_signature_type}{
    Type of the disease signature, added to the result as the \code{disease_signature_type} column.
    \itemize{
      \item Default value: \code{NA} (the column is not added).
    }
  }
  \item{drug_perturbation_time}{
    Perturbation time of the drugs, added to the result as the \code{drug_perturbation_time} column.
    \itemize{
      \item Default value: \code{NA} (the column is not added).
    }
  }
  \item{zhangConnectivityScoreListApplyer (constructor argument)}{
    Class computing the connectivity score for all the drugs of the list.
    \itemize{
      \item Type: class derived from \code{\link{ZhangConnectivityScoreListApplyerAbstract}}.
      \item It is required: this class has no default value.
    }
  }
}
\value{
\code{data.frame}. Columns: \code{drug}, \code{connectivity_score}, \code{p.value},
\code{adj.p.value} (Benjamini-Hochberg), plus \code{disease}, \code{disease_signature_type} and
\code{drug_perturbation_time} when the corresponding arguments are given.
}
\seealso{
\link{ZhangDiseaseDGEDrugListConnectivityScore}, \link{ZhangConnectivityScoreListApplyerSync}
}
\examples{
# Three drug signatures, written to a temporary directory so that the example is self contained.
drug_signature_directory <- file.path(tempdir(), "zhang_drug_signatures_list")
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

disease_signature <- data.frame(gene_id = c(3, 17, 1, 2, 18),
                                estimate = c(8.17, 7.13, -9.26, -10.37, -8.44))

# The signatures of the null hypothesis are drawn at random, so the seed is set to make the example
# reproducible.
set.seed(1)
zhangDiseaseSignatureDrugListConnectivityScore <-
  ZhangDiseaseSignatureDrugListConnectivityScore$new(ZhangConnectivityScoreListApplyerSync$new())
zhangDiseaseSignatureDrugListConnectivityScore$compute(disease_signature, drug_signatures,
                                                       n_drug_signatures_genes = 7,
                                                       random_distribution_size = 10^4,
                                                       disease_name = "IPF")
# output
#       drug connectivity_score p.value adj.p.value disease
#    A-23187              -0.28  0.5418      0.6745     IPF
#   A-443644               0.40  0.3615      0.6745     IPF
#     AG-490              -0.20  0.6745      0.6745     IPF
}
