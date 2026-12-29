library(testthat)

# setup
sut <- ZhangConnectivityScorePValue$new()

# given
# 10 random connectivity scores, 4 of which have an absolute value not lower than 0.5
random_connectivity_score_distribution <- c(-0.8, -0.5, -0.3, -0.2, -0.1, 0.1, 0.2, 0.4, 0.6, 0.7)

# then
test_that("test-ZhangConnectivityScorePValue", {
   expect_equal(sut$compute(0.5, random_connectivity_score_distribution), 0.4)
   # the p-value is two-tailed, so it does not depend on the sign of the connectivity score
   expect_equal(sut$compute(-0.5, random_connectivity_score_distribution), 0.4)
   # a connectivity score of 0 is never more extreme than a random one
   expect_equal(sut$compute(0, random_connectivity_score_distribution), 1)
   # no random connectivity score is as extreme as the maximum one
   expect_equal(sut$compute(1, random_connectivity_score_distribution), 0)
   expect_equal(sut$compute(-1, random_connectivity_score_distribution), 0)
   expect_error(sut$compute(NA, random_connectivity_score_distribution),
                "the connectivity_score must be a number")
   expect_error(sut$compute(0.5, numeric(0)),
                "the random_connectivity_score_distribution must be a non empty numeric vector")
}
)
