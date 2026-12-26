# AdditionalUnits.jl

[![CI](https://github.com/timmyfaraday/AdditionalUnits.jl/actions/workflows/CI.yml/badge.svg)](https://github.com/timmyfaraday/AdditionalUnits.jl/actions/workflows/CI.yml)

A Julia package defining some additional units on top of [Unitful.jl](https://github.com/JuliaPhysics/Unitful.jl), including:
- Euro [€]
- volt-ampere [VA]
- volt-ampere reactive [var]
- watt-hour [Wh]
- volt-ampere reactive hour [varh]
- metric ton, i.e., 1000 kg [ton]

All units accept the usual prefixes, e.g., `u"MWh"`, `u"kVA"` and `u"k€"`.

## Usage

```julia
using AdditionalUnits, Unitful

50u"€/MWh" * 2u"MWh"    # 100 €
uconvert(u"MWh", 3.6u"GJ")
```

## Active, reactive and apparent power

**Unitful.jl does not distinguish between W, VA and var.** All three have the
dimension of power, so they convert into one another, and mixing them does not
raise an error:

```julia
1u"W" + 1u"var" == 2u"W"    # true, although physically meaningless
```

The same holds for Wh and varh. Treat these units as labels, and do not rely on
them to catch errors between active, reactive and apparent power.

## Related packages

Certain categories of units have dedicated packages which treat that category in
a more general way. It is recommended that users looking for such general
treatment use these packages rather than AdditionalUnits.jl:

- For currency: [UnitfulAssets.jl](https://github.com/rmsrosa/UnitfulAssets.jl)
