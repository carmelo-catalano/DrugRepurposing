library(testthat)

# setup
sut <- ZhangConnectivityScoreByDrugDGE$new()

# given
disease_signature_down_regulated_genes <- data.frame(gene_id = c(1, 2, 18))
disease_signature_up_regulated_genes <- data.frame(gene_id = c(3, 17))
drug_signature <- data.frame(gene_id = c(1, 2, 3, 9, 10, 17, 18),
                             estimate = c(1.13360404, 0.41307894, -1.08978928, 0.93707215, -1.22276393, 0.79162811, -0.59307306))

# The signed ranks of the drug signature are 6, 1, -5, 4, -7, 3 and -2.
# The connection strength is -5 + 3 - 6 - 1 + 2 = -7 and the maximum connection strength
# of an unordered signature of 5 genes is 7 + 6 + 5 + 4 + 3 = 25, so the score is -7 / 25.

# when
result <- sut$compute(disease_signature_down_regulated_genes, disease_signature_up_regulated_genes, drug_signature)

# then
test_that("test-ZhangConnectivityScoreByDrugDGE2", {
   expect_equal(result, -0.28)
}
)
