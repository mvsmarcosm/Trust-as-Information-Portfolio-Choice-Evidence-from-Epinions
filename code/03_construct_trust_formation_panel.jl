include(joinpath(@__DIR__, "..", "src", "Paths.jl"))
include(joinpath(@__DIR__, "..", "src", "SignalConstruction.jl"))
include(joinpath(@__DIR__, "..", "src", "TrustFormation.jl"))

using .Paths
using .TrustFormation

config = parse_pipeline_args()
paths = project_paths(config.root, config.data)
ensure_project_dirs!(paths)
construct_trust_formation_panel!(paths, config)
