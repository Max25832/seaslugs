
# Sea Slugs Palettes

*Maximilian Kirsch*

Explore color palettes inspired by sea slugs. Some work particularly
well for continuous data, such as elevation, while others make it easy
to distinguish categories. The final choice is, of course, yours.

## Installation

The `seaslugs` package can be installed from the development version in
GitHub with:

``` r
remotes::install_github("Max25832/seaslugs")
```

    ## glue    (1.8.0 -> 1.8.1) [CRAN]
    ## cli     (3.6.5 -> 3.6.6) [CRAN]
    ## cpp11   (0.5.3 -> 0.5.5) [CRAN]
    ## withr   (3.0.2 -> 3.0.3) [CRAN]
    ## vctrs   (0.7.1 -> 0.7.4) [CRAN]
    ## S7      (0.2.1 -> 1.0.1) [CRAN]
    ## ggplot2 (4.0.3 -> 4.0.5) [CRAN]

    ## Paket 'glue' erfolgreich ausgepackt und MD5 Summen abgeglichen

    ## Paket 'cli' erfolgreich ausgepackt und MD5 Summen abgeglichen

    ## Paket 'cpp11' erfolgreich ausgepackt und MD5 Summen abgeglichen
    ## Paket 'withr' erfolgreich ausgepackt und MD5 Summen abgeglichen
    ## Paket 'vctrs' erfolgreich ausgepackt und MD5 Summen abgeglichen

    ## Paket 'S7' erfolgreich ausgepackt und MD5 Summen abgeglichen

    ## 
    ## Die heruntergeladenen Binärpakete sind in 
    ##  C:\Users\maxki\AppData\Local\Temp\Rtmp0Q7t5S\downloaded_packages
    ## ── R CMD build ─────────────────────────────────────────────────────────────────

    ##          checking for file 'C:\Users\maxki\AppData\Local\Temp\Rtmp0Q7t5S\remotes11c41803d90\Max25832-seaslugs-f997caf/DESCRIPTION' ...  ✔  checking for file 'C:\Users\maxki\AppData\Local\Temp\Rtmp0Q7t5S\remotes11c41803d90\Max25832-seaslugs-f997caf/DESCRIPTION' (427ms)
    ##       ─  preparing 'seaslugs':
    ##    checking DESCRIPTION meta-information ...  ✔  checking DESCRIPTION meta-information
    ##       ─  checking for LF line-endings in source and make files and shell scripts
    ##   ─  checking for empty or unneeded directories
    ##       ─  building 'seaslugs_0.1.0.tar.gz'
    ##      
    ## 

It can then be loaded using:

## All available palettes

Use `seaslug_palettes_names()` to list all palette names in R.

![](man/figures/seaslug-overview-1.png)<!-- -->

### Continuous data

- `Varicose_Wart_Slug`
- `Chromodoris_willani`
- `Hypselodoris_kanga`
- `Janolus_flavoanulatus`
- `Janolus_flavoanulatus2`
- `Tenellia_sibogae`
- `Phyllidia_picta`
- `Miamira_flavicostata`
- `Samla_takashigei`

![](man/figures/seaslug-gradients-1.png)<!-- -->

### Discrete data

- `Costasiella_kuroshimae`
- `Costasiella_paweli`
- `Costasiella_usagi`
- `Costasiella_sp1`
- `Dusky_Nembrotha`
- `Jolly_green_giant`
- `Thecacera_pacifica4`
- `Cadlinella_ornatissima`

![](man/figures/seaslug-categories-1.png)<!-- -->

### Continuous and discrete data

- `Annas_Chromodoris`
- `Hypselodoris_obscura`
- `Tambja_gabrielae`
- `Coryphellina_lotos`
- `Aplysiopsis_toyamana`

![](man/figures/seaslug-both-1.png)<!-- -->

## Usage with ggplot2

