# FoodRadar ER Diagram

```mermaid
erDiagram
 USER ||--o{ FAVOURITE : saves
 USER ||--o{ SEARCH_HISTORY : performs
 USER {
  bigint id PK
  varchar name
  varchar email UK
  varchar password_hash
  varchar role
  boolean active
 }
 FAVOURITE {
  bigint id PK
  bigint user_id FK
  varchar google_place_id
  varchar place_name
 }
 SEARCH_HISTORY {
  bigint id PK
  bigint user_id FK
  varchar location_label
  int radius_meters
  varchar search_keyword
 }
 FOOD_GUIDE {
  bigint id PK
  varchar title
  varchar area
  varchar category
  varchar description
  boolean active
 }
```

Exactly four tables. Google Places businesses are not copied into a FoodRadar restaurant table.
