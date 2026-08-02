using Random

println("=====================================================")
println("       MASTER PRODUCTION & DIRECT PRINT SYSTEM       ")
println("=====================================================\n")

function execute_analysis_and_print(target_day::String)
    # 1. Initialize Baseline Arrays for 69 White Balls and 26 Powerballs
    wb_weights = ones(Float64, 69)
    pb_weights = ones(Float64, 26)
    
    # 2. Apply Conditional Logic Based on Your Monte Carlo Discoveries
    if target_day == "Saturday" || target_day == "Wednesday"
        wb_weights[47:69] .= 1.28
        pb_weights[1:13] .= 1.15  
        
        wb_status = "Applied +28% Bias Multiplier to High-Tier Bounds (47-69)"
        pb_status = "Applied +15% Bias Multiplier to Low-Tier Red Balls (1-13)"
    else
        wb_status = "Enforced Flat Uniform Distribution (Standard Randomness)"
        pb_status = "Enforced Flat Uniform Distribution (Standard Randomness)"
    end
    
    # 3. Print the Output Report Directly into the Cloud Runner Logs
    println("=====================================================")
    println("QUANTITATIVE PROBABILITY DISTRIBUTION WEIGHT REPORT")
    println("Target Drawing Profile: ", uppercase(target_day))
    println("=====================================================\n")
    
    println("[WHITE BALL MATRIX CONFIGURATION]")
    println("Status: ", wb_status)
    println("Sample Baseline Weights (Balls 1-5):   ", round.(wb_weights[1:5], digits=2))
    println("Sample Optimized Weights (Balls 47-51): ", round.(wb_weights[47:51], digits=2))
    println("\n[POWERBALL RED MATRIX CONFIGURATION]")
    println("Status: ", pb_status)
    println("Sample Optimized Weights (PB 1-5):   ", round.(pb_weights[1:5], digits=2))
    println("Sample Baseline Weights (PB 22-26): ", round.(pb_weights[22:26], digits=2))
    println("\n=====================================================")
end

# Trigger execution loop for your target profile
target_day = "Saturday" 
execute_analysis_and_print(target_day)
