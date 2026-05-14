include(joinpath(@__DIR__, "..", "src", "Paths.jl"))
include(joinpath(@__DIR__, "..", "src", "SignalConstruction.jl"))

using .Paths
using .SignalConstruction

config = parse_pipeline_args()
paths = project_paths(config.root, config.data)
ensure_project_dirs!(paths)
construct_rating_panel!(paths, config)
