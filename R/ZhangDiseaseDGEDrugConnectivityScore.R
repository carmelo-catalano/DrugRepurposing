ZhangDiseaseDGEDrugConnectivityScore <- R6Class(
  "ZhangDiseaseDGEDrugConnectivityScore",
  public = list(
    initialize = function(dgeToSignatureMapper = NA) {
      if (!obj_is_na(dgeToSignatureMapper)) {
        if (!"DGEToSignatureMapperAbstract" %in% class(dgeToSignatureMapper))
          stop("incompatible parameter type: the class type of dgeToSignatureMapper must be a subclass of DGEToSignatureMapperAbstract")
        private$dgeToSignatureMapper <- dgeToSignatureMapper
      }else {
        private$dgeToSignatureMapper <- MostSignificantGenesSignatureMapper$new()
      }
      private$zhangConnectivityScoreByDrugDGE <- ZhangConnectivityScoreByDrugDGE$new()
      private$downregulatedGeneFilter <- DownregulatedGeneFilter$new()
      private$upregulatedGeneFilter <- UpregulatedGeneFilter$new()
      private$drugSignatureMapper <- DrugSignatureMapper$new()
      private$zhangRandomConnectivityScoreDistribution <- ZhangRandomConnectivityScoreDistribution$new()
      private$zhangConnectivityScorePValue <- ZhangConnectivityScorePValue$new()
    },
    compute = function(disease_dge, drug_dge, drug_dge_t_value_column_name = "t.value",
                       random_distribution_size = 10^5, compute_p_value = TRUE,
                       signature_mapper_parameter = NA
    ) {
      disease_dge <- subset(disease_dge, disease_dge$gene_id %in% drug_dge$gene_id)
      drug_signature <- subset(drug_dge, drug_dge$gene_id %in% disease_dge$gene_id)
      drug_signature <- private$drugSignatureMapper$map(drug_signature, drug_dge_t_value_column_name)
      disease_signature <- private$dgeToSignatureMapper$map(disease_dge, signature_mapper_parameter)
      disease_signature_down_regulated_genes <- private$downregulatedGeneFilter$filter(disease_signature)
      disease_signature_up_regulated_genes <- private$upregulatedGeneFilter$filter(disease_signature)
      connectivity_score <- private$
        zhangConnectivityScoreByDrugDGE$
        compute(disease_signature_down_regulated_genes, disease_signature_up_regulated_genes, drug_signature)
      if (compute_p_value) {
        # The null hypothesis distribution does not depend on the direction of the disease signature
        # genes, so it only needs their total number.
        random_connectivity_score_distribution <-
          private$
            zhangRandomConnectivityScoreDistribution$
            compute(
            n_disease_signature_genes = dim(disease_signature_down_regulated_genes)[1] + dim(disease_signature_up_regulated_genes)[1],
            n_drug_signature_genes = dim(drug_signature)[1],
            random_distribution_size = random_distribution_size # 10^5
          )
        p.value <- private$zhangConnectivityScorePValue$compute(connectivity_score, random_connectivity_score_distribution)
        connectivity_score <- c(connectivity_score, p.value)
      }
      return(connectivity_score)
    }
  ),
  private = list(
    dgeToSignatureMapper = NA,
    downregulatedGeneFilter = NA,
    upregulatedGeneFilter = NA,
    drugSignatureMapper = NA,
    zhangConnectivityScoreByDrugDGE = NA,
    zhangRandomConnectivityScoreDistribution = NA,
    zhangConnectivityScorePValue = NA
  )
)