The `seaslugs` package provides color palettes that can be easily
integrated into `ggplot2` using the following functions for both
continuous and discrete data.

### Continuous scales

``` r
scale_fill_seaslug("Tambja_gabrielae", type = "continuous", direction = -1)
scale_color_seaslug("Tambja_gabrielae", type = "continuous", direction = -1)
```

### Discrete scales

``` r
scale_fill_seaslug("Tambja_gabrielae", type = "discrete", direction = -1)
scale_color_seaslug("Tambja_gabrielae", type = "discrete", direction = -1)
```

### Arguments

- `type` – Either `"continuous"` or `"discrete"`.
- `direction` – Set to `1` for the original color order (default) or
  `-1` to reverse it.
- `alpha` – Optional opacity value between `0` (transparent) and `1`
  (opaque).

All available palette names can be listed using:

``` r
seaslug_palettes_names()
```

    ##  [1] "Annas_Chromodoris"      "Aplysiopsis_toyamana"   "Cadlinella_ornatissima"
    ##  [4] "Chromodoris_willani"    "Coryphellina_lotos"     "Costasiella_kuroshimae"
    ##  [7] "Costasiella_paweli"     "Costasiella_sp1"        "Costasiella_usagi"     
    ## [10] "Dusky_Nembrotha"        "Hypselodoris_bennetti"  "Hypselodoris_kanga"    
    ## [13] "Hypselodoris_obscura"   "Janolus_flavoanulatus"  "Janolus_flavoanulatus2"
    ## [16] "Jolly_green_giant"      "Miamira_flavicostata"   "Phyllidia_picta"       
    ## [19] "Samla_takashigei"       "Tambja_gabrielae"       "Tenellia_sibogae"      
    ## [22] "Thecacera_pacifica"     "Thecacera_pacifica4"    "Varicose_Wart_Slug"

## Example plots

### Continuous data

Compare each palette on two elevation rasters, a binned density plot and
a scatter plot. The direction of the color scale varies by example.

![](man/figures/seaslug-continuous-1-1.png)<!-- -->

![](man/figures/seaslug-continuous-2-1.png)<!-- -->

![](man/figures/seaslug-continuous-3-1.png)<!-- -->

![](man/figures/seaslug-continuous-4-1.png)<!-- -->

![](man/figures/seaslug-continuous-5-1.png)<!-- -->

![](man/figures/seaslug-continuous-6-1.png)<!-- -->

![](man/figures/seaslug-continuous-7-1.png)<!-- -->

![](man/figures/seaslug-continuous-8-1.png)<!-- -->

![](man/figures/seaslug-continuous-9-1.png)<!-- -->

### Discrete data

The boxplots and scatter plots use Gapminder data. The simulated time
series show how well the colors distinguish overlapping lines and shaded
intervals.

![](man/figures/seaslug-discrete-examples-1.png)<!-- -->![](man/figures/seaslug-discrete-examples-2.png)<!-- -->![](man/figures/seaslug-discrete-examples-3.png)<!-- -->![](man/figures/seaslug-discrete-examples-4.png)<!-- -->![](man/figures/seaslug-discrete-examples-5.png)<!-- -->![](man/figures/seaslug-discrete-examples-6.png)<!-- -->![](man/figures/seaslug-discrete-examples-7.png)<!-- -->![](man/figures/seaslug-discrete-examples-8.png)<!-- -->

### Continuous and discrete data

Each figure applies the same palette to counts, elevation, continents
and simulated time series. For six-color examples, *Asia2* repeats the
Asia observations to illustrate the sixth color.

![](man/figures/seaslug-mixed-examples-1.png)<!-- -->![](man/figures/seaslug-mixed-examples-2.png)<!-- -->![](man/figures/seaslug-mixed-examples-3.png)<!-- -->![](man/figures/seaslug-mixed-examples-4.png)<!-- -->![](man/figures/seaslug-mixed-examples-5.png)<!-- -->
