import axios from 'axios';

const options = {
  method: 'GET',
  url: 'https://vat-number-validator-eu-uk.p.rapidapi.com/validate',
  params: {vat: 'DE136695976', country: 'DE'},
  headers: {
    'X-RapidAPI-Key': 'YOUR_RAPIDAPI_KEY',
    'X-RapidAPI-Host': 'vat-number-validator-eu-uk.p.rapidapi.com',
  },
};

const { data } = await axios.request(options);
console.log(data);
