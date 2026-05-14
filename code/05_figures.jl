include(joinpath(@__DIR__, "..", "src", "Paths.jl"))
include(joinpath(@__DIR__, "..", "src", "Plotting.jl"))

using .Paths
using .Plotting

config = parse_pipeline_args()
paths = project_paths(config.root, config.data)
ensure_project_dirs!(paths)
make_figures!(paths; overwrite=config.overwrite)
