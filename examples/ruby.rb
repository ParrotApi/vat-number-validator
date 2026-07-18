require 'uri'
require 'net/http'

url = URI("https://vat-number-validator-eu-uk.p.rapidapi.com/validate?vat=DE136695976&country=DE")
http = Net::HTTP.new(url.host, url.port)
http.use_ssl = true

request = Net::HTTP::Get.new(url)
request["X-RapidAPI-Key"] = 'YOUR_RAPIDAPI_KEY'
request["X-RapidAPI-Host"] = 'vat-number-validator-eu-uk.p.rapidapi.com'

response = http.request(request)
puts response.read_body
