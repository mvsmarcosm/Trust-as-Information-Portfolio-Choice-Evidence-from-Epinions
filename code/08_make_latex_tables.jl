include(joinpath(@__DIR__, "..", "src", "Paths.jl"))
include(joinpath(@__DIR__, "..", "src", "LatexTables.jl"))
include(joinpath(@__DIR__, "..", "src", "SummaryStats.jl"))
include(joinpath(@__DIR__, "..", "src", "RegressionUtils.jl"))

using .Paths
using .SummaryStats
using .RegressionUtils

config = parse_pipeline_args()
paths = project_paths(config.root, config.data)
ensure_project_dirs!(paths)
make_summary_tables!(paths; overwrite=true)
run_rating_regressions!(paths; overwrite=config.overwrite)
run_trust_regressions!(paths; overwrite=config.overwrite)
