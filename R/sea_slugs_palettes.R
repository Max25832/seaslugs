# Internal palette definitions. Order determines the default color sequence.
seaslug_palettes <- list(
  
  # Discrete
  Costasiella_kuroshimae= c("#fc79ac","#a2ec02","#3c6200","#897c8f","#D9DEDB"),
  Costasiella_paweli= c("#fd9bd0","#e9c509","#b7c889","#474062","#C0C8C3"),
  Costasiella_sp1= c("#1e42cb","#ffd000","#252030","#99d7f2","#69707f"),
  Costasiella_usagi= c("#35303e","#81a3c8","#4e6e5c","#C7C9C0"),
  Dusky_Nembrotha =c("#ee5824","#469d6a","#0a111b","#2e5e76"),
  Jolly_green_giant =c("#04a7fb","#fdf732","#90ad29","#264e2e","#887377"),
  Hypselodoris_bennetti= c("#f1a901","#8ab9e3","#551241","#bd7896"),
  Thecacera_pacifica =c("#e89000","#160936","#5747a7","#9ad9f2","#f0fdfe"),
  Thecacera_pacifica4 =c("#e89000","#160936","#5747a7","#9ad9f2"),
  Cadlinella_ornatissima=c("#fdc804","#eb87bb","#b94662","#e9e7ea"),
  
  
  
  # continuous
  Varicose_Wart_Slug=c("#fd6800","#ffef57","#afd2fb","#5e6b87","#1c1b23"),
  Chromodoris_willani =c("#daf3ff","#b1e5f9","#85a2f2","#545774","#0a0b11"),
  #  Chromodoris_willani =c("#daf3ff","#b1e5f9","#85a2f2","#0a0b11"),
  Hypselodoris_kanga= c("#f07e37","#fdfd88","#fdfee7","#b6b7e6","#5270f9"),
  Janolus_flavoanulatus= c("#cba2e4","#581842","#872d07","#cc8f79", "#e3d1c8"),
  Janolus_flavoanulatus2= c("#581842","#cba2e4", "#e3d1c8","#cc8f79","#872d07"),
  Tenellia_sibogae=c("#9a3281","#c5b1f7","#eed1db","#f1e192","#f7d013"),
  Phyllidia_picta =c("#fed704","#bbb875","#afd2fb","#85a9ea","#09153e"),
  Miamira_flavicostata=c("#95193c","#aea5ef","#d4ded2","#fece32","#e2892e"),
  Samla_takashigei = c("#355381","#80b2ea","#dce5ed","#d33213"),
  
  
  # both
  Annas_Chromodoris =c("#0d152f","#639ae5","#c9cccf","#e3b432","#b45f09"),
  Hypselodoris_obscura= c("#001342","#0642ab","#507694","#f9ee2a","#f14a0a","#3b151f"),
  Tambja_gabrielae =c("#27282b","#285752","#0a767c","#9fc266","#e2d001"),       # love it
  Coryphellina_lotos=c("#81003b","#530165","#bd818d","#a791d1"),
  Aplysiopsis_toyamana =c("#5e3f11","#485200","#919b49","#d3c35e","#b9b8b9")    # love it
)

#' List the available sea slug palettes
#'
#' Use these case-sensitive names with \code{seaslug_palette()} or the
#' sea slug color and fill scales.
#'
#' @return A character vector of palette names in alphabetical order.
#' @seealso \code{\link{seaslug_palette}()}, \code{\link{scale_fill_seaslug}()}
#' @examples
#' seaslug_palettes_names()
#' @export
seaslug_palettes_names <- function() sort(names(seaslug_palettes))

