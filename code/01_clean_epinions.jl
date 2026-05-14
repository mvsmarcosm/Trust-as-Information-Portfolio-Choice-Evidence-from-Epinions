include(joinpath(@__DIR__, "..", "src", "Paths.jl"))
include(joinpath(@__DIR__, "..", "src", "Loaders.jl"))
include(joinpath(@__DIR__, "..", "src", "Cleaning.jl"))

using .Paths
using .Cleaning

config = parse_pipeline_args()
paths = project_paths(config.root, config.data)
ensure_project_dirs!(paths)
clean_epinions!(paths; overwrite=config.overwrite)
