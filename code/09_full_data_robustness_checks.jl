include(joinpath(@__DIR__, "..", "src", "Paths.jl"))
include(joinpath(@__DIR__, "..", "src", "LatexTables.jl"))
include(joinpath(@__DIR__, "..", "src", "RobustnessChecks.jl"))

using .RobustnessChecks

config = parse_robustness_args()
run_full_data_robustness!(config)
