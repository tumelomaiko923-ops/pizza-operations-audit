# Pizza Operations Audit

End-to-end pizza operations audit from a PostgreSQL master view (`vw_pizza_operations_summary.sql`) to a styled Power BI report (`pizza_operations_audit.pbix`).

## Headline Metrics
- **Orders:** 21.871K
- **Revenue:** 239M
- **Ingredient Shortage Share:** 20.32%
- **Heavy Traffic Share:** 57.98%

## Key Findings & Scope
- **Oven Prep:** Flat across `Deck_1`, `Conveyor_1`, and `Deck_2` (~2.0 mins)
- **Delivery Spike:** Heavy traffic jumps delivery times to ~29.0 mins vs. ~19.0 mins baseline
- **Scope Guardrails:** Dispatched deliveries only; `TIME` calculations safeguarded against midnight wraparounds
- **Visual Palette:** `#F8F9FA` canvas, `#FFFFFF` cards, `#2B2D42` / `#6C757D` neutrals, `#D62828` / `#E76F51` callouts

## Screenshots
![Dashboard View 1](Screenshot%20(121).png)
![Dashboard View 2](Screenshot%20(122).png)
