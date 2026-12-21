# Jeeva Mobiles Backend

Node.js + Express + PostgreSQL API. This is a starter backend; frontend connection is a separate next step.

## Local run
1. Install Node.js 20+ and PostgreSQL.
2. Create database `jeeva_mobiles`.
3. Copy `.env.example` to `.env` and fill in values.
4. Run `npm install`, then `npm start`.
5. Check `http://localhost:3000/api/health`.

Tables are created on startup. Demo products are inserted only when the catalogue is empty. Replace demo listings/prices before launch. Prices are integer paise: ₹18,999 = `1899900`.

## Deploy on Render
1. Upload the CONTENTS of this folder to a new GitHub repository named `jeeva-mobiles-backend` (do not upload the ZIP alone).
2. Create a PostgreSQL database in Render.
3. Create a Render Web Service connected to that repo; build command `npm install`, start command `npm start`.
4. Add Render environment variables: `NODE_ENV=production`, `DATABASE_URL` (Render DB URL), `PGSSL=true` only if your DB connection requires SSL, `JWT_SECRET` (random secret 32+ characters), `ADMIN_EMAIL`, `ADMIN_PASSWORD` (12+ characters), `FRONTEND_ORIGIN=https://dharunm769-creator.github.io`.
5. Deploy and test `https://YOUR-SERVICE.onrender.com/api/health`. It should report database connected.

Never commit `.env` or passwords/secrets. This package has API endpoints but not a visual admin dashboard yet.

## API
- GET `/api/health`
- GET `/api/products`
- POST `/api/orders` (customer details and item `product_id`/`quantity`; server calculates prices from DB)
- POST `/api/admin/login` (returns bearer token)
- GET `/api/orders` (admin token required)
- PATCH `/api/orders/:id/status` (admin token required)
- POST `/api/products` and PATCH `/api/products/:id` (admin token required)

## Connect frontend after deployment
Set the Render service URL in the existing frontend `app.js`:
```js
const API_BASE = "https://YOUR-SERVICE.onrender.com";
const response = await fetch(`${API_BASE}/api/products`);
const data = await response.json();
```
Checkout must POST customer details and `{items:[{product_id:1,quantity:1}]}` to `${API_BASE}/api/orders`. The current frontend still needs this integration before orders are stored in PostgreSQL. Test with sample data first. Do not store payment-card details in your own database; use a payment provider for online payments.
