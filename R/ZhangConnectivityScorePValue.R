### Two-tailed p-value of the connection strength score, computed by the equation 5 of:
### Zhang S.D. and Gant T.W. "A simple and robust method for connecting small-molecule drugs
### using gene-expression signatures". BMC Bioinformatics 2008, 9:258.

ZhangConnectivityScorePValue <- R6Class(
  "ZhangConnectivityScorePValue",
  public = list(
    compute = function(connectivity_score, random_connectivity_score_distribution) {
      if (obj_is_na_or_NULL(connectivity_score) || !is.numeric(connectivity_score) || length(connectivity_score) != 1)
        stop("the connectivity_score must be a number")
      if (is.null(random_connectivity_score_distribution) ||
        !is.numeric(random_connectivity_score_distribution) ||
        length(random_connectivity_score_distribution) == 0)
        stop("the random_connectivity_score_distribution must be a non empty numeric vector")

      # Two-tailed p-value: the proportion of the random connectivity scores whose absolute value is
      # not lower than the absolute value of the observed connectivity score.
      p.value <- sum(abs(random_connectivity_score_distribution) >= abs(connectivity_score)) /
        length(random_connectivity_score_distribution)
      return(p.value)
    }
  )
)
