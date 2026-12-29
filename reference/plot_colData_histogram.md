# Plot Read Count

Draw a box plot for read count data of a metadata variable

## Usage

``` r
plot_colData_histogram(
  object,
  group_by = NULL,
  fill_by = NULL,
  yscale = "linear",
  return_plotly = FALSE
)
```

## Arguments

- object:

  A object

- group_by:

  Metadata variable to plot. Default set to "nCount_RNA"

- fill_by:

  Variable to color bins by. Default set to "batch"

- yscale:

  Scale of y axis. Default set to "linear"

- return_plotly:

  whether to return an interactive plotly plot

## Value

a histogram of read counts

## Examples

``` r

data(small_example_dataset)
small_example_dataset <- sce_calcn(small_example_dataset)
# static plot
plot_colData_histogram((small_example_dataset), return_plotly = FALSE)
```
