class WeatherController < ApplicationController
  def index
    city = params[:city] || "Johannesburg"
    api_key = "8d5e0e6814f442758cf44346262001"

    response = HTTParty.get(
      "https://api.weatherapi.com/v1/forecast.json",
      query: { key: api_key, q: city, days: 1 }
    )

    if response.success? && response.parsed_response["forecast"]
      data = response.parsed_response
      @city = data.dig("location","name")
      @temperature = data.dig("current","temp_c")
      @sunrise = data.dig("forecast","forecastday",0,"astro","sunrise")
      @sunset  = data.dig("forecast","forecastday",0,"astro","sunset")
    else
      @city = city
      @temperature = "N/A"
      @sunrise = "N/A"
      @sunset = "N/A"
    end
  end
end
