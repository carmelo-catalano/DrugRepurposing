ZhangDiseaseSignatureDrugListConnectivityScore <- R6Class(
  "ZhangDiseaseSignatureDrugListConnectivityScore",
  public = list(
    initialize = function(zhangConnectivityScoreListApplyer) {
      if (!"ZhangConnectivityScoreListApplyerAbstract" %in% class(zhangConnectivityScoreListApplyer)) {
        stop("incompatible parameter type: the class type of zhangConnectivityScoreListApplyer must be a subclass of ZhangConnectivityScoreListApplyerAbstract")
      }
      private$downregulatedGeneFilter <- DownregulatedGeneFilter$new()
      private$upregulatedGeneFilter <- UpregulatedGeneFilter$new()
      private$zhangConnectivityScoreListApplyer <- zhangConnectivityScoreListApplyer
      private$zhangRandomConnectivityScoreDistribution <- ZhangRandomConnectivityScoreDistribution$new()
      private$diseaseDrugListConnectivityScoreMapper <- DiseaseDrugListConnectivityScoreMapper$new()
    },
    compute = function(disease_signature, drug_signatures, n_drug_signatures_genes,
                       random_distribution_size = 10^5, disease_name = NA,
                       disease_signature_type = NA, drug_perturbation_time = NA
    ) {
      # disease_signature example:
      #         estimate
      # 780     -13,1465
      # 2197    -12,9753
      # 51493   10,4324
      # estimate = t value, row names = gene id

      # Example of drug_signatures where the signature_reference column contains filenames.
      # name         signature_reference
      # ethisterone  drugs/ethisterone.Rds
      # ethoprop     drugs/ethoprop.Rds
      # ethotoin     drugs/ethotoin.Rds

      startTime <- Sys.time()
      dgrpLogger$log(sprintf("start connectivity score computation by Zhang Algorithm"))
      disease_signature_down_regulated_genes <- private$downregulatedGeneFilter$filter(disease_signature)
      disease_signature_up_regulated_genes <- private$upregulatedGeneFilter$filter(disease_signature)
      # The null hypothesis distribution depends only on the number of genes of the two signatures, so
      # it is generated once and reused for every drug of the list.
      random_connectivity_score_distribution <-
        private$
          zhangRandomConnectivityScoreDistribution$
          compute(
          n_disease_signature_genes = dim(disease_signature_down_regulated_genes)[1] + dim(disease_signature_up_regulated_genes)[1],
          n_drug_signature_genes = n_drug_signatures_genes,
          random_distribution_size = random_distribution_size # 10^5
        )
      connectivity_score_matrix <- private$
        zhangConnectivityScoreListApplyer$
        compute(disease_signature_down_regulated_genes, disease_signature_up_regulated_genes, drug_signatures, random_connectivity_score_distribution)
      connectivity_scores <- private$
        diseaseDrugListConnectivityScoreMapper$
        map(connectivity_score_matrix, disease_name, disease_signature_type, drug_perturbation_time)
      totalTime <- Sys.time() - startTime
      dgrpLogger$log(sprintf("end connectivity score computation by Zhang Algorithm: time: %s %s", totalTime, attr(totalTime, "units")))
      return(connectivity_scores)
    }
  ),
  private = list(
    downregulatedGeneFilter = NA,
    upregulatedGeneFilter = NA,
    zhangConnectivityScoreListApplyer = NA,
    zhangRandomConnectivityScoreDistribution = NA,
    diseaseDrugListConnectivityScoreMapper = NA
  )
)
