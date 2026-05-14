include(joinpath(@__DIR__, "..", "src", "Paths.jl"))
include(joinpath(@__DIR__, "..", "src", "LatexTables.jl"))
include(joinpath(@__DIR__, "..", "src", "SummaryStats.jl"))

using .Paths
using .SummaryStats

config = parse_pipeline_args()
paths = project_paths(config.root, config.data)
ensure_project_dirs!(paths)
make_summary_tables!(paths; overwrite=config.overwrite)
