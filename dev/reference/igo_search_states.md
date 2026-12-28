# Find Correlates of War state codes, abbreviations and names

Finds Correlates of War country codes, abbreviations and names for
states.

## Usage

``` r
igo_search_states(state)
```

## Source

[Codebook Version 3 IGO
Data](https://correlatesofwar.org/data-sets/IGOs/) for the full
reference.

## Arguments

- state:

  One or more state names, abbreviations, `state` identifiers or numeric
  Correlates of War codes from
  [states2024](https://dieghernan.github.io/igoR/dev/reference/states2024.md).
  Matching ignores case. If several states match, the one with the
  lowest `ccode` is returned.

## Value

A [`data.frame`](https://rdrr.io/r/base/data.frame.html) with Correlates
of War country codes, abbreviations, names and the matching `state`
identifiers used by
[state_year_format3](https://dieghernan.github.io/igoR/dev/reference/state_year_format3.md).
Returns `NULL` invisibly if no results are available.

## References

Pevehouse, J. C., Nordstrom, T., McManus, R. W. & Jamison, A. S. (2020).
Tracking organizations in the world: The Correlates of War IGO Version
3.0 data sets. *Journal of Peace Research*, **57**(3), 492–503.
[doi:10.1177/0022343319881175](https://doi.org/10.1177/0022343319881175)
.

## See also

[states2024](https://dieghernan.github.io/igoR/dev/reference/states2024.md)
for state codes, abbreviations and names.

Search IGO and state metadata:
[`igo_search()`](https://dieghernan.github.io/igoR/dev/reference/igo_search.md)

## Examples

``` r
library(dplyr)

igo_search_states("Spain") |> as_tibble()
#> # A tibble: 1 × 4
#>   ccode stateabb statenme state
#>   <int> <chr>    <chr>    <chr>
#> 1   230 SPN      Spain    spain

igo_search_states(c(20, 150)) |> as_tibble()
#> # A tibble: 2 × 4
#>   ccode stateabb statenme state   
#>   <int> <chr>    <chr>    <chr>   
#> 1    20 CAN      Canada   canada  
#> 2   150 PAR      Paraguay paraguay

igo_search_states("congo") |> as_tibble()
#> # A tibble: 1 × 4
#>   ccode stateabb statenme state     
#>   <int> <chr>    <chr>    <chr>     
#> 1   484 CON      Congo    congobrazz

igo_search_states(c("Germany", "papal states")) |> as_tibble()
#> # A tibble: 2 × 4
#>   ccode stateabb statenme     state      
#>   <int> <chr>    <chr>        <chr>      
#> 1   255 GMY      Germany      germany    
#> 2   327 PAP      Papal States papalstates

igo_search_states(c("FRN", "United Kingdom", 240, "italy")) |> as_tibble()
#> # A tibble: 4 × 4
#>   ccode stateabb statenme       state  
#>   <int> <chr>    <chr>          <chr>  
#> 1   220 FRN      France         france 
#> 2   200 UKG      United Kingdom uk     
#> 3   240 HAN      Hanover        hanover
#> 4   325 ITA      Italy          italy  
```
