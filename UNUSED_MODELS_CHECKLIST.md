# Unused Models Found

The following models have zero downstream references and may be candidates for removal:

## Models to Review

- [ ] **stg_unused_model** - Located in `models/staging/stg_unused_model.sql`
  - Not referenced by any other models
  - Not exposed via exposures
  - Consider removing if truly unused

- [ ] **customer_orders** - Located in `models/marts/customer_orders.sql`  
  - Not referenced by any other models
  - May be a final output model used by BI tools or reports
  - Verify if this is consumed outside of dbt before removing

## Next Steps

1. Review each model to confirm it's truly unused
2. Check if models are consumed by external systems, BI tools, or reports
3. Consider adding exposures to document external dependencies
4. Remove confirmed unused models
5. Update any documentation that references removed models

**Note**: customer_orders appears to be a mart/final output model and may be intentionally unreferenced within dbt while being consumed externally.