# Plot Transcript Composition

plot the proportion of reads of a given gene map to each transcript

## Usage

``` r
plot_transcript_composition(
  object,
  gene_symbol,
  group.by = "batch",
  standardize = FALSE,
  drop_zero = FALSE
)
```

## Arguments

- object:

  A object

- gene_symbol:

  Gene symbol of gene of interest

- group.by:

  Name of one or more metadata columns to annotate columns by (for
  example, orig.ident)

- standardize:

  whether to standardize values

- drop_zero:

  Drop zero values

## Value

a stacked barplot of transcript counts

## Examples

``` r

data(tiny_sce)
plot_transcript_composition(tiny_sce, "NRL")
#> $plot

#> 
#> $data
#> # A tibble: 4 × 3
#> # Groups:   group.by [2]
#>   group.by transcript      expression
#>   <fct>    <fct>                <dbl>
#> 1 Kuwahara ENST00000397002      2682.
#> 2 Kuwahara ENST00000561028       284.
#> 3 Zhong    ENST00000397002      3256.
#> 4 Zhong    ENST00000561028       456.
#> 
```
