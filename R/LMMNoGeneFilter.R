LMMNoGeneFilter <- R6Class(
  "LMMNoGeneFilter",
  inherit = LMMGeneFilterAbstract,
  public = list(
    filter = function(rna_data, rna_metadata, random_effect_column_names = NA, sample_status_column_name = NA) {
      rna_data_metadata <- list()
      rna_data_metadata$rna_data <- rna_data
      rna_data_metadata$rna_metadata <- rna_metadata
      return(rna_data_metadata)
    }
  )
)
