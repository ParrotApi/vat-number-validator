val client = OkHttpClient()

val request = Request.Builder()
    .url("https://vat-number-validator-eu-uk.p.rapidapi.com/validate?vat=DE136695976&country=DE")
    .get()
    .addHeader("X-RapidAPI-Key", "YOUR_RAPIDAPI_KEY")
    .addHeader("X-RapidAPI-Host", "vat-number-validator-eu-uk.p.rapidapi.com")
    .build()

val response = client.newCall(request).execute()
println(response.body?.string())
