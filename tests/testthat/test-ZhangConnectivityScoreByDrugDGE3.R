library(testthat)

# setup
sut <- ZhangConnectivityScoreByDrugDGE$new()

# given
drug_signature <- data.frame(gene_id = c(1, 2, 3, 4, 5), estimate = c(5, 4, 3, -2, -1))
same_direction_disease_signature_down_regulated_genes <- data.frame(gene_id = c(4, 5))
same_direction_disease_signature_up_regulated_genes <- data.frame(gene_id = c(1, 2, 3))
opposite_direction_disease_signature_down_regulated_genes <- same_direction_disease_signature_up_regulated_genes
opposite_direction_disease_signature_up_regulated_genes <- same_direction_disease_signature_down_regulated_genes
no_gene <- data.frame(gene_id = numeric(0))

# when
same_direction_result <- sut$compute(same_direction_disease_signature_down_regulated_genes,
                                     same_direction_disease_signature_up_regulated_genes,
                                     drug_signature)
opposite_direction_result <- sut$compute(opposite_direction_disease_signature_down_regulated_genes,
                                         opposite_direction_disease_signature_up_regulated_genes,
                                         drug_signature)
# The gene 99 is missing from the drug signature: it gives no contribution to the connection
# strength, but it is still counted by the normalization, hence 5 / (5 + 4).
missing_gene_result <- sut$compute(no_gene, data.frame(gene_id = c(1, 99)), drug_signature)

# then
test_that("test-ZhangConnectivityScoreByDrugDGE3", {
   expect_equal(same_direction_result, 1)
   expect_equal(opposite_direction_result, -1)
   expect_equal(missing_gene_result, 5 / 9)
}
)
