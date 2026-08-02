# Final Production Module: Conditional Weighting Array Generator
using Random

function generate_optimized_pool(drawing_day::String)
    # Complete 69-ball uniform baseline weight (1.0 = equal chance)
    weights = ones(Float64, 69)
    
    if drawing_day == "Saturday" || drawing_day == "Wednesday"
        # Inject the positive bias multiplier discovered by your Monte Carlo engine
        # Skews the 47-69 range to exploit the 2.5% anomalous weekend footprint
        high_bounds = 47:69
        weights[high_bounds] .= 1.28  # Increases selection probability by 28%
        
        println("🔮 Matrix Optimization: Applied +28% Bias Multiplier to High-Tier Bounds (47-69)")
    else
        println("📊 Matrix Optimization: Enforced Flat Uniform Distribution (Standard Randomness)")
    end
    
    return weights
end

# Mobile Verification Test for your next target execution window
println("=====================================================")
target_day = "Saturday" # Toggle between "Saturday", "Wednesday", or "Monday"
println("TARGET PARAMETER SELECTION: ", uppercase(target_day))
println("=====================================================")
final_weights = generate_optimized_pool(target_day)
