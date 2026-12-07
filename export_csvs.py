
import sqlite3
import csv

conn = sqlite3.connect("blinkit_sla.db")


def export_csv(filename, query):
    cursor = conn.execute(query)
    columns = [item[0] for item in cursor.description]
    rows = cursor.fetchall()

    with open(filename, "w", newline="", encoding="utf-8") as file:
        writer = csv.writer(file)
        writer.writerow(columns)
        writer.writerows(rows)

    print(f"{filename}: {len(rows)} rows exported")


# 1. Cluster-hour cells with rankings
export_csv(
    "cluster_band_cells.csv",
    """
    WITH cell_stats AS (
        SELECT
            d.city,
            d.cluster,
            h.band,
            d.cluster || ' - ' || h.band AS cell_label,
            COUNT(o.delivery_minutes) AS delivered_orders,
            SUM(o.within_sla) AS within_sla_orders,
            ROUND(
                SUM(o.within_sla) * 100.0 /
                COUNT(o.delivery_minutes), 2
            ) AS compliance_pct,
            ROUND(AVG(o.delivery_minutes), 2) AS avg_minutes
        FROM orders o
        INNER JOIN dark_stores d ON o.store_id = d.store_id
        INNER JOIN hour_bands h
            ON STRFTIME('%H', o.order_ts) = h.hour_text
        WHERE o.status = 'Delivered'
        GROUP BY d.city, d.cluster, h.band
        HAVING COUNT(o.delivery_minutes) >= 150
    ),
    ranked_cells AS (
        SELECT
            *,
            RANK() OVER (
                PARTITION BY city ORDER BY compliance_pct ASC
            ) AS rank_in_city,
            RANK() OVER (
                ORDER BY compliance_pct ASC
            ) AS rank_overall
        FROM cell_stats
    )
    SELECT
        city, cluster, band, cell_label,
        delivered_orders, within_sla_orders,
        compliance_pct, avg_minutes,
        rank_overall
    FROM ranked_cells
    ORDER BY rank_overall
    """
)


# 2. Daily compliance
export_csv(
    "daily_compliance.csv",
    """
    SELECT
        order_date,
        COUNT(*) AS delivered_orders,
        SUM(within_sla) AS within_sla_orders,
        ROUND(SUM(within_sla) * 100.0 / COUNT(*), 2)
            AS compliance_pct
    FROM orders
    WHERE status = 'Delivered'
    GROUP BY order_date
    ORDER BY order_date
    """
)


# 3. Category compliance
export_csv(
    "category_compliance.csv",
    """
    SELECT
        category,
        COUNT(*) AS delivered_orders,
        ROUND(SUM(within_sla) * 100.0 / COUNT(*), 2)
            AS compliance_pct
    FROM orders
    WHERE status = 'Delivered'
    GROUP BY category
    ORDER BY compliance_pct ASC
    """
)


# 4. KPI summary
export_csv(
    "kpi_summary.csv",
    """
    SELECT
        ROUND(
            100.0 * SUM(within_sla) / COUNT(*), 2
        ) AS overall_compliance_pct,

        ROUND(
            100.0 * SUM(
                CASE WHEN order_date BETWEEN '2026-10-05'
                AND '2026-10-11' THEN within_sla ELSE 0 END
            ) / SUM(
                CASE WHEN order_date BETWEEN '2026-10-05'
                AND '2026-10-11' THEN 1 ELSE 0 END
            ), 2
        ) AS first_7_days_pct,

        ROUND(
            100.0 * SUM(
                CASE WHEN order_date BETWEEN '2026-10-26'
                AND '2026-11-01' THEN within_sla ELSE 0 END
            ) / SUM(
                CASE WHEN order_date BETWEEN '2026-10-26'
                AND '2026-11-01' THEN 1 ELSE 0 END
            ), 2
        ) AS last_7_days_pct

    FROM orders
    WHERE status = 'Delivered'
    """
)


# 5. Delivery minutes for the worst cell in each city
#    and the best-performing cell overall
export_csv(
    "focus_delivery_minutes.csv",
    """
    WITH cell_stats AS (
        SELECT
            d.city,
            d.cluster,
            h.band,
            ROUND(
                SUM(o.within_sla) * 100.0 /
                COUNT(o.delivery_minutes), 2
            ) AS compliance_pct
        FROM orders o
        INNER JOIN dark_stores d ON o.store_id = d.store_id
        INNER JOIN hour_bands h
            ON STRFTIME('%H', o.order_ts) = h.hour_text
        WHERE o.status = 'Delivered'
        GROUP BY d.city, d.cluster, h.band
        HAVING COUNT(o.delivery_minutes) >= 150
    ),
    ranked_cells AS (
        SELECT
            *,
            RANK() OVER (
                PARTITION BY city ORDER BY compliance_pct ASC
            ) AS rank_in_city,
            RANK() OVER (
                ORDER BY compliance_pct ASC
            ) AS rank_overall
        FROM cell_stats
    )
    SELECT
        o.order_id,
        d.city,
        d.cluster,
        h.band,
        o.delivery_minutes
    FROM orders o
    INNER JOIN dark_stores d ON o.store_id = d.store_id
    INNER JOIN hour_bands h
        ON STRFTIME('%H', o.order_ts) = h.hour_text
    INNER JOIN ranked_cells r
        ON d.city = r.city
        AND d.cluster = r.cluster
        AND h.band = r.band
    WHERE o.status = 'Delivered'
      AND (
          r.rank_in_city = 1
          OR r.rank_overall = (
              SELECT MAX(rank_overall) FROM ranked_cells
          )
      )
    ORDER BY d.cluster, h.band, o.order_id
    """
)

conn.close()
print("All five CSV exports completed.")
