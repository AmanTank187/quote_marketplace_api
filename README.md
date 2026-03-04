Core tasks (aim: 60 min)
1) Models + constraints

Create:

Car(make:string, model:string)

QuoteRequest(user:references, car:references)

DealerOffer(quote_request:references, dealer:references, price_pence:integer)

Validations

price_pence integer, > 0

One offer per dealer per quote request

DB constraint (required for mid-level)

Add a unique index on dealer_offers for [:quote_request_id, :dealer_id]

2) Endpoints
Create quote request

POST /quote_requests
Payload:

{ "car_id": 1 }

Response:

{ "id": 10, "car_id": 1, "user_id": 1 }
Submit dealer offer

POST /quote_requests/:quote_request_id/offers
Payload:

{ "price_pence": 1999900 }

Rules:

If dealer already offered → return 422 with JSON error

If invalid price → 422

Response:

{ "id": 77, "quote_request_id": 10, "dealer_id": 2, "price_pence": 1999900 }
Show quote request summary

GET /quote_requests/:id

Response:

{
  "id": 10,
  "car": { "id": 1, "make": "Toyota", "model": "Yaris" },
  "offer_count": 3,
  "best_offer": { "dealer_id": 2, "price_pence": 1899900 }
}
