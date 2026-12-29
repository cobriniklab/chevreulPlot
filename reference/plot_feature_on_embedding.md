# Plot Feature

Plots gene or transcript expression overlaid on a given embedding.

## Usage

``` r
plot_feature_on_embedding(
  object,
  embedding = c("UMAP", "PCA", "TSNE"),
  features,
  dims = c(1, 2),
  return_plotly = FALSE,
  ...
)
```

## Arguments

- object:

  A SingleCellExperiment object

- embedding:

  Dimensional reduction technique to be used

- features:

  Feature to plot

- dims:

  Dimensions to plot, must be a two-length numeric vector

- return_plotly:

  return plotly object

- ...:

  additional arguments passed to plotReduceDim

## Value

an embedding colored by a feature of interest

## Examples

``` r

data(small_example_dataset)
plot_feature_on_embedding(small_example_dataset, embedding = "UMAP", 
features = "Gene_0001")

```
