using HTTP, CSV, DataFrames, Dates

function download_powerball_data()
    url = "https://ny.gov"
    
    # Pass browser headers directly through Julia's HTTP package
    headers = ["User-Agent" => "Mozilla/5.0"]
    response = HTTP.get(url, headers)
    
    df = CSV.read(response.body, DataFrame)
    println("Successfully fetched $(nrow(df)) raw historical lottery rows directly into Julia.")
end

download_powerball_data()
