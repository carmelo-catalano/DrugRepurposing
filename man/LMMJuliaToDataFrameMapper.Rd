\name{LMMJuliaToDataFrameMapper}
\alias{LMMJuliaToDataFrameMapper}
\title{Maps the output of LMMJulia to a data frame}
\description{
Maps the output of \code{LMMJulia} to a \code{data frame}. Since the output of a Julia call is an R environment, it needs to be mapped.
\cr
When the LMM fixed effect assumes more than two values, the \link{DGE} is computed for
each value of the fixed effect except for the control state. In this case,
\code{lmm_fixed_effect_column_name} and \code{lmm_fixed_effect_new_column_name} should be specified.
\cr
This class is derived from \code{LMMToDataFrameMapperAbstract}.
\cr
To use this function, the Julia environment must be installed on the system.
}
\usage{
lmmJuliaToDataFrameMapper <- LMMJuliaToDataFrameMapper$new()
lmmJuliaToDataFrameMapper$map(LMM_output, gene_id, lmm_fixed_effect_column_name, lmm_fixed_effect_new_column_name)
}
\arguments{
  \item{LMM_output}{
    Output of julia_call.
    \itemize{
      \item Type: \code{R environment}.
    }
  }
  \item{gene_id}{
    Gene id. If specified, it is added to the output table. The column is populated with the value of \code{gene_id}.
    \cr
    It is not used for the computation.
    \itemize{
      \item Type: \code{character}.
      \item Default value: \code{NA}.
    }
  }
  \item{lmm_fixed_effect_column_name}{
    The name of the field in \code{LMM_output} that contains the type of RNA analysis sample (e.g., "tissue_type"). This represents the fixed effect.
    It is not necessary when the fixed effect has only two values.
    \itemize{
      \item Type: \code{character}.
      \item Default value: \code{NA}.
    }
  }
  \item{lmm_fixed_effect_new_column_name}{
    If \code{lmm_fixed_effect_column_name} is specified, this argument defines the output column name that contains the values of the fixed effect (\code{lmm_fixed_effect_column_name} in \code{LMM_output}).
    \itemize{
      \item Type: \code{character}.
      \item Default value: \code{NA} (\code{lmm_fixed_effect_column_name} is used).
    }
  }
}
\value{
Data frame. Columns: \code{lmm_fixed_effect_new_column_name} (optional), \code{gene_id} (optional), \code{DE_log2_FC}, \code{std.error}, \code{t.value}, \code{p.value}, \code{adj.p.value} (only if \code{lmm_fixed_effect_column_name} is specified).
}
\examples{
# For a complete example see LMMJulia

LMM_output <- new.env() # R environment
gene_id <- "DDR1"
lmm_fixed_effect_column_name <- "pert_iname"
lmm_fixed_effect_new_column_name <- "drug"
lmmJuliaToDataFrameMapper <- LMMJuliaToDataFrameMapper$new()
lmmJuliaToDataFrameMapper$map(LMM_output, gene_id, lmm_fixed_effect_column_name, lmm_fixed_effect_new_column_name)
# Output example:
# drug                        gene_id   DE_log2_FC   std.error   t.value      p.value     adj.p.value
# ----------------------------------------------------------------------------------------
# pert_iname: AM-251          DDR1      -0.600250    0.7667697   -0.7828296   0.4337272   0.9114472
# pert_iname: AM-404          DDR1      -0.290125    0.7667697   -0.3783731   0.7051535   0.9114472
# pert_iname: AM-580          DDR1      -0.085275    0.7667697   -0.1112133   0.9114472   0.9114472
}
