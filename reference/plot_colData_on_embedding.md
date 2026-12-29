# Plot Metadata Variables

Plots static or interactive plot where each point represents a cell
metadata variable whose position on the map depends on cell embeddings
determined by the reduction technique used

## Usage

``` r
plot_colData_on_embedding(
  object,
  group = "batch",
  embedding = "UMAP",
  dims = c(1, 2),
  highlight = NULL,
  return_plotly = FALSE,
  ...
)
```

## Arguments

- object:

  A SingleCellExperiment object

- group:

  Name of one or more metadata columns to group (color) cells by

- embedding:

  The dimensional reduction technique to be used

- dims:

  Dimensions to plot, must be a two-length numeric vector

- highlight:

  A list of vectors of cells to highlight

- return_plotly:

  Convert plot to interactive web-based graph

- ...:

  extra parameters passed to ggplot

## Value

a ggplot

## Examples

``` r

data(small_example_dataset)

# static mode
plot_colData_on_embedding(small_example_dataset, "Mutation_Status", return_plotly = FALSE)
```
