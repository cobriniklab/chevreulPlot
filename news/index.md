# Changelog

## chevreulPlot 1.7.3

- Replaced deprecated scran and scuttle functions with scrapper. By
  default,
  [`make_complex_heatmap()`](https://whtns.github.io/chevreulPlot/reference/make_complex_heatmap.md)
  shows the genes chosen by
  [`chevreulProcess::get_variable_features()`](https://rdrr.io/pkg/chevreulProcess/man/get_variable_features.html),
  which can differ from earlier versions.
- [`plot_transcript_composition()`](https://whtns.github.io/chevreulPlot/reference/plot_transcript_composition.md)
  works for genes with a single transcript.

## chevreulPlot 1.7.2

- Removed unused example coverage files, which made the package exceed
  the Bioconductor size limit
  ([\#8](https://github.com/cobriniklab/chevreulPlot/issues/8)).
- Dropped the clustree and forcats dependencies.
- The human annotation (EnsDb.Hsapiens.v86) is loaded only when it is
  needed, so the package loads faster.

## chevreulPlot 1.7.1

### Changes that affect results

- [`make_complex_heatmap()`](https://whtns.github.io/chevreulPlot/reference/make_complex_heatmap.md)
  labels cells correctly when columns are arranged by a metadata
  variable. Earlier versions kept the annotation in its original order,
  so it did not match the columns below it
  ([\#10](https://github.com/cobriniklab/chevreulPlot/issues/10)).
- Embedding plots show the dimensions given in `dims`. Earlier versions
  always showed the first two
  ([\#4](https://github.com/cobriniklab/chevreulPlot/issues/4)).

### Bug fixes

- [`make_complex_heatmap()`](https://whtns.github.io/chevreulPlot/reference/make_complex_heatmap.md)
  warns about missing features instead of failing
  ([\#1](https://github.com/cobriniklab/chevreulPlot/issues/1)), accepts
  a subset of cells
  ([\#2](https://github.com/cobriniklab/chevreulPlot/issues/2)) and
  works without `group.by`
  ([\#3](https://github.com/cobriniklab/chevreulPlot/issues/3)).
- [`plot_gene_coverage_by_var()`](https://whtns.github.io/chevreulPlot/reference/plot_gene_coverage_by_var.md)
  works without `rescale_introns`
  ([\#5](https://github.com/cobriniklab/chevreulPlot/issues/5)) and for
  mouse, if EnsDb.Mmusculus.v79 is installed
  ([\#6](https://github.com/cobriniklab/chevreulPlot/issues/6)).
