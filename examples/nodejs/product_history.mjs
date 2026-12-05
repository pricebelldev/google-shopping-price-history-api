// Price History of Any Product ID – Node.js example (Node 18+, ES module)
// Usage: PRICEBELL_API_KEY=your-key node product_history.mjs

const headers = { Authorization: `Bearer ${process.env.PRICEBELL_API_KEY}`, "Content-Type": "application/json" };

const params = new URLSearchParams({
  "google_product_id": "6883422599141817139",
  "marketplace": "us",
  "days": "90",
});
const response = await fetch(`https://www.pricebell.dev/api/v1/history?${params}`, { headers });
if (!response.ok) {
  console.error(`HTTP ${response.status}: ${await response.text()}`);
  process.exit(1);
}

console.log(JSON.stringify(await response.json(), null, 2));
