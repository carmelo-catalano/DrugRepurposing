library(testthat)

# setup
sut <- ZhangRandomConnectivityScoreDistribution$new()

# given
random_distribution_size <- 10000

# when
set.seed(1)
result <- sut$compute(n_disease_signature_genes = 5,
                      n_drug_signature_genes = 20,
                      random_distribution_size = random_distribution_size)
# With a single gene in both signatures the only gene of the drug signature is always drawn, and it
# has the maximum signed rank, so the score is the random direction of the gene itself.
single_gene_result <- sut$compute(n_disease_signature_genes = 1,
                                  n_drug_signature_genes = 1,
                                  random_distribution_size = 100)

# then
test_that("test-ZhangRandomConnectivityScoreDistribution", {
   expect_equal(length(result), random_distribution_size)
   # the connectivity score always ranges from -1 to +1
   expect_true(all(abs(result) <= 1))
   # the distribution is symmetric around zero, because the random signatures have random directions
   expect_equal(mean(result), 0, tolerance = 0.01)
   expect_equal(median(result), 0)
   # with one gene in both signatures the score is either -1 or +1
   expect_setequal(unique(single_gene_result), c(-1, 1))
   expect_error(sut$compute(0, 20, 100),
                "the n_disease_signature_genes must be a number greater than or equal to 1")
   expect_error(sut$compute(5, 20, NA),
                "the random_distribution_size must be a number greater than or equal to 1")
   expect_error(sut$compute(21, 20, 100),
                "the disease signature cannot contain more genes than the drug signature")
}
)
