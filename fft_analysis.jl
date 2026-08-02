name: Execute Julia Monte Carlo Simulation
on: [push, workflow_dispatch]

jobs:
  run-monte-carlo:
    runs-on: ubuntu-latest
    steps:
      - name: Check out repository code
        uses: actions/checkout@v4

      - name: Set up Julia environment
        uses: julia-actions/setup-julia@v2
        with:
          version: '1.10'

      - name: Install required Julia packages
        run: julia -e 'using Pkg; Pkg.add(["CSV", "DataFrames"])'

      # Standard memory-execution loop: prints output straight to your mobile screen
      - name: Run Master Production System
        run: julia fft_analysis.jl
