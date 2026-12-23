features <- rownames(small_example_dataset)[1:5]

test_that("make_complex_heatmap warns about missing features", {
    expect_warning(
        hm <- make_complex_heatmap(
            small_example_dataset, features = c(features, "NOPE"),
            group.by = "Mutation_Status"),
        "NOPE")
    expect_setequal(rownames(hm@matrix), features)
})

test_that("make_complex_heatmap draws a subset of cells", {
    pdf(NULL)
    withr::defer(dev.off())
    hm <- make_complex_heatmap(
        small_example_dataset, features = features, cells = 1:20,
        group.by = "Mutation_Status")
    expect_equal(colnames(hm@matrix), colnames(small_example_dataset)[1:20])
    expect_no_error(ComplexHeatmap::draw(hm))
})

test_that("make_complex_heatmap works without group.by", {
    hm <- make_complex_heatmap(small_example_dataset, features = features)
    expect_null(hm@top_annotation)
})

test_that("heatmap annotation follows cells arranged by metadata", {
    hm <- make_complex_heatmap(
        small_example_dataset, features = features,
        group.by = "Mutation_Status", col_arrangement = "Mutation_Status")
    shown <- hm@top_annotation@anno_list[["Mutation_Status"]]@fun@var_env$value
    cells <- colnames(hm@matrix)
    expect_equal(
        as.character(shown),
        as.character(small_example_dataset[, cells]$Mutation_Status))
})

test_that("embedding plots use the requested dimensions", {
    pca <- unname(reducedDim(small_example_dataset, "PCA")[, 3:4])
    by_group <- plot_colData_on_embedding(
        small_example_dataset, "Mutation_Status", "PCA", dims = c(3, 4))
    by_feature <- plot_feature_on_embedding(
        small_example_dataset, "PCA", features = features[1], dims = c(3, 4))
    for (plot in list(by_group, by_feature)) {
        built <- ggplot2::ggplot_build(plot)$data[[1]]
        expect_equal(built$x, pca[, 1], ignore_attr = TRUE)
        expect_equal(built$y, pca[, 2], ignore_attr = TRUE)
    }
})

coverage_args <- function(...) {
    captured <- NULL
    local_mocked_bindings(
        plotCoverageFromEnsembldb = function(...) {
            captured <<- list(...)
            stop("captured")
        }, .package = "chevreulPlot")
    try(plot_gene_coverage_by_var(
        "NRL",
        cell_metadata = data.frame(batch = "b", row.names = "a"),
        bigwig_tbl = data.frame(sample_id = "a", bigWig = "x.bw"),
        ...), silent = TRUE)
    captured
}

test_that("coverage region is used only when introns are not rescaled", {
    expect_null(coverage_args()$region_coords)
    expect_false(is.null(coverage_args()$ensembldb))
    expect_null(coverage_args(start = 1, end = 9)$region_coords)
    expect_equal(
        coverage_args(start = 1, end = 9,
                      rescale_introns = FALSE)$region_coords, c(1, 9))
})

test_that("coverage uses the mouse annotation for mouse", {
    skip_if_not_installed("EnsDb.Mmusculus.v79")
    edb <- coverage_args(organism = "mouse")$ensembldb
    expect_equal(ensembldb::organism(edb), "Mus musculus")
})

test_that("plot_all_transcripts plots each transcript and passes on options", {
    transcripts <- rownames(altExp(tiny_sce, "transcript"))[1:2]
    plots <- plot_all_transcripts(
        tiny_sce, transcripts, from_gene = FALSE, point_size = 3)
    expect_named(plots, transcripts)
    built <- ggplot2::ggplot_build(plots[[1]])$data[[1]]
    expect_equal(built$x, reducedDim(tiny_sce, "UMAP")[, 1],
                 ignore_attr = TRUE)
    expect_equal(unique(built$size), 3)
})
