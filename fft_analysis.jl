    # Calculate Power Spectral Density (PSD)
    power_spectrum = abs2.(fft_output) / n
    half_span = 1:div(n, 2)
    positive_power = power_spectrum[half_span]
    
    # --- FIXED LINE FOR MOBILE: Skip index 1 (0Hz) to force dynamic cycle matching ---
    # This ignores the flat average and isolates true wave oscillations
    dynamic_power_zone = positive_power[2:end]
    dominant_idx = argmax(dynamic_power_zone) + 1 
    
    println("=== QUANT FREQUENCY SPECTRUM ANALYSIS COMPLETE ===")
    println("Dominant Hidden Signal Frequency Index Point: ", dominant_idx)
    println("Spectral Magnitude Peak Value: ", positive_power[dominant_idx])
    println("================================================")

