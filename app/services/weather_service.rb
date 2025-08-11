class WeatherService
  require 'net/http'
  require 'json'

  def self.get_weather_json(location)
    api_key = Rails.application.credentials.weatherapi[:key]
    url = "http://api.weatherapi.com/v1/forecast.json?key=#{api_key}&q=#{location}&days=1&aqi=no&alerts=no"
    uri = URI(url)
    response = Net::HTTP.get(uri)
    JSON.parse(response)
  end

  def self.get_weather(location)
    json_response = get_weather_json(location)
    return {
      temp_6am: json_response['forecast']['forecastday'][0]['hour'][6]['temp_f'],
      temp_9pm: json_response['forecast']['forecastday'][0]['hour'][21]['temp_f'],
      rain_9pm: json_response['forecast']['forecastday'][0]['hour'][21]['chance_of_rain'],
      humidity_9pm: json_response['forecast']['forecastday'][0]['hour'][21]['humidity'],
      high_temp: json_response['forecast']['forecastday'][0]['day']['maxtemp_f'],
      low_temp: json_response['forecast']['forecastday'][0]['day']['mintemp_f']
    }
  end
end