#' Apply sea slug color and fill scales in ggplot2
#'
#' Use the color scale for points and lines and the fill scale for bars,
#' tiles and rasters. \code{scale_colour_seaslug()} is an alias for
#' \code{scale_color_seaslug()}.
#'
#' @param name A palette name from \code{\link{seaslug_palettes_names}()}.
#'   Set the legend title with \code{ggplot2::labs()}.
#' @param type Use \code{"discrete"} for categories or \code{"continuous"}
#'   for numeric values. Discrete scales support up to the number of colors
#'   in the selected palette. Continuous scales interpolate 256 colors.
#' @param direction Use \code{1} for the original order or \code{-1} to reverse it.
#' @param alpha Optional opacity from 0 (transparent) to 1 (opaque).
#'   The default, \code{NULL}, preserves the original opacity.
#' @param ... Additional scale arguments, such as \code{breaks} and
#'   \code{labels}, passed to \code{ggplot2::discrete_scale()},
#'   \code{ggplot2::scale_color_gradientn()} or \code{ggplot2::scale_fill_gradientn()}.
#' @return A ggplot2 scale that can be added to a plot with \code{+}.
#' @seealso \code{\link{seaslug_palette}()}
#' @examples
#' library(ggplot2)
#'
#' ggplot(mtcars, aes(wt, mpg, colour = factor(cyl))) +
#'   geom_point(size = 3) +
#'   scale_color_seaslug("Dusky_Nembrotha") +
#'   labs(colour = "Cylinders")
#'
#' ggplot(mtcars, aes(wt, mpg, colour = hp)) +
#'   geom_point(size = 3) +
#'   scale_colour_seaslug("Samla_takashigei", type = "continuous")
#'
#' ggplot(iris, aes(Species, Sepal.Length, fill = Species)) +
#'   geom_boxplot() +
#'   scale_fill_seaslug("Costasiella_paweli", alpha = 0.8)
#'
#' ggplot(mtcars, aes(wt, mpg)) +
#'   geom_bin_2d(bins = 6) +
#'   scale_fill_seaslug("Chromodoris_willani", type = "continuous",
#'                      direction = -1)
#' @rdname seaslug_scales
#' @export
scale_color_seaslug <- function(
    name,
    type = c("discrete", "continuous"),
    direction = 1,
    alpha = NULL,
    ...
) {
  type <- match.arg(type)
  
  if (type == "discrete") {
    ggplot2::discrete_scale(
      aesthetics = "colour",
      palette = seaslug_pal(name = name, direction = direction, alpha = alpha),
      ...
    )
  } else {
    cols <- seaslug_palette(
      name = name,
      n = 256,
      type = "continuous",
      direction = direction,
      alpha = alpha,
      return = "vector"
    )
    ggplot2::scale_color_gradientn(colours = cols, ...)
  }
}

#' @rdname seaslug_scales
#' @export
scale_colour_seaslug <- scale_color_seaslug


#' @rdname seaslug_scales
#' @export
scale_fill_seaslug <- function(
    name,
    type = c("discrete", "continuous"),
    direction = 1,
    alpha = NULL,
    ...
) {
  type <- match.arg(type)
  
  if (type == "discrete") {
    ggplot2::discrete_scale(
      aesthetics = "fill",
      palette = seaslug_pal(name = name, direction = direction, alpha = alpha),
      ...
    )
  } else {
    cols <- seaslug_palette(
      name = name,
      n = 256,
      type = "continuous",
      direction = direction,
      alpha = alpha,
      return = "vector"
    )
    ggplot2::scale_fill_gradientn(colours = cols, ...)
  }
}
