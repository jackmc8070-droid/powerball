using CSV
using DataFrames
using FFTW

script_dir = @__DIR__
file_path = joinpath(script_dir, "clean_powerball_signal.csv")

if isfile(file_path)
    # 1. Read the clean Colab matrix
    df = CSV.read(file_path, DataFrame)
    pb_signal = df.pb_detrended
    n = length(pb_signal)
    
    # 2. Execute Fast Fourier Transform
    fft_output = fft(pb_signal)
    power_spectrum = abs2.(fft_output) / n
    half_span = 1:div(n, 2)
    positive_power = power_spectrum[half_span]
    
    # 3. Dynamic slicing to avoid out-of-bounds crashes
    # Safely look only at numbers beyond the zero-frequency baseline
    if length(positive_power) > 1
        dynamic_zone = positive_power[2:end]
        # Find local index, then offset back to the original spectrum positions
        local_idx = argmax(dynamic_zone)
        dominant_idx = local_idx + 1
    else
        dominant_idx = 1
    end
    
    println("=== QUANT FREQUENCY SPECTRUM ANALYSIS COMPLETE ===")
    println("Dominant Hidden Signal Frequency Index Point: ", dominant_idx)
    println("Spectral Magnitude Peak Value: ", positive_power[dominant_idx])
    println("================================================")
else
    println("❌ ERROR: Data file not found.")
    exit(1)
end
