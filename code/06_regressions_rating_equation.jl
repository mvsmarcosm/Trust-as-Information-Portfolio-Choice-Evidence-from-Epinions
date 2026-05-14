include(joinpath(@__DIR__, "..", "src", "Paths.jl"))
include(joinpath(@__DIR__, "..", "src", "LatexTables.jl"))
include(joinpath(@__DIR__, "..", "src", "RegressionUtils.jl"))

using .Paths
using .RegressionUtils

config = parse_pipeline_args()
paths = project_paths(config.root, config.data)
ensure_project_dirs!(paths)
run_rating_regressions!(paths; overwrite=config.overwrite)
