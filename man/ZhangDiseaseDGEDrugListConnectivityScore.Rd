\name{ZhangDiseaseDGEDrugListConnectivityScore}
\alias{ZhangDiseaseDGEDrugListConnectivityScore}
\title{Compute the Connection Strength Connectivity Score Between a Disease DGE and a Drug List}
\description{
Given a disease \link{DGE} and a list of drug signatures, computes the connectivity score and its
two-tailed p-value for every drug of the list, by the connection strength method of
\link{ZhangConnectivityScoreByDrugDGE}.
\cr
It is the entry point of the connection strength chain, and the alternative to
\link{BinChenDiseaseDGEDrugListConnectivityScore}: it takes the same arguments and returns the same
columns, so it is a drop-in replacement.
\cr
The disease \link{DGE} is restricted to the genes covered by the drug signatures, mapped to a disease
signature by \code{dgeToSignatureMapper}, and then passed to
\link{ZhangDiseaseSignatureDrugListConnectivityScore} together with the applyer chosen by
\code{parallel_computation}.
}
\usage{
zhangDiseaseDGEDrugListConnectivityScore <- ZhangDiseaseDGEDrugListConnectivityScore$new()
zhangDiseaseDGEDrugListConnectivityScore$compute(disease_dge, drug_signatures, drugs_genes,
random_distribution_size, disease_name, drug_perturbation_time, parallel_computation,
signature_mapper_parameter)
}
\arguments{
  \item{disease_dge}{
    A table containing the disease \link{DGE}.
    \itemize{
      \item Type: \code{data.frame}.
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
  \item{drugs_genes}{
    The genes covered by the drug signatures. The disease \link{DGE} is restricted to these genes
    before the disease signature is computed.
    \itemize{
      \item Type: \code{vector}.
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
  \item{drug_perturbation_time}{
    Perturbation time of the drugs, added to the result as the \code{drug_perturbation_time} column.
    \itemize{
      \item Default value: \code{NA} (the column is not added).
    }
  }
  \item{parallel_computation}{
    If true, enables parallel computation of the drugs of the list (Unix-like systems only).
    \itemize{
      \item Type: \code{boolean}.
      \item Default value: \code{FALSE}.
    }
  }
  \item{signature_mapper_parameter}{
    Parameter used by the class specified in the constructor argument \code{dgeToSignatureMapper}.
    \cr
    The mapper may use this parameter during the mapping process. If \code{dgeToSignatureMapper} is not specified, the default mapper is \code{\link{MostSignificantGenesSignatureMapper}};
    in this case, \code{signature_mapper_parameter} corresponds to \code{n_most_significant_genes}.
    \itemize{
      \item Default value: \code{NA} (the value set in the mapper constructor is used).
    }
  }
  \item{drugSignatureLoader (constructor argument)}{
    Loader for drug signatures provided in the \code{drug_signatures} argument.
    \itemize{
      \item Type: class derived from \code{\link{DrugSignatureLoaderAbstract}}.
      \item Default value: Instance of class \code{\link{DrugSignatureLoaderByFilename}}.
    }
  }
  \item{dgeToSignatureMapper (constructor argument)}{
    Mapper for transforming a disease \link{DGE} into a disease signature (see \link{Gene-expression-signature}).
    \itemize{
      \item Type: class derived from \code{\link{DGEToSignatureMapperAbstract}}.
      \item Default value: \code{\link{MostSignificantGenesSignatureMapper}}.
    }
  }
}
\value{
\code{data.frame}. Columns: \code{drug}, \code{connectivity_score}, \code{p.value},
\code{adj.p.value} (Benjamini-Hochberg), plus \code{disease}, \code{disease_signature_type} and
\code{drug_perturbation_time} when the corresponding arguments are given.
}
\seealso{
\link{ZhangDiseaseDGEDrugConnectivityScore}, \link{BinChenDiseaseDGEDrugListConnectivityScore}
}
\examples{
# Three drug signatures, written to a temporary directory so that the example is self contained.
drug_signature_directory <- file.path(tempdir(), "zhang_drug_signatures_dge_list")
dir.create(drug_signature_directory, showWarnings = FALSE)
drug_names <- c("A-23187", "A-443644", "AG-490")
drug_t_values <- list(c(1.13, 0.41, -1.08, 0.93, -1.22, 0.79, -0.59),
                      c(-0.72, -1.41, 1.05, 0.23, 1.90, -0.33, 0.64),
                      c(0.18, 1.72, -0.95, -1.36, 0.47, 1.11, -0.28))
drugs_genes <- c(1, 2, 3, 9, 10, 17, 18)
for (i in seq_along(drug_names)) {
  saveRDS(data.frame(gene_id = drugs_genes, t.value = drug_t_values[[i]]),
          file.path(drug_signature_directory, paste0(drug_names[i], ".Rds")))
}
drug_signatures <- data.frame(name = drug_names,
                              signature_reference = file.path(drug_signature_directory,
                                                              paste0(drug_names, ".Rds")))

disease_dge <- data.frame(
  gene_id = c(1, 2, 3, 9, 10, 17, 18),
  t.value = c(-9.26, -10.37, 8.17, 1.21, -0.93, 7.13, -8.44)
)

# The signatures of the null hypothesis are drawn at random, so the seed is set to make the example
# reproducible.
set.seed(1)
zhangDiseaseDGEDrugListConnectivityScore <- ZhangDiseaseDGEDrugListConnectivityScore$new()
zhangDiseaseDGEDrugListConnectivityScore$compute(
  disease_dge = disease_dge,
  drug_signatures = drug_signatures,
  drugs_genes = drugs_genes,
  random_distribution_size = 10^4,
  disease_name = "IPF",
  drug_perturbation_time = "6h",
  signature_mapper_parameter = 5
)
# output
#       drug connectivity_score p.value adj.p.value disease disease_signature_type
#    A-23187              -0.28  0.5418      0.6745     IPF  5 MostSignificantGenes
#   A-443644               0.40  0.3615      0.6745     IPF  5 MostSignificantGenes
#     AG-490              -0.20  0.6745      0.6745     IPF  5 MostSignificantGenes
#  drug_perturbation_time
#                      6h
#                      6h
#                      6h
}
