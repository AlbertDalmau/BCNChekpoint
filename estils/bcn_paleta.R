# BCN Checkpoint · Paleta i tema ggplot2 (només blaus)
# Ús: source("estils/bcn_paleta.R"); ggplot(...) + theme_bcn() + scale_fill_bcn()

bcn_colors <- c(
  blau        = "#0533CD",  # logo
  blau_fosc   = "#021F80",
  blau_menu   = "#4E6ECC",
  blau_cel    = "#42A7D6",
  blau_enllac = "#2EA3F2",
  blau_clar   = "#DCE4FB",
  blau_pal    = "#F2F5FE",
  text        = "#333333",
  gris        = "#666666",
  gris_clar   = "#E7E7E8"
)

# Paleta categòrica (ordre pensat per màxim contrast entre blaus)
bcn_cat <- unname(bcn_colors[c("blau", "blau_cel", "blau_fosc", "blau_enllac", "blau_menu", "blau_clar")])

# Paleta seqüencial (clar -> fosc)
bcn_seq <- grDevices::colorRampPalette(c("#DCE4FB", "#42A7D6", "#0533CD", "#021F80"))

scale_fill_bcn   <- function(...) ggplot2::scale_fill_manual(values = bcn_cat, ...)
scale_colour_bcn <- function(...) ggplot2::scale_colour_manual(values = bcn_cat, ...)
scale_color_bcn  <- scale_colour_bcn
scale_fill_bcn_c   <- function(...) ggplot2::scale_fill_gradientn(colours = bcn_seq(5), ...)
scale_colour_bcn_c <- function(...) ggplot2::scale_colour_gradientn(colours = bcn_seq(5), ...)

theme_bcn <- function(base_size = 12, base_family = "Open Sans") {
  ggplot2::theme_minimal(base_size = base_size, base_family = base_family) +
    ggplot2::theme(
      plot.title       = ggplot2::element_text(colour = bcn_colors[["blau"]], face = "bold", size = base_size * 1.3),
      plot.subtitle    = ggplot2::element_text(colour = bcn_colors[["gris"]]),
      plot.caption     = ggplot2::element_text(colour = bcn_colors[["gris"]], size = base_size * .75, hjust = 0),
      axis.title       = ggplot2::element_text(colour = bcn_colors[["text"]]),
      axis.text        = ggplot2::element_text(colour = bcn_colors[["gris"]]),
      panel.grid.major = ggplot2::element_line(colour = bcn_colors[["gris_clar"]], linewidth = .4),
      panel.grid.minor = ggplot2::element_blank(),
      legend.position  = "top",
      legend.justification = "left",
      strip.text       = ggplot2::element_text(colour = "white", face = "bold"),
      strip.background = ggplot2::element_rect(fill = bcn_colors[["blau"]], colour = NA),
      plot.title.position = "plot"
    )
}