#' Preview a sea slug palette or extract its colors
#'
#' Display a strip of labeled swatches or return hexadecimal color codes.
#' For a readable continuous preview, request a small number of swatches.
#'
#' @param name A palette name from \code{\link{seaslug_palettes_names}()}.
#' @param n Positive integer giving the number of colors. By default, discrete
#'   palettes use all stored colors (four to six), and continuous palettes
#'   use 256. Discrete requests cannot exceed the number of stored colors.
#' @param type Use \code{"discrete"} to select the first \code{n} colors or
#'   \code{"continuous"} to interpolate a gradient using cubic splines.
#' @param direction Use \code{1} for the original order or \code{-1} to reverse
#'   the palette before selecting or interpolating colors.
#' @param alpha Optional opacity from 0 (transparent) to 1 (opaque).
#'   With \code{NULL}, the colors retain their original opacity.
#' @param return Use \code{"plot"} for a preview or \code{"vector"} to extract
#'   the colors for use in other plots.
#' @return A ggplot object or a character vector of hexadecimal color codes.
#' @seealso \code{\link{scale_color_seaslug}()}, \code{\link{scale_fill_seaslug}()}
#' @examples
#' seaslug_palette("Hypselodoris_obscura")
#' seaslug_palette("Dusky_Nembrotha", n = 3, direction = -1)
#' seaslug_palette("Samla_takashigei", type = "continuous", n = 12)
#' seaslug_palette("Costasiella_usagi", alpha = 0.7, return = "vector")
#' @importFrom rlang .data
#' @export
seaslug_palette <- function(
    name,
    n = NULL,
    type = c("discrete", "continuous"),
    direction = 1,
    alpha = NULL,
    return = c("plot", "vector")
) {
  type <- match.arg(type)
  return <- match.arg(return)
  stopifnot(direction %in% c(1, -1))
  
  pal <- seaslug_palettes[[name]]
  if (is.null(pal)) {
    stop(
      sprintf(
        "Palette '%s' not found. Available: %s",
        name,
        paste(seaslug_palettes_names(), collapse = ", ")
      ),
      call. = FALSE
    )
  }
  if (direction == -1) {
    pal <- rev(pal)
  }
  
  # Default n
  if (is.null(n)) {
    n <- if (type == "discrete") length(pal) else 256L
  }
  
  # Build colours
  cols <- if (type == "discrete") {
    if (n > length(pal)) {
      stop(
        sprintf(
          "Palette '%s' has %d colours; requested n = %d.",
          name,
          length(pal),
          n
        ),
        call. = FALSE
      )
    }
    pal[seq_len(n)]
  } else {
    grDevices::colorRampPalette(pal, interpolate = "spline")(n)
  }
  
  if (!is.null(alpha)) {
    cols <- grDevices::adjustcolor(cols, alpha.f = alpha)
  }
  
  if (return == "vector") {
    return(cols)
  }
  
  # Plot preview (tile strip with hex labels)
  df <- data.frame(
    x = seq_len(n),
    y = 1L,
    col = cols,
    lab = cols
  )
  
  #________________calculate Text Color_________________
  rgb <- farver::decode_colour(df$col, to = "rgb") / 255
  
  # Convert sRGB to linear RGB
  rgb <- ifelse(
    rgb <= 0.04045,
    rgb / 12.92,
    ((rgb + 0.055) / 1.055)^2.4
  )
  
  # Calculate relative luminance
  luminance <- rgb[, 1] * 0.2126 +
    rgb[, 2] * 0.7152 +
    rgb[, 3] * 0.0722
  
  df$text_col <- ifelse(luminance > 0.179, "black", "white")
  
  #________________________________________________
  
  
  ggplot2::ggplot(
    df,
    ggplot2::aes(x = .data$x, y = .data$y, fill = .data$col)
  ) +
    ggplot2::geom_tile() +
    ggplot2::geom_text(
      ggplot2::aes(label = .data$lab,
                   colour = .data$text_col),
      #  vjust = -0.5,
      size = 5,
      angle=90
    ) +
    ggplot2::scale_fill_identity() +
    ggplot2::scale_x_continuous(expand = c(0, 0)) +
    ggplot2::scale_y_continuous(expand = c(0, 0)) +
    ggplot2::theme_void() +
    ggplot2::scale_color_manual(values= c("black"="black","white"="white")) +
    ggplot2::theme(legend.position = "none")
}

# Internal factory for discrete ggplot2 scales.
seaslug_pal <- function(name, direction = 1, alpha = NULL) {
  function(n) {
    seaslug_palette(
      name,
      n = n,
      type = "discrete",
      direction = direction,
      alpha = alpha,
      return = "vector" # <-- important for ggplot2
    )
  }
}
