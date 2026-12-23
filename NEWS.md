# chevreulPlot 1.7.2

* Removed unused example coverage files, which made the package exceed the
  Bioconductor size limit (#8).
* Dropped the clustree and forcats dependencies.
* The human annotation (EnsDb.Hsapiens.v86) is loaded only when it is needed,
  so the package loads faster.

# chevreulPlot 1.7.1

## Changes that affect results

* `make_complex_heatmap()` labels cells correctly when columns are arranged
  by a metadata variable. Earlier versions kept the annotation in its original
  order, so it did not match the columns below it (#10).
* Embedding plots show the dimensions given in `dims`. Earlier versions always
  showed the first two (#4).

## Bug fixes

* `make_complex_heatmap()` warns about missing features instead of failing
  (#1), accepts a subset of cells (#2) and works without `group.by` (#3).
* `plot_gene_coverage_by_var()` works without `rescale_introns` (#5) and for
  mouse, if EnsDb.Mmusculus.v79 is installed (#6).

# 2024-03-05: Readying for Bioc submission
# 2023-07-27: Updating chevreulPlot with more detailed function documentation
# 2023-06-22: renamed package from seuratTools to chevreul
