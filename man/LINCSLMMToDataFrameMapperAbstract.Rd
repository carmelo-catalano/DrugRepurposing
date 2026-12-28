\name{LINCSLMMToDataFrameMapperAbstract}
\alias{LINCSLMMToDataFrameMapperAbstract}
\title{Base class for mapping LINCS LMM output to a data frame}
\description{
Base class for mapping the output of a \link{LINCS} LMM computation to a \code{data frame}, enabling easy usage with functions in this package.
\cr
When the LMM fixed effect assumes more than two values, the \link{DGE} is computed for
each value of the fixed effect except for the control state. In this case,
\code{lmm_fixed_effect_column_name} and \code{lmm_fixed_effect_new_column_name} should be specified.
\cr
\code{LINCSLMMToDataFrameMapperAbstract} is also used as a base class for the \code{lmmToDataFrameMapper}
constructor parameter in the \code{LINCSLMMDGEByGene} class.
This package provides two implementations: \code{LINCSLMMJuliaToDataFrameMapper} and \code{LINCSLMMLmerToDataFrameMapper}.
}
\usage{
LINCSLMMToDataFrameMapperImpl <- R6Class(
  "LINCSLMMToDataFrameMapperImpl",
  inherit = LINCSLMMToDataFrameMapperAbstract,
  public = list(
    map = function(LMM_output, gene_id, lmm_fixed_effect_column_name, lmm_fixed_effect_new_column_name, LINCS_drug_rename_column_name) {
      # do something
    }
  )
)
}
\arguments{
  \item{LMM_output}{
    Output of the LMM computation.
  }
  \item{gene_id}{
    Gene id. If specified, it is added to the output table. The column is populated with the value of \code{gene_id}.
    \cr
    It is not used for the computation.
    \itemize{
      \item Type: \code{character}.
    }
  }
  \item{lmm_fixed_effect_column_name}{
    This field is needed when the fixed effect assumes more than two values.
    \code{lmm_fixed_effect_column_name} specifies the name of the fixed effect of the LMM.
    \itemize{
      \item Type: \code{character}.
      \item Default value: \code{NA} (in the derived classes provided by this package).
    }
  }
  \item{lmm_fixed_effect_new_column_name}{
    When the \code{LMM} fixed effect assumes more than two values, the \link{DGE} is computed for
    each value of the fixed effect except for the control state.
    \cr
    \code{lmm_fixed_effect_new_column_name} specifies the name of the output column that contains the values of the fixed effect
    (e.g., the drug names).
    \cr
    If \code{lmm_fixed_effect_new_column_name = NA}, then \code{lmm_fixed_effect_column_name} will be used.
    \cr
    This field is needed when the fixed effect assumes more than two values.
    \itemize{
      \item Type: \code{character}.
      \item Default value: \code{NA} (in the derived classes provided by this package).
    }
  }
  \item{LINCS_drug_rename_column_name}{
    In the LMM output, the drug names are prefixed by the name of the fixed effect, "pert_iname".
    This prefix is removed. Set this argument to \code{NA} to keep the prefix, or change it if the fixed effect has a different name.
    \itemize{
      \item Type: \code{character}.
      \item Default value: \code{"pert_iname"} (in the derived classes provided by this package).
    }
  }
}
\value{
\code{Data frame}. Columns: \code{lmm_fixed_effect_new_column_name} (optional), \code{gene_id} (optional), \code{DE_log2_FC}, \code{std.error}, \code{t.value}, \code{p.value}, \code{adj.p.value}.
}
\examples{
LINCSLMMToDataFrameMapperImpl <- R6Class(
  "LINCSLMMToDataFrameMapperImpl",
  inherit = LINCSLMMToDataFrameMapperAbstract,
  public = list(
    map = function(LMM_output, gene_id = NA, lmm_fixed_effect_column_name, lmm_fixed_effect_new_column_name, LINCS_drug_rename_column_name = 'pert_iname') {
      # do something
    }
  )
)
}
