# --- Add this block to the very top of fft_analysis.jl ---
import Pkg
Pkg.activate(".") # Activates the local directory environment
if !haskey(Pkg.dependencies(), Base.UUID("cd3eb016-35fb-5094-97ef-a6857493a44d")) # HTTP UUID
    Pkg.add(["HTTP", "CSV", "DataFrames"])
end
# --------------------------------------------------------

using HTTP, CSV, DataFrames
# ... remainder of your FFT analysis code continues here
