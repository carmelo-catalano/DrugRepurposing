\name{GeneIdSymbolConverter}
\alias{GeneIdSymbolConverter}
\title{Convert gene identifiers}
\description{
Converts genes between three types of identifiers: gene ID (NCBI Gene ID), gene symbol, and Ensembl gene ID.
\cr
The conversion uses one of the gene sets included in this package (directory \code{extdata/gene_sets}); see the constructor argument \code{gene_set}.
\cr
This class provides 6 methods:
\cr
1) idToSymbol(gene_id_list)\cr
Convert gene IDs to gene symbols.
\cr
2) symbolToId(gene_symbol_list)\cr
Convert gene symbols to gene IDs.
\cr
3) idToEnsemblId(gene_id_list)\cr
Convert gene IDs to Ensembl gene IDs.
\cr
4) ensemblIdToId(gene_ensembl_id_list)\cr
Convert Ensembl gene IDs to gene IDs.
\cr
5) ensemblIdToSymbol(gene_ensembl_id_list)\cr
Convert Ensembl gene IDs to gene symbols.
\cr
6) symbolToEnsemblId(gene_symbol_list)\cr
Convert gene symbols to Ensembl gene IDs.
}
\usage{
geneIdSymbolConverter <- GeneIdSymbolConverter$new(gene_set)
geneIdSymbolConverter$idToSymbol(gene_id_list)
geneIdSymbolConverter$symbolToId(gene_symbol_list)
geneIdSymbolConverter$idToEnsemblId(gene_id_list)
geneIdSymbolConverter$ensemblIdToId(gene_ensembl_id_list)
geneIdSymbolConverter$ensemblIdToSymbol(gene_ensembl_id_list)
geneIdSymbolConverter$symbolToEnsemblId(gene_symbol_list)
}
\arguments{
  \item{gene_id_list}{
    Gene IDs to convert (e.g., \code{"2049"}).
    \itemize{
      \item Type: \code{vector} of \code{character} or \code{numeric}.
    }
  }
  \item{gene_symbol_list}{
    Gene symbols to convert (e.g., \code{"EPHB3"}). The comparison is case-sensitive.
    \itemize{
      \item Type: \code{vector} of \code{character}.
    }
  }
  \item{gene_ensembl_id_list}{
    Ensembl gene IDs to convert, without the version suffix (e.g., \code{"ENSG00000182580"}).
    \itemize{
      \item Type: \code{vector} of \code{character}.
    }
  }
  \item{gene_set (constructor argument)}{
    Name of the gene set used for the conversion. Available gene sets:
    \itemize{
      \item \code{"Human_GRCh38.p13"}: genes of the human genome assembly GRCh38.p13.
      \item \code{"LINCS"}: genes of the \link{LINCS} archive.
      \item \code{"hgnc"}: genes of the HGNC (HUGO Gene Nomenclature Committee) database.
    }
    \itemize{
      \item Type: \code{character}.
      \item Default value: \code{"Human_GRCh38.p13"}.
    }
  }
}
\value{
Vector of type \code{character} with the same length and order as the input.
\cr
If a gene is not found in the gene set, the corresponding element is \code{NA}.
\cr
If a gene is found but the gene set does not contain its Ensembl gene ID, \code{idToEnsemblId} and \code{symbolToEnsemblId}
return an empty string (\code{""}).
\cr
If an identifier is associated with more than one gene, only the first match is returned.
}
\examples{
geneIdSymbolConverter <- GeneIdSymbolConverter$new()

geneIdSymbolConverter$idToSymbol(c("2049", "2101", "8717"))
# Output:
# [1] "EPHB3" "ESRRA" "TRADD"

geneIdSymbolConverter$symbolToId(c("EPHB3", "ESRRA", "unknown_gene"))
# Output:
# [1] "2049" "2101" NA

geneIdSymbolConverter$idToEnsemblId(c("2049", "2101"))
# Output:
# [1] "ENSG00000182580" "ENSG00000173153"

geneIdSymbolConverter$ensemblIdToSymbol(c("ENSG00000182580", "ENSG00000173153"))
# Output:
# [1] "EPHB3" "ESRRA"

# use the LINCS gene set
lincsGeneIdSymbolConverter <- GeneIdSymbolConverter$new("LINCS")
lincsGeneIdSymbolConverter$idToSymbol("2049")
# Output:
# [1] "EPHB3"
}
