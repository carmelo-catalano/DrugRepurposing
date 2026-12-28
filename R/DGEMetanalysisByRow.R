DGEMetanalysisByRow <- R6Class(
  "DGEMetanalysisByRow",
  public = list(
    compute = function(dge_A_B) {
      rma_output <- rma(yi = c(dge_A_B$DE_log2_FC_A, dge_A_B$DE_log2_FC_B), sei = c(dge_A_B$std.error_A, dge_A_B$std.error_B))
      dge_A_B[c("DE_log2_FC_A_B", "std.error_A_B", "t.value_A_B", "p.value_A_B")] <-
        c(rma_output$b[, 1], rma_output$se, rma_output$zval, rma_output$pval)
      return(dge_A_B)
    }
  )
)
