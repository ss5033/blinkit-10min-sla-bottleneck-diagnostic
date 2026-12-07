# Blinkit Delivery SLA Diagnostic — One-Page Report

## Delivery compliance is below target, with clear cluster and category bottlenecks

**Audience:** Regional Operations Director  
**Review frequency:** Weekly  
**Data period:** 5 October–1 November 2026  
**Data source:** Simulated order records generated using Python and analysed using SQLite and Google Sheets.

### Decision Required

Prioritise operational investigation and resource planning for underperforming cluster-hour combinations before the next weekly review. Assess whether rider and staff allocation should be adjusted, and review promotion activity in affected areas.

### Key Findings

- Overall 10-minute delivery compliance is **79.01%**, below the 80% target.
- Compliance declined from **80.97% in the first seven days** to **76.14% in the last seven days**.
- **Whitefield – Lunch (42.63%)**, **Andheri – Evening (48.49%)** and **Koramangala – Evening (59.54%)** are the three weakest cluster-hour cells.
- **Fruits & Vegetables** has the lowest category compliance at **62.40%**.
- **Thane – Morning** performs best among the cells, with **93.40%** compliance.

### Recommended Actions

1. **Investigate** rider availability and order load in Whitefield during Lunch and Andheri during Evening before changing staffing levels.
2. **Review** Koramangala Evening operations to identify possible delivery bottlenecks.
3. **Examine** the Fruits & Vegetables order-handling process to identify factors associated with its lower compliance.
4. **Monitor** the final seven-day trend and compare results at the next weekly review before making promotion decisions.

### Next Steps and Ownership

- Regional Operations Director: Review resource-allocation proposals before the next weekly review.
- Cluster Operations Teams: Investigate the three lowest-performing cells and report findings by 14 December 2026.
- Category Operations Team: Review Fruits & Vegetables performance and report findings by 14 December 2026.

### Evidence

Supporting analysis is available in `cluster_band_cells.csv`, `daily_compliance.csv`, `category_compliance.csv`, `kpi_summary.csv` and `focus_delivery_minutes.csv`. Statistical analysis is provided in `blinkit_sla_analysis.xlsx`.

### Limitations

The dataset is simulated and does not represent actual Blinkit operations. The analysis identifies performance patterns but cannot establish their causes. Daily values are subject to variation because approximately 200 delivered orders are recorded per day. Findings should therefore be reviewed over weekly periods.