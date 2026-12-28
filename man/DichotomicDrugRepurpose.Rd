\name{DichotomicDrugRepurpose}
\alias{DichotomicDrugRepurpose}
\title{Computes the connectivity score between a disease and a list of drugs}
\description{
Given a disease RNA data analysis and a list of drug signatures (see \link{Gene-expression-signature}), \code{DichotomicDrugRepurpose} computes the connectivity score between the disease and the drugs.
\cr
This class composes the classes \code{DichotomicDGE} and \code{BinChenDiseaseDGEDrugListConnectivityScore}
through the \code{DichotomicDrugRepurposeCore} class.
\cr
Disease RNA data must be expressed as log-ratios or log-expression values.
\cr
Disease RNA data must follow the "normal distribution", usually data from microarray-like analysis.
For RNA data following a negative binomial distribution, like Illumina RNA-Seq, see \code{DichotomicVoomDrugRepurpose}.
}
\usage{
dichotomicDrugRepurpose <- DichotomicDrugRepurpose$new()
result <- dichotomicDrugRepurpose$compute(
  rna_data, sample_01_map, drug_signatures, drugs_genes, random_distribution_size, disease_name,
  drug_perturbation_time, filter_by_protein_coding, parallel_computation,
  signature_mapper_parameter
)
}
\arguments{
  \item{rna_data}{
    Table of RNA data analysis. Each column represents an RNA analysis sample, and each row corresponds to a gene.
    \cr
    RNA data must follow the "normal distribution", usually data from microarray-like analysis.
    \cr
    Row names are gene IDs; column names are experiment IDs.
    \itemize{
      \item Type: \code{matrix}.
    }
  }
  \item{sample_01_map}{
    The map has the same length as the number of columns in the \code{rna_data} table.
    Each character represents the type of the corresponding column in
    \code{rna_data} table (i.e., the group):
    0 = control sample, 1 =  test sample (altered state), X = excluded sample.
    Instead of using 0 and 1, you can label samples as C (control) and T (test).
    \itemize{
      \item Type: \code{character}.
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
    The gene ID list to use for connectivity score computation. A subset of the signature may be used.
    \itemize{
      \item Type: \code{vector}.
    }
  }
  \item{random_distribution_size}{
    This parameter specifies the size of the random connectivity score distribution generated for p-value computation.
    Higher values provide more precise p-values. \cr
    See \code{\link{RandomConnectivityScoreDistributionAbstract}} for additional details.
    \itemize{
      \item Type: \code{integer}.
      \item Default value: \code{10^5}.
    }
  }
  \item{disease_name}{
    Disease name. If specified, a column containing the disease name will be added to the output table.
    \cr
    This parameter is optional and is ignored by the computation logic.
    \itemize{
      \item Type: \code{character}.
      \item Default value: \code{NA}.
    }
  }
  \item{drug_perturbation_time}{
      Drug perturbation time, i.e., the duration for which the sample is treated with the drug.
      If specified, a column containing the drug perturbation time will be added to the output table.
      \cr
      This parameter is optional and is ignored by the computation logic.
      \itemize{
        \item Type: \code{character}.
        \item Default value: \code{NA}.
      }
  }
  \item{filter_by_protein_coding}{
    If \code{TRUE}, non-protein-coding genes are removed from the analysis.
    \itemize{
      \item Type: \code{boolean}.
      \item Default value: \code{FALSE}.
    }
  }
  \item{parallel_computation}{
    If true, enables parallel computation (Unix-like systems only).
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
  \item{geneFilter (constructor argument)}{
    Instance of a class for filtering non-significant genes.
    \itemize{
      \item Type: derived class of \code{\link{GeneFilterAbstract}}.
      \item Default value: Instance of class \code{\link{LogarithmGeneFilter}}.
    }
  }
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
  \item{dgeToSignatureMapper (constructor argument)}{
    Mapper for transforming a disease \link{DGE} into a disease signature (see \link{Gene-expression-signature}).
    \itemize{
      \item Type: class derived from \code{\link{DGEToSignatureMapperAbstract}}.
      \item Default value: \code{\link{MostSignificantGenesSignatureMapper}}.
    }
  }
}
\value{
Data frame. Columns: \code{drug}, \code{connectivity_score}, \code{p.value}, \code{adj.p.value}, \code{disease} (optional), \code{disease_signature_type}, \code{drug_perturbation_time} (optional).
}
\examples{
rna_data <- matrix(
  c(
    6.930737, 6.643856, 5.247928, 7.169925, 7.303781, 6.375039, 6.108524, 7.055282,
    6.554589, 6.741467, 7.721099, 6.247928, 7.139551, 6.569856, 5.554589, 6.392317,
    6.643856, 5.392317, 7.348728, 7.491853, 6.044394, 5.700440, 6.169925, 5.247928,
    5.954196, 6.672425, 6.614710, 5.169925, 6.988685, 7.357552, 6.954196, 6.285402
  ),
  nrow = 8,
  ncol = 4,
  dimnames = list(
    c(780, 7849, 2049, 2101, 8717, 10594, 826, 11224),
    c("GSM1", "GSM2", "GSM3", "GSM4")
  )
)

# rna_data =
# GeneID   GSM1        GSM2        GSM3        GSM4
# -----------------------------------------------------
# 780      6.930737    6.554589    6.643856    5.954196
# 7849     6.643856    6.741467    5.392317    6.672425
# 2049     5.247928    7.721099    7.348728    6.614710
# 2101     7.169925    6.247928    7.491853    5.169925
# 8717     7.303781    7.139551    6.044394    6.988685
# 10594    6.375039    6.569856    5.700440    7.357552
# 826      6.108524    5.554589    6.169925    6.954196
# 11224    7.055282    6.392317    5.247928    6.285402


sample_01_map <- "1X01"

# How the map is applied:
#          1          X          0          1
# GeneID   GSM1       GSM2       GSM3       GSM4
# 780      6.930737   6.554589   6.643856   5.954196
# ...
#
#
# GSM1, GSM4 = IPF; GSM3 = control; GSM2 = excluded

drug_signatures <- data.frame(
  name = c("A-23187", "A-443644", "AG-490", "AG-494", "AG-957", "AM-404"),
  signature_reference = c("dge_dir/A-23187.Rds", "dge_dir/A-443644.Rds", "dge_dir/AG-490.Rds",
  "dge_dir/AG-494.Rds", "dge_dir/AG-957.Rds", "dge_dir/AM-404.Rds")
)
drugs_genes <- c(780, 7849, 2049, 2101, 8717, 10594, 826, 11224, 6158)
random_distribution_size <- 10^5
disease_name <- "IPF"
drug_perturbation_time <- "6h"
filter_by_protein_coding <- FALSE
parallel_computation <- TRUE
signature_mapper_parameter <- 8

dichotomicDrugRepurpose <- DichotomicDrugRepurpose$new()
result <- dichotomicDrugRepurpose$compute(
  rna_data, sample_01_map, drug_signatures, drugs_genes, random_distribution_size, disease_name,
  drug_perturbation_time, filter_by_protein_coding, parallel_computation,
  signature_mapper_parameter
)

# output (p.value and adj.p.value columns not shown):
# drug        connectivity_score   disease   disease_signature_type       drug_perturbation_time
# ----------------------------------------------------------------------------------------------
# A-23187     0.0006964073         IPF       8 MostSignificantGenes       6h
# A-443644   -0.0753171062         IPF       8 MostSignificantGenes       6h
# AG-490      0.0047974725         IPF       8 MostSignificantGenes       6h
# AG-494      0.3687839200         IPF       8 MostSignificantGenes       6h
# AG-957     -0.2329153916         IPF       8 MostSignificantGenes       6h
# AM-404      0.4272237341         IPF       8 MostSignificantGenes       6h
}
