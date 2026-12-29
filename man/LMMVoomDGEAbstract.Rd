\name{LMMVoomDGEAbstract}
\alias{LMMVoomDGEAbstract}
\title{Base class for LMMVoomDGE implementations}
\description{
Base class for \code{LMMVoomDGE} implementations.
\cr
The derived class computes a voom LMM differential gene expression.
\cr
This package provides four implementations: \code{LMMVoomDGEDream}, \code{LMMVoomDGEDreamWithEBayes}, \code{LMMVoomDGEJulia}, and \code{LMMVoomDGELmer}.
}
\usage{
LMMVoomDGEImpl <- R6Class(
  "LMMVoomDGEImpl",
  inherit = LMMVoomDGEAbstract,
  public = list(
    compute = function(rna_seq_data, rna_seq_metadata, formula, filter_by_protein_coding) {
      # do something
    }
  )
)
}

\arguments{
  \item{rna_seq_data}{
    Table of RNA-Seq data. Each column represents an RNA-Seq sample, and each row corresponds to a gene.
    \cr
    Row names are gene IDs; column names are sample IDs.
    \cr
    This package has been tested on Illumina RNA-Seq data downloaded from \url{https://www.ncbi.nlm.nih.gov/}.
    \cr
    See example in \code{LMMVoomDGEDream}.
    \itemize{
      \item Type: \code{data.frame}.
    }
  }
  \item{rna_seq_metadata}{
    RNA-Seq metadata table associated with the RNA-Seq data table.\cr
    The metadata contain the control/altered state of the samples, along with additional conditions (e.g., sample origin).\cr
    For each RNA-Seq sample column in the RNA-Seq data table, there must be a corresponding row in the \code{rna_seq_metadata} table.\cr
    The rows of \code{rna_seq_metadata} must be in the same order as the columns of \code{rna_seq_data}.\cr
    The status column must be a factor, and the first level of the factor must correspond to the \code{"control"} state.\cr
    This package has been tested on Illumina RNA-Seq data downloaded from \url{https://www.ncbi.nlm.nih.gov/}.
    \itemize{
      \item Type: \code{data.frame}.
    }
  }
  \item{formula}{
    The formula for LMM computation. The formula includes fixed effects and random effects to account
    for all the conditions under which the RNA experiments were performed.
    \itemize{
      \item Type: \code{R formula}.
    }
  }
  \item{filter_by_protein_coding}{
    If \code{TRUE}, non-protein-coding genes are removed from the analysis.
    \itemize{
      \item Type: \code{boolean}.
      \item Default value: \code{FALSE} (in the derived classes provided by this package).
    }
  }
}
\value{
Data frame. Columns: \code{gene_id}, \code{DE_log2_FC}, \code{std.error}, \code{t.value}, \code{p.value}, \code{adj.p.value}.
\cr
The \code{lmer} implementation does not return \code{p.value} and \code{adj.p.value}.
}
\examples{
LMMVoomDGEImpl <- R6Class(
  "LMMVoomDGEImpl",
  inherit = LMMVoomDGEAbstract,
  public = list(
    compute = function(rna_seq_data, rna_seq_metadata, formula, filter_by_protein_coding) {
      # do something
    }
  )
)
}
