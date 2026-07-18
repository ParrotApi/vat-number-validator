import requests

url = "https://vat-number-validator-eu-uk.p.rapidapi.com/validate"
querystring = {"vat": "DE136695976", "country": "DE"}
headers = {
    "X-RapidAPI-Key": "YOUR_RAPIDAPI_KEY",
    "X-RapidAPI-Host": "vat-number-validator-eu-uk.p.rapidapi.com",
}

response = requests.get(url, headers=headers, params=querystring)
print(response.json())
