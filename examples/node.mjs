// Poland New Companies - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// New IT companies
const run = await client.actor('Turboextract/poland-new-companies').call({
    "registeredWithinDays": 7,
    "keywords": [
        "oprogramowanie"
    ],
    "maxResults": 100
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.name, item.nip, item.city);
}
