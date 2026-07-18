<?php
$curl = curl_init();
curl_setopt_array($curl, [
    CURLOPT_URL => "https://vat-number-validator-eu-uk.p.rapidapi.com/validate?vat=DE136695976&country=DE",
    CURLOPT_RETURNTRANSFER => true,
    CURLOPT_HTTPHEADER => [
        "X-RapidAPI-Key: YOUR_RAPIDAPI_KEY",
        "X-RapidAPI-Host: vat-number-validator-eu-uk.p.rapidapi.com",
    ],
]);
$response = curl_exec($curl);
curl_close($curl);
echo $response;
