# Chevreul

## Basics

### Install `chevreulPlot`

`R` is an open-source statistical environment which can be easily
modified to enhance its functionality via packages.
*[chevreulPlot](https://bioconductor.org/packages/3.24/chevreulPlot)* is
a `R` package available via the [Bioconductor](http://bioconductor.org)
repository for packages. `R` can be installed on any operating system
from [CRAN](https://cran.r-project.org/) after which you can install
*[chevreulPlot](https://bioconductor.org/packages/3.24/chevreulPlot)* by
using the following commands in your `R` session:

\
`if`` ``(``!`[`requireNamespace`](https://rdrr.io/r/base/ns-load.html)`(``"BiocManager"``, quietly ``=`` ``TRUE``)``)`` ``{`\
`    `[`install.packages`](https://rdrr.io/r/utils/install.packages.html)`(``"BiocManager"``)`\
`}`\
\
`BiocManager``::`[`install`](https://bioconductor.github.io/BiocManager/reference/install.html)`(``"chevreulPlot"``)`

### Required knowledge

The
*[chevreulPlot](https://bioconductor.org/packages/3.24/chevreulPlot)*
package is designed for single-cell RNA sequencing data. The functions
included within this package are derived from other packages that have
implemented the infrastructure needed for RNA-seq data processing and
analysis. Packages that have been instrumental in the development of
*[chevreulPlot](https://bioconductor.org/packages/3.24/chevreulPlot)*
include, `Biocpkg("SummarizedExperiment")` and `Biocpkg("scater")`.

### Asking for help

`R` and `Bioconductor` have a steep learning curve so it is critical to
learn where to ask for help. The [Bioconductor support
site](https://support.bioconductor.org/) is the main resource for
getting help: remember to use the `chevreulPlot` tag and check [the
older posts](https://support.bioconductor.org/tag/chevreulPlot/).

## Quick start to using `chevreulPlot`

The `chevreulPlot` package contains functions to preprocess, cluster,
visualize, and perform other analyses on scRNA-seq data. It also
contains a shiny app for easy visualization and analysis of scRNA data.

`chvereul` uses SingelCellExperiment (SCE) object type (from
*[SingleCellExperiment](https://bioconductor.org/packages/3.24/SingleCellExperiment)*)
to store expression and other metadata from single-cell experiments.

This package features functions capable of:

- Performing Clustering at a range of resolutions and Dimensional
  reduction of Raw Sequencing Data.
- Visualizing scRNA data using different plotting functions.
- Integration of multiple datasets for consistent analyses.
- Cell cycle state regression and labeling.

\
\
[`library`](https://rdrr.io/r/base/library.html)`(`[`"chevreulPlot"`](https://github.com/whtns/chevreulPlot)`)`\
\
`# Load the data`\
[`data`](https://rdrr.io/r/utils/data.html)`(``"small_example_dataset"``)`

\
[`sessionInfo`](https://rdrr.io/r/utils/sessionInfo.html)`(``)`\
`#> R version 4.6.2 (2026-10-29)`\
`#> Platform: x86_64-pc-linux-gnu`\
`#> Running under: Ubuntu 26.04.1 LTS`\
`#> `\
`#> Matrix products: default`\
`#> BLAS:   /usr/lib/x86_64-linux-gnu/openblas-pthread/libblas.so.3 `\
`#> LAPACK: /usr/lib/x86_64-linux-gnu/openblas-pthread/libopenblasp-r0.3.32.so;  LAPACK version 3.12.0`\
`#> `\
`#> locale:`\
`#>  [1] LC_CTYPE=en_US.UTF-8       LC_NUMERIC=C              `\
`#>  [3] LC_TIME=en_US.UTF-8        LC_COLLATE=en_US.UTF-8    `\
`#>  [5] LC_MONETARY=en_US.UTF-8    LC_MESSAGES=en_US.UTF-8   `\
`#>  [7] LC_PAPER=en_US.UTF-8       LC_NAME=C                 `\
`#>  [9] LC_ADDRESS=C               LC_TELEPHONE=C            `\
`#> [11] LC_MEASUREMENT=en_US.UTF-8 LC_IDENTIFICATION=C       `\
`#> `\
`#> time zone: Etc/UTC`\
`#> tzcode source: system (glibc)`\
`#> `\
`#> attached base packages:`\
`#> [1] stats4    stats     graphics  grDevices utils     datasets  methods  `\
`#> [8] base     `\
`#> `\
`#> other attached packages:`\
`#>  [1] chevreulPlot_1.7.3          chevreulProcess_1.7.3      `\
`#>  [3] scater_1.42.0               ggplot2_4.0.5              `\
`#>  [5] scuttle_1.24.0              SingleCellExperiment_1.36.0`\
`#>  [7] SummarizedExperiment_1.44.1 Biobase_2.74.1             `\
`#>  [9] GenomicRanges_1.66.0        Seqinfo_1.4.0              `\
`#> [11] IRanges_2.48.0              S4Vectors_0.52.2           `\
`#> [13] BiocGenerics_0.60.1         generics_0.1.4             `\
`#> [15] MatrixGenerics_1.26.0       matrixStats_1.6.0          `\
`#> [17] BiocStyle_2.42.2           `\
`#> `\
`#> loaded via a namespace (and not attached):`\
`#>   [1] DBI_1.4.0                 gridExtra_2.3.1          `\
`#>   [3] rlang_1.3.0               magrittr_2.0.5           `\
`#>   [5] clue_0.3-69               GetoptLong_1.1.1         `\
`#>   [7] otel_0.3.0                compiler_4.6.2           `\
`#>   [9] RSQLite_3.54.1            DelayedMatrixStats_1.36.0`\
`#>  [11] png_0.1-9                 systemfonts_1.3.6        `\
`#>  [13] vctrs_0.7.4               stringr_1.6.0            `\
`#>  [15] crayon_1.5.3              pkgconfig_2.0.3          `\
`#>  [17] shape_1.4.6.1             fastmap_1.2.0            `\
`#>  [19] XVector_0.54.0            rmarkdown_2.32           `\
`#>  [21] ggbeeswarm_0.7.3          ragg_1.6.0               `\
`#>  [23] purrr_1.3.0               bit_4.6.0                `\
`#>  [25] xfun_0.63                 bluster_1.24.1           `\
`#>  [27] cachem_1.1.0              beachmat_2.30.0          `\
`#>  [29] jsonlite_2.0.0            blob_1.3.0               `\
`#>  [31] DelayedArray_0.40.1       BiocParallel_1.48.1      `\
`#>  [33] irlba_2.4.1               parallel_4.6.2           `\
`#>  [35] cluster_2.1.8.3           R6_2.6.1                 `\
`#>  [37] stringi_1.8.9             bslib_0.12.0             `\
`#>  [39] RColorBrewer_1.1-3        limma_4.0.1              `\
`#>  [41] jquerylib_0.1.4           iterators_1.0.14         `\
`#>  [43] Rcpp_1.1.2                bookdown_0.48            `\
`#>  [45] knitr_1.52                batchelor_1.30.0         `\
`#>  [47] Matrix_1.7-8              igraph_2.3.4             `\
`#>  [49] tidyselect_1.2.1          abind_1.4-8              `\
`#>  [51] yaml_2.3.12               viridis_0.6.5            `\
`#>  [53] doParallel_1.0.17         codetools_0.2-20         `\
`#>  [55] lattice_0.23-1            tibble_3.3.1             `\
`#>  [57] withr_3.0.3               S7_1.0.1                 `\
`#>  [59] evaluate_1.0.5            desc_1.4.3               `\
`#>  [61] circlize_0.4.18           pillar_1.11.1            `\
`#>  [63] BiocManager_1.30.27       foreach_1.5.2            `\
`#>  [65] plotly_4.12.1             scrapper_1.8.0           `\
`#>  [67] sparseMatrixStats_1.26.0  scales_1.4.0             `\
`#>  [69] glue_1.8.1                metapod_1.22.0           `\
`#>  [71] tools_4.6.2               data.table_1.18.6.1      `\
`#>  [73] BiocNeighbors_2.8.0       ScaledMatrix_1.22.0      `\
`#>  [75] fs_2.1.0                  scran_1.42.0             `\
`#>  [77] grid_4.6.2                tidyr_1.3.2              `\
`#>  [79] edgeR_5.0.1               colorspace_2.1-4         `\
`#>  [81] patchwork_1.3.2           wiggleplotr_1.37.0       `\
`#>  [83] beeswarm_0.4.0            BiocSingular_1.30.0      `\
`#>  [85] vipor_0.4.7               cli_3.6.6                `\
`#>  [87] rsvd_2.0.0                textshaping_1.1.0        `\
`#>  [89] S4Arrays_1.14.4           viridisLite_0.4.3        `\
`#>  [91] ComplexHeatmap_2.30.0     dplyr_1.2.1              `\
`#>  [93] ResidualMatrix_1.24.0     gtable_0.3.6             `\
`#>  [95] sass_0.5.0                digest_0.6.39            `\
`#>  [97] SparseArray_1.14.0        ggrepel_0.9.8            `\
`#>  [99] dqrng_0.4.1               rjson_0.2.23             `\
`#> [101] htmlwidgets_1.6.4         farver_2.1.2             `\
`#> [103] memoise_2.0.1             htmltools_0.5.9          `\
`#> [105] pkgdown_2.2.1             lifecycle_1.0.5          `\
`#> [107] httr_1.4.9                statmod_1.5.3            `\
`#> [109] GlobalOptions_0.1.4       bit64_4.8.6`
