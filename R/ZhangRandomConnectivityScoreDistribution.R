### Random connectivity score distribution of the null hypothesis, computed by the procedure 1 of:
### Zhang S.D. and Gant T.W. "A simple and robust method for connecting small-molecule drugs
### using gene-expression signatures". BMC Bioinformatics 2008, 9:258.

ZhangRandomConnectivityScoreDistribution <- R6Class(
  "ZhangRandomConnectivityScoreDistribution",
  public = list(
    compute = function(n_disease_signature_genes, n_drug_signature_genes, random_distribution_size) {
      private$validate_positive_integer(n_disease_signature_genes, "n_disease_signature_genes")
      private$validate_positive_integer(n_drug_signature_genes, "n_drug_signature_genes")
      private$validate_positive_integer(random_distribution_size, "random_distribution_size")
      if (n_disease_signature_genes > n_drug_signature_genes)
        stop("the disease signature cannot contain more genes than the drug signature")

      # Maximum connection strength reachable by an unordered signature of n_disease_signature_genes
      # genes on a drug signature of n_drug_signature_genes genes (equation 3 of the paper).
      maximum_connection_strength <- sum(n_drug_signature_genes - seq_len(n_disease_signature_genes) + 1)

      # Procedure 1 of the paper: every random signature is made of n_disease_signature_genes genes
      # drawn without replacement from the drug signature, each one up-regulated or down-regulated
      # with the same probability. The absolute value of the signed rank of a drawn gene is therefore
      # drawn without replacement from 1 to n_drug_signature_genes, and its sign is random.
      # The distribution depends only on the number of genes of the two signatures, not on the
      # estimates of the drug signature, so it can be reused for every drug whose signature covers
      # the same number of genes.
      output <- numeric(random_distribution_size)
      for (i in 1:random_distribution_size) {
        output[i] <- sum(
          sample.int(n_drug_signature_genes, n_disease_signature_genes) *
            sample(c(-1, 1), n_disease_signature_genes, replace = TRUE)
        )
      }
      return(output / maximum_connection_strength)
    }
  ),
  private = list(
    validate_positive_integer = function(value, parameter_name) {
      if (obj_is_na_or_NULL(value) || !is.numeric(value) || length(value) != 1 || value < 1)
        stop(sprintf("the %s must be a number greater than or equal to 1", parameter_name))
    }
  )
)
