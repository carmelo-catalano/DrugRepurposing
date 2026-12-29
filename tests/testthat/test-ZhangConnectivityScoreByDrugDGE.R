library(testthat)

# setup
sut <- ZhangConnectivityScoreByDrugDGE$new()
drugSignatureLoader <- DrugSignatureLoaderByFilename$new("t.value_6h")
diseaseSignatureEstimateMapper <- DiseaseSignatureEstimateMapper$new()
downregulatedGeneFilter <- DownregulatedGeneFilter$new()
upregulatedGeneFilter <- UpregulatedGeneFilter$new()

# given
drug_signature <- drugSignatureLoader$load(absolute_path_filename("unit_test_data/connectivity_score/drug_dge/AG-957.Rds"))
disease_signature <- absolute_path_readRDS("unit_test_data/connectivity_score/ipf_dge.Rds")
disease_signature <- subset(disease_signature, gene_id %in% drug_signature$gene_id)
disease_signature$abs_t.value <- abs(disease_signature$t.value)
disease_signature <- disease_signature[order(disease_signature$abs_t.value, decreasing = T),]
disease_signature <- disease_signature[1:150, , drop = FALSE]

disease_signature <- diseaseSignatureEstimateMapper$map(disease_signature)
disease_up_regulated_genes <- upregulatedGeneFilter$filter(disease_signature)
disease_down_regulated_genes <- downregulatedGeneFilter$filter(disease_signature)

# when
result <- sut$compute(disease_down_regulated_genes, disease_up_regulated_genes, drug_signature)

# then
test_that("test-ZhangConnectivityScoreByDrugDGE", {
   expect_equal(result, 0.017349373731373)
}
)
