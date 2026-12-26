using AdditionalUnits
using Test
using Unitful: Unitful, @u_str, dimension, uconvert, ustrip

@testset "AdditionalUnits.jl" begin
    @testset "Currency" begin
        @test dimension(1u"€") == AdditionalUnits.𝐂
        @test 1u"k€" ≈ 1000u"€"
        @test 50u"€/MWh" * 2u"MWh" ≈ 100u"€"
        @test_throws Unitful.DimensionError 1u"€" + 1u"W"
    end

    @testset "Power" begin
        @test 1u"VA" == 1u"W"
        @test 1u"var" == 1u"W"
        @test 1u"V" * 1u"A" == 1u"VA"
        @test 1u"MVA" ≈ 1000u"kVA"
        @test 1u"Mvar" ≈ 1000u"kvar"
        # VA, var and W share one dimension, hence Unitful adds them freely
        @test 1u"W" + 1u"var" == 2u"W"
    end

    @testset "Energy" begin
        @test 1u"Wh" == 1u"W*hr"
        @test 1u"varh" == 1u"var*hr"
        @test 1u"Wh" == 3600u"J"
        @test ustrip(uconvert(u"MWh", 3.6u"GJ")) ≈ 1
    end

    @testset "Mass" begin
        @test 1u"ton" == 1000u"kg"
        @test 1u"kton" ≈ 1000u"ton"
    end

    @testset "Display" begin
        @test string(1u"€") == "1 €"
        @test string(1u"VA") == "1 VA"
        @test string(1u"var") == "1 var"
        @test string(1u"Wh") == "1 Wh"
        @test string(1u"varh") == "1 varh"
        @test string(1u"ton") == "1 ton"
    end
end
