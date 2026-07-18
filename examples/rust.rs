use reqwest::header::{HeaderMap, HeaderValue};

#[tokio::main]
async fn main() -> Result<(), Box<dyn std::error::Error>> {
    let mut headers = HeaderMap::new();
    headers.insert("X-RapidAPI-Key", HeaderValue::from_static("YOUR_RAPIDAPI_KEY"));
    headers.insert("X-RapidAPI-Host", HeaderValue::from_static("vat-number-validator-eu-uk.p.rapidapi.com"));

    let client = reqwest::Client::new();
    let res = client.get("https://vat-number-validator-eu-uk.p.rapidapi.com/validate?vat=DE136695976&country=DE").headers(headers).send().await?;
    println!("{}", res.text().await?);
    Ok(())
}
