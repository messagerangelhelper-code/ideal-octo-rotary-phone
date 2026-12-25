# AnswerPro

AI receptionist for any business: answers phone calls and website chat, asks the right questions for each profession, and sends every lead to the owner (email, plus an alert call when it's urgent).

- `web/` — the app (Render static site): `index.html` owner dashboard, `chat.html` customer chat page, `widget.js` website chat bubble.
- `supabase/migrations/` — database tables (`ap_businesses`, `ap_conversations`).
- Server code lives in the CashCow API (`answerpro.py` in the CashCow- repo), routes under `/api/ap/`.

Twilio: for each business number, "A call comes in" → Webhook, HTTP POST, `https://cashcow-reviews-api.onrender.com/api/ap/voice`.
