# Poland New Companies: KRS Registration Leads

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/poland-new-companies)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.002%20per%20company-brightgreen)](#pricing)

**Export newly registered Polish companies from the official KRS court register (Krajowy Rejestr Sądowy) with KRS number, NIP, REGON, company name, legal form, share capital, main activity (PKD), registered address, city, county, voivodeship and registration date.** Filter by voivodeship, city, legal form, keyword or capital. Fresh B2B leads every working day. No API key.

Poland registers about 250 new companies in the KRS every working day, most of them sp. z o.o.

**Try it now →** [apify.com/Turboextract/poland-new-companies](https://apify.com/Turboextract/poland-new-companies)

---

## Why this exists

- The KRS search shows one company at a time.
- There is no list of companies registered this week.
- Finding new companies by region or activity means checking each record.
- Sales, accounting and banking teams need new companies in one sheet.

---

## Who this is for

- **Accountants and bookkeepers** offering services to new companies
- **Banks and payment providers** reaching businesses that need accounts
- **B2B sales teams** selling software, insurance, office space or telecoms
- **Market researchers** tracking new businesses by region and sector
- **Investors** watching new companies in their sector

---

## What you get

```json
{
  "krs": "0001283011",
  "name": "DOBRE DOMY ŁÓDŹ SPÓŁKA Z OGRANICZONĄ ODPOWIEDZIALNOŚCIĄ",
  "legalFormShort": "sp. z o.o.",
  "legalFormEnglish": "limited liability company",
  "nip": "7282917775",
  "regon": "546301670",
  "registrationDate": "2026-12-03",
  "shareCapital": 5000,
  "currency": "PLN",
  "mainActivityCode": "68.12.A",
  "mainActivity": "REALIZACJA PROJEKTÓW BUDOWLANYCH ZWIĄZANYCH ZE WZNOSZENIEM BUDYNKÓW MIESZKALNYCH",
  "street": "UL. JASNA 34",
  "postcode": "92-780",
  "city": "ŁÓDŹ",
  "voivodeship": "ŁÓDZKIE"
}
```

The sample is shortened. Rows also include the full legal form, other activities, municipality, county, board size, number of partners and a link to the KRS record. Rows never include personal names or ID numbers.

---

## How it works

```mermaid
flowchart LR
    A[Last N days] --> B[KRS daily bulletin]
    B --> C[Newest KRS entries]
    C --> D[Current KRS extract]
    D --> E[Filters: region, form, keyword]
    E --> F[Rows]
```

---

## Quick start

1. Click **Try for free**.
2. Set **Registered within days**, like `7`.
3. Add filters, like **Voivodeships** `mazowieckie` or **Keywords** `oprogramowanie`.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~poland-new-companies/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"registeredWithinDays": 7, "cities": ["Warszawa"], "maxResults": 200}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/poland-new-companies").call(run_input={"registeredWithinDays": 3, "legalForms": ["sp. z o.o."]})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["name"], row["nip"], row["city"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `registeredWithinDays` | 3 | Companies registered in the last N days (max 31) |
| `voivodeships` | – | Regions, like mazowieckie or slaskie |
| `cities` | – | Cities, like Warszawa or Kraków |
| `legalForms` | sp. z o.o. | sp. z o.o., PSA, SA, SKA, sp.k., sp.j., sp.p. and more |
| `keywords` | – | Words in the name or activity |
| `minCapital` | 0 | Skip companies with smaller share capital (PLN) |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.002 per company delivered.** 1,000 new companies cost $2.

| Option | 1,000 companies |
|---|---|
| **Poland New Companies** | **$2** |
| Commercial Polish lead lists | $100+ |
| Copying from the KRS search by hand | days |

---

## Common use cases

- **Accounting leads**: every new sp. z o.o. in your city this week
- **Bank and fintech outreach**: companies that need an account now
- **Sector monitoring**: new construction, IT or transport companies
- **Regional reports**: new companies per voivodeship
- **CRM enrichment**: NIP and REGON for matching other sources

---

## Tips for best results

- Run it every day with **Registered within days** set to 1 for a daily lead feed.
- Activities are in Polish, so search keywords like `oprogramowanie`, `transport` or `budow`.
- Use the NIP to check VAT status in the Polish VAT register.

---

## Pairs well with

- [France New Companies](https://apify.com/Turboextract/france-new-companies): new French companies from BODACC
- [Latvia New Companies](https://apify.com/Turboextract/latvia-new-companies): new Latvian companies
- [GLEIF LEI Companies](https://apify.com/Turboextract/gleif-lei-companies): legal entity identifiers worldwide

---

## FAQ

**Do I need a key?** No. The actor uses the public KRS API of the Polish Ministry of Justice.

**Does it include sole traders?** No. Sole traders are in CEIDG, not the KRS. This actor covers companies and partnerships.

**Does it include owners or directors?** No. The KRS masks their names, and rows only include the board size and number of partners.

**How fresh is the data?** Same day. Companies show up on the day they are entered in the register.

**Does it include associations?** No. It reads the business register only.

---

## SEO keywords

Poland new companies, KRS scraper, Polish company register API, nowe spółki KRS, new sp. z o.o. list, Polish B2B leads, KRS export, Poland company registrations

---

## Support

- Actor page: https://apify.com/Turboextract/poland-new-companies
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
