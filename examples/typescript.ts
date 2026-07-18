const url = 'https://vat-number-validator-eu-uk.p.rapidapi.com/validate?vat=DE136695976&country=DE';

const response = await fetch(url, {
  method: 'GET',
  headers: {
    'X-RapidAPI-Key': 'YOUR_RAPIDAPI_KEY',
    'X-RapidAPI-Host': 'vat-number-validator-eu-uk.p.rapidapi.com',
  } as Record<string, string>,
});

const data: unknown = await response.json();
console.log(data);
