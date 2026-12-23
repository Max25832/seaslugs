



#continuous scale

df_nottem <- tibble(
  year  = floor(time(nottem)),
  month = factor(month.abb[cycle(nottem)], levels = month.abb),
  temp  = as.numeric(nottem)
)

p1 <- ggplot(df_nottem, aes(x = temp, y = month, fill = after_stat(x))) +
  geom_density_ridges_gradient(scale = 2, rel_min_height = 0.01) +
  scale_fill_gradientn(
    colours = scales::alpha(
      rev(seaslug_palettes$Tenellia_sibogae), 0.95
    )
  )+
  labs(
    fill = "ºF",
    y = NULL,
    x = NULL) +
  theme_classic(base_size = 10, base_line_size = 0.5) +
  theme(legend.position = "right", legend.justification = "left",
        legend.margin = margin(0,0,0,0),
        legend.box.margin = margin(-5,-5,-5,-5)) +
  coord_cartesian(clip = "off")


#discrete scale
p2 <- ggplot(gapminder, aes(x = continent, y = lifeExp, fill = continent)) +
  geom_boxplot(outliers = F) +
  geom_jitter(
    shape = 21,
    position = position_jitter(0.1),
    alpha = 0.2,
    size = 0.8,
    bg = "grey"
  ) +
  stat_summary(
    fun = mean,
    geom = "point",
    size = 1.5,
    color = "black",
    alpha = 0.6
  ) +
  #theme_classic(base_size = 20, base_line_size = 0.5) +
  scale_fill_manual(
    values = seaslug_palettes$Jolly_green_giant
  ) +
  theme(legend.position = "none") +
  xlab(NULL) +
  ylab("Life Expentancy")

p1 + p2


################################################################################
#                           Plots for Markdown
################################################################################




#Continuous scale

set.seed(42)
n <- 300
x <- runif(n, 0, 10)
y <- 1.5 + 0.9 * x + rnorm(n, sd = 0.4 + 0.25 * x)
sz <- rescale(y, to = c(2, 14))

df <- data.frame(x, y, sz)


p3 <- ggplot(df, aes(x, y)) +
  geom_point(
    aes(color = y, size = sz),
    shape = 16,
    alpha = 0.95,
    stroke = 0.6
  ) +
  scale_size_identity(guide = "none") +
  scale_color_seaslug("Thecacera_pacifica4", type = "continuous", direction = 1) +
  labs(
    fill = "ºF",
    y = NULL,
    x = NULL) +
  
  theme_minimal() +
  ylim(0, 18) +
  xlim(0, 11)


#discrete scale
p4<-gapminder|>
  #filter(continent!="Asia")|>
  ggplot(aes(x = lifeExp, y = log(gdpPercap), colour = continent)) +
  geom_point(alpha = 0.6, size = 3) +
  scale_color_seaslug("Costasiella_sp1", type = "discrete", direction = 1) +
  stat_smooth() +
  facet_wrap(.~continent, scales = "free") +
  theme_minimal(10, base_line_size = 0.2) +
  theme(legend.position = "none",
        strip.background = element_blank(), strip.placement = "outside")

p3 + p4









ggplot(df_nottem, aes(x = temp, y = month, fill = after_stat(x))) +
  geom_density_ridges_gradient(scale = 2, rel_min_height = 0.01) +
  scale_fill_gradientn(
    colours = scales::alpha(
      rev(seaslug_palettes$Janolus_flavoanulatus), 0.95
    )
  )+
  labs(
    fill = "ºF",
    y = NULL,
    x = NULL) +
  theme_classic(base_size = 10, base_line_size = 0.5) +
  theme(legend.position = "right", legend.justification = "left",
        legend.margin = margin(0,0,0,0),
        legend.box.margin = margin(-5,-5,-5,-5)) +
  coord_cartesian(clip = "off")



ggplot(gapminder, aes(x = continent, y = lifeExp, fill = continent)) +
  geom_boxplot(outliers = F) +
  geom_jitter(
    shape = 21,
    position = position_jitter(0.1),
    alpha = 0.2,
    size = 0.8,
    bg = "grey"
  ) +
  stat_summary(
    fun = mean,
    geom = "point",
    size = 1.5,
    color = "black",
    alpha = 0.6
  ) +
  #theme_classic(base_size = 20, base_line_size = 0.5) +
  scale_fill_manual(
    values = seaslug_palettes$Varicose_Wart_Slug
  ) +
  theme(legend.position = "none") +
  xlab(NULL) +
  ylab("Life Expentancy")



library(ggplot2)


df <- as.data.frame(as.table(volcano))
names(df) <- c("x", "y", "elevation")


ggplot(df, aes(x, y, fill = elevation)) +
  geom_raster() +
  scale_fill_seaslug("Janolus_flavoanulatus",direction = -1,type = "continuous" ) +
  coord_equal() +
  theme_void()


ggplot(df, aes(x, y, fill = elevation)) +
  geom_raster() +
  scale_fill_seaslug("Janolus_flavoanulatus2",direction = -1,type = "continuous" ) +
  coord_equal() +
  theme_void()


ggplot(df, aes(x, y, fill = elevation)) +
  geom_raster() +
  scale_fill_seaslug("Aplysiopsis_toyamana",direction = 1,type = "continuous" ) +
  coord_equal() +
  theme_void()




ggplot(df, aes(x, y, fill = elevation)) +
  geom_raster() +
  scale_fill_seaslug("Coryphellina_lotos",direction = 1,type = "continuous" ) +
  coord_equal() +
  theme_void()



library(ggplot2)

dem <- rast(system.file("ex/elev.tif", package = "terra"))

df <- as.data.frame(dem, xy = TRUE)
names(df) <- c("x", "y", "elevation")

ggplot(df, aes(x, y, fill = elevation)) +
  geom_raster() +
  scale_fill_seaslug("Janolus_flavoanulatus",direction = -1,type = "continuous" ) +
  coord_equal() +
  theme_void()


ggplot(df, aes(x, y, fill = elevation)) +
  geom_raster() +
  scale_fill_seaslug("Tambja_gabrielae",direction =-1,type = "continuous" ) +
  coord_equal() +
  theme_void()


ggplot(df, aes(x, y, fill = elevation)) +
  geom_raster() +
  scale_fill_seaslug("Hypselodoris_obscura",direction =1,type = "continuous" ) +
  coord_equal() +
  theme_void()



ggplot(df, aes(x, y, fill = elevation)) +
  geom_raster() +
  scale_fill_seaslug("Chromodoris_willani",direction =-1,type = "continuous" ) +
  coord_equal() +
  theme_void()


ggplot(df, aes(x, y, fill = elevation)) +
  geom_raster() +
  scale_fill_seaslug("Tenellia_sibogae",direction =1,type = "continuous" ) +
  coord_equal() +
  theme_void()



ggplot(df, aes(x, y, fill = elevation)) +
  geom_raster() +
  scale_fill_seaslug("Coryphellina_lotos",direction =1,type = "continuous" ) +
  coord_equal() +
  theme_void()
