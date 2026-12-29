
ZhangConnectivityScoreByDrugDGEWithPValue <- R6Class(
  "ZhangConnectivityScoreByDrugDGEWithPValue",
  public = list(
    initialize = function() {
      private$zhangConnectivityScoreByDrugDGE <- ZhangConnectivityScoreByDrugDGE$new()
      private$zhangConnectivityScorePValue <- ZhangConnectivityScorePValue$new()
    },
    compute = function(disease_signature_down_regulated_genes, disease_signature_up_regulated_genes, drug_signature, random_connectivity_score_distribution) {
      connectivity_score <- private$zhangConnectivityScoreByDrugDGE$compute(disease_signature_down_regulated_genes, disease_signature_up_regulated_genes, drug_signature)
      return(c(connectivity_score, private$zhangConnectivityScorePValue$compute(connectivity_score, random_connectivity_score_distribution)))
    }
  ),
  private = list(
    zhangConnectivityScoreByDrugDGE = NA,
    zhangConnectivityScorePValue = NA
  )
)
