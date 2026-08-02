using Random
using Statistics

println("=====================================================")
println("      HIGH-LEVEL MONTE CARLO VARIANCE ENGINE        ")
println("=====================================================\n")

# 1. Establish the Observed Data Signature (Your 11 baseline drawings)
# We bypass all time-stamping code to preserve data integrity.
observed_matrix = [
    [30, 36, 40, 42, 57], [6, 26, 46, 58, 65], [3, 4, 24, 36, 47],
    [4, 5, 22, 50, 58],   [2, 9, 44, 53, 59],  [9, 14, 44, 50, 56],
    [2, 7, 18, 29, 38],   [5, 25, 36, 40, 48], [8, 10, 14, 45, 59],
    [12, 29, 37, 43, 55], [10, 14, 41, 53, 59]
]

# Tally historical occurrences
observed_counts = zeros(Int, 69)
for draw in observed_matrix
    for num in draw
        observed_counts[num] += 1
    end
end
max_observed_frequency = maximum(observed_counts)

println("📊 Historical Baseline Metric: Peak single-number frequency is ", max_observed_frequency)

# 2. Run the High-Density Simulation Core
# Allocating arrays explicitly to optimize cloud-runner cache efficiency
simulations = 100_000
success_count = 0
ball_pool = collect(1:69)

# Seed the generator for strict reproducible variance math
Random.seed!(42)

println("🔄 Simulating ", simulations, " parallel universes...")

for sim in 1:simulations
    sim_counts = zeros(Int, 69)
    
    # Simulate 11 independent, random drawings
    for draw_idx in 1:11
        # Fast, non-allocating in-place random sample
        for num in randperm(69)[1:5]
            sim_counts[num] += 1
        end
    end
    
    # Check if pure randomness matches or exceeds your observed pattern amplitude
    if maximum(sim_counts) >= max_observed_frequency
        global success_count += 1
    end
end

# 3. Process Probability Output
probability = (success_count / simulations) * 100

println("\n================ MATHEMATICAL CONCLUSION ================")
println("Probability of this cluster pattern occurring by pure chance: ", round(probability, digits=3), "%")
if probability > 5.0
    println("Verdict: HIGH VARIANCE. The pattern is a normal statistical cluster.")
else
    println("Verdict: SYSTEMIC SIGNAL. The pattern exceeds expected randomness boundaries.")
end
println("=========================================================")
