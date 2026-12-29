# Plot Violin plot

Plots a Violin plot of a single data (gene expression, metrics, etc.)
grouped by a metadata variable

## Usage

``` r
plot_violin(
  object,
  group_by = "batch",
  plot_vals = NULL,
  features = "NRL",
  experiment = "gene",
  ...
)
```

## Arguments

- object:

  A SingleCellExperiment object

- group_by:

  Variable to group (color) cells by

- plot_vals:

  plot values

- features:

  Features to plot

- experiment:

  Name of experiment to use, defaults to active experiment

- ...:

  extra parameters passed to ggplot2

## Value

a violin plot

## Examples

``` r
data("tiny_sce")
plot_violin(tiny_sce, "Prep.Method", features = "NRL")

```
