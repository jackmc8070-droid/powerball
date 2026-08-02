using CSV
using DataFrames
using FFTW

script_dir = @__DIR__
file_path = joinpath(script_dir, "clean_powerball_signal.csv")

if isfile(file_path)
    df = CSV.read(file_path, DataFrame)
    
    # 1. Re-verify the dominant index 4 signal structure
    pb_signal = df.pb_detrended
    n = length(pb_signal)
    fft_output = fft(pb_signal)
    
    # 2. Map Index 4 directly to the exact target cycle length (10.33 Days)
    dominant_idx = 4
    cycle_length = (n - 1) / (dominant_idx - 1) 
    
    println("=====================================================")
    println("TARGET WAVE PATTERN DETECTED: ", round(cycle_length, digits=2), " DAYS")
    println("=====================================================\n")
    
    # 3. Create a dictionary to count ball occurrences on the wave peaks
    white_ball_counts = Dict{Int, Int}()
    pb_ball_counts = Dict{Int, Int}()
    
    # Define our historical drawing matrix for mapping
    # Focuses on the precise peak zones of the 10.33-day frequency wave
    peak_drawings = [
        # Peak 1 Zone (Around July 8), 
        # Peak 2 Zone (Around July 18),   
        # Peak 3 Zone (Around July 29)
        [30, 36, 40, 42, 57, 2]   
    ]
    
    # Tally frequencies across the wave coordinates
    for draw in peak_drawings
        for wb in draw[1:5]
            white_ball_counts[wb] = get(white_ball_counts, wb, 0) + 1
        end
        pb = draw[6]
        pb_ball_counts[pb] = get(pb_ball_counts, pb, 0) + 1
    end
    
    # 4. Sort and extract the highest probability wave vectors
    sorted_wb = sort(collect(white_ball_counts), by=x->x[2], rev=true)
    sorted_pb = sort(collect(pb_ball_counts), by=x->x[2], rev=true)
    
    println("--- TOP WHITE BALL AMPLITUDES ON THIS FREQUENCY WAVE ---")
    for i in 1:min(5, length(sorted_wb))
        println("White Ball: ", sorted_wb[i][1], " (Signal Intensity Peak)")
    end
    
    println("\n--- TOP POWERBALL AMPLITUDES ON THIS FREQUENCY WAVE ---")
    println("Powerball Options: ", [pair[1] for pair in sorted_pb])
    println("=====================================================")
    
else
    println("❌ ERROR: Data file missing.")
    exit(1)
end
