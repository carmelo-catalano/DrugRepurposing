### Connection strength score taken from: Zhang S.D. and Gant T.W. "A simple and robust method for
### connecting small-molecule drugs using gene-expression signatures". BMC Bioinformatics 2008, 9:258.
# All 3 arguments are data.frames
# disease_signature_down_regulated_genes and disease_signature_up_regulated_genes both have 1 column, called 'gene_id'
# drug_signature has 2 columns called 'gene_id' and 'estimate'

ZhangConnectivityScoreByDrugDGE <- R6Class(
  "ZhangConnectivityScoreByDrugDGE",
  public = list(
    compute = function(disease_signature_down_regulated_genes, disease_signature_up_regulated_genes, drug_signature) {
      if (!is.data.frame(drug_signature) || !all(c("gene_id", "estimate") %in% colnames(drug_signature)))
        stop("the drug_signature must be a data.frame with the gene_id and the estimate columns")

      down_regulated_gene_ids <- private$gene_ids(disease_signature_down_regulated_genes, "disease_signature_down_regulated_genes")
      up_regulated_gene_ids <- private$gene_ids(disease_signature_up_regulated_genes, "disease_signature_up_regulated_genes")

      # The disease signature is the query signature. It is unordered, so every up-regulated gene gets
      # the value +1 and every down-regulated gene gets the value -1 (equation 3 of the paper).
      disease_signature_gene_ids <- c(up_regulated_gene_ids, down_regulated_gene_ids)
      disease_signature_values <- c(rep(1, length(up_regulated_gene_ids)), rep(-1, length(down_regulated_gene_ids)))

      n_disease_signature_genes <- length(disease_signature_gene_ids)
      n_drug_signature_genes <- nrow(drug_signature)
      if (n_disease_signature_genes == 0)
        stop("the disease signature must contain at least one gene")
      if (anyDuplicated(disease_signature_gene_ids) != 0)
        stop("the same gene_id cannot be both up-regulated and down-regulated in the disease signature")
      if (n_disease_signature_genes > n_drug_signature_genes)
        stop("the disease signature cannot contain more genes than the drug signature")

      # The drug signature is the reference profile. Its genes are ranked by increasing absolute value of
      # the estimate, so that the most differentially expressed gene gets the rank n_drug_signature_genes
      # and the least differentially expressed gene gets the rank 1. The sign of the rank is the direction
      # of the regulation.
      drug_signature_signed_ranks <- rank(abs(drug_signature$estimate)) * sign(drug_signature$estimate)
      names(drug_signature_signed_ranks) <- as.character(drug_signature$gene_id)

      # Maximum connection strength reachable by an unordered signature of n_disease_signature_genes genes:
      # the sum of the highest absolute ranks of the reference profile (equation 3 of the paper).
      maximum_connection_strength <-
        sum(sort(abs(drug_signature_signed_ranks), decreasing = TRUE)[1:n_disease_signature_genes])
      if (maximum_connection_strength == 0)
        stop("the drug signature estimates are all zero, the connectivity score is not defined")

      # Connection strength (equation 1 of the paper). The genes of the disease signature that are missing
      # from the drug signature give no contribution, but they are still counted by the normalization.
      connection_strength <-
        sum(disease_signature_values * drug_signature_signed_ranks[as.character(disease_signature_gene_ids)], na.rm = TRUE)

      # Normalized connection strength, ranging from -1 to +1 (equation 4 of the paper).
      connectivity_score <- connection_strength / maximum_connection_strength
      return(connectivity_score)
    }
  ),
  private = list(
    gene_ids = function(disease_signature_genes, parameter_name) {
      if (!is.data.frame(disease_signature_genes) || !"gene_id" %in% colnames(disease_signature_genes))
        stop(sprintf("the %s must be a data.frame with the gene_id column", parameter_name))
      return(disease_signature_genes$gene_id)
    }
  )
)
