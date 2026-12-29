# Plot All Transcripts

plot expression all transcripts for an input gene superimposed on
embedding

## Usage

``` r
plot_all_transcripts(
  object,
  features,
  embedding = "UMAP",
  from_gene = TRUE,
  ...
)
```

## Arguments

- object:

  A object

- features:

  gene or vector of transcripts

- embedding:

  umap

- from_gene:

  whether to look up transcripts for an input gene

- ...:

  additional arguments passed to plot_feature_on_embedding

## Value

a list of embedding plots colored by a feature of interest

## Examples

``` r
data("tiny_sce")
plot_all_transcripts(tiny_sce, "NRL", from_gene = TRUE)
#> $ENST00000397002

#> 
#> $ENST00000561028

#> 
```
