library(testthat)

# setup
sut <- ZhangConnectivityScoreByDrugDGE$new()

# given
drug_signature <- data.frame(gene_id = c(1, 2, 3, 4, 5), estimate = c(5, 4, 3, -2, -1))
disease_signature_down_regulated_genes <- data.frame(gene_id = c(4, 5))
disease_signature_up_regulated_genes <- data.frame(gene_id = c(1, 2, 3))
no_gene <- data.frame(gene_id = numeric(0))

# then
test_that("test-ZhangConnectivityScoreByDrugDGE4", {
   expect_error(sut$compute(disease_signature_down_regulated_genes,
                            disease_signature_up_regulated_genes,
                            data.frame(gene_id = c(1, 2, 3, 4, 5))),
                "the drug_signature must be a data.frame with the gene_id and the estimate columns")
   expect_error(sut$compute(data.frame(down_regulated_gene_id = c(4, 5)),
                            disease_signature_up_regulated_genes,
                            drug_signature),
                "the disease_signature_down_regulated_genes must be a data.frame with the gene_id column")
   expect_error(sut$compute(no_gene, no_gene, drug_signature),
                "the disease signature must contain at least one gene")
   expect_error(sut$compute(data.frame(gene_id = 1), data.frame(gene_id = 1), drug_signature),
                "the same gene_id cannot be both up-regulated and down-regulated in the disease signature")
   expect_error(sut$compute(disease_signature_down_regulated_genes,
                            disease_signature_up_regulated_genes,
                            data.frame(gene_id = c(1, 2, 3), estimate = c(5, 4, 3))),
                "the disease signature cannot contain more genes than the drug signature")
   expect_error(sut$compute(no_gene, data.frame(gene_id = 1),
                            data.frame(gene_id = c(1, 2), estimate = c(0, 0))),
                "the drug signature estimates are all zero, the connectivity score is not defined")
}
)
