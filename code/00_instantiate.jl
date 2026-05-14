import Pkg

project_root = abspath(joinpath(@__DIR__, ".."))
Pkg.activate(project_root)
Pkg.instantiate()
try
    Pkg.precompile()
catch err
    @warn "Precompilation failed. The project may still run; on locked-down Windows systems try julia --compiled-modules=no." exception=(err, catch_backtrace())
end
