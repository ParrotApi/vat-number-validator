import Foundation

var request = URLRequest(url: URL(string: "https://vat-number-validator-eu-uk.p.rapidapi.com/validate?vat=DE136695976&country=DE")!)
request.httpMethod = "GET"
request.setValue("YOUR_RAPIDAPI_KEY", forHTTPHeaderField: "X-RapidAPI-Key")
request.setValue("vat-number-validator-eu-uk.p.rapidapi.com", forHTTPHeaderField: "X-RapidAPI-Host")

let (data, _) = try await URLSession.shared.data(for: request)
print(String(data: data, encoding: .utf8)!)
