# Blinkit Delivery SLA Diagnostic — Requirements & KPI Definition

## 1. Project Overview

Blinkit promises delivery within 10 minutes. However, the regional operations director has noticed that the percentage of orders meeting this promise is decreasing in Mumbai and Bengaluru.

The current city-wide average does not show which dark-store clusters, operating hours or product categories are contributing to the problem.

The purpose of this project is to analyse four weeks of simulated order data, identify the areas with lower delivery compliance and provide useful findings to support better allocation of riders and operational staff.

## 2. Stakeholder Analysis

| Stakeholder | Interest | Influence | Quadrant | Action |
|---|---|---|---|---|
| Regional Operations Director | Cares a lot | Can change, approve or block | Manage Closely | Share weekly findings and support operational decisions |
| City Operations Managers | Cares a lot | Can change, approve or block | Manage Closely | Provide city and cluster-level performance details |
| Dark-store Managers | Cares a lot | Cannot change the project | Keep Informed | Share cluster-level problems and findings |
| Rider-Fleet Lead | Cares a lot | Can change, approve or block | Manage Closely | Share rider allocation priorities |
| Finance Team | Cares less | Can change, approve or block | Keep Satisfied | Provide summaries of resource requirements |
| Category Team | Cares a lot | Cannot change the project | Keep Informed | Share category-wise delivery performance |
| Data / BI Team | Cares less | Cannot change the project | Monitor | Maintain consistent calculations and data quality |

### Ownership of official numbers

The Data / BI team is responsible for maintaining the official KPI calculation and reporting definition. The operations data owner is responsible for the accuracy of order timestamps and delivery status. The Regional Operations Director owns the business target and operational decisions.

These roles are defined for this project exercise.

## 3. Questions and Playback

### Rewritten questions

**1. Original:** Do you want a bar chart or a line chart?

**Improved:** How would you like to compare delivery performance across clusters and understand changes over time?

**Reason:** The original question focuses on the chart type instead of understanding the information required.

**2. Original:** Should it be real-time?

**Improved:** How frequently do you need delivery performance information to make operational decisions?

**Reason:** The original question focuses on a technical feature without understanding the actual decision-making frequency.

**3. Original:** Do you need every late order listed?

**Improved:** What level of detail would help you identify the clusters, operating hours and product categories contributing to lower delivery compliance?

**Reason:** The original assumes that listing individual orders will solve the problem instead of identifying common patterns.

### Playback

The director initially requested a real-time dashboard containing every late order across all stores. After understanding her requirements, the main need is to identify which dark-store clusters and operating hours have lower delivery compliance. Since weekly reporting is sufficient for her operational review, the project will focus on analysing weekly performance rather than monitoring every order in real time. I will build a simulated four-week order database, analyse delivery performance using SQL, verify the results through spreadsheet statistics and prepare a dashboard specification and report with recommendations for improving operations.

## 4. Ask → Need → Build

| What the director asked | What she actually needs | What I will build |
|---|---|---|
| Real-time dashboard | Regular information about underperforming clusters | Weekly cluster-level compliance analysis |
| Every late order listed | Identification of repeated delivery problems | Ranked cluster and hour-band combinations |
| City-wide compliance figure | Comparison between different locations and product categories | City, cluster, hour-band and category analysis |
| Add riders everywhere | Evidence to decide where additional resources are required | Analysis of the three worst-performing segments |

### Need Statement

The Regional Operations Director needs to identify underperforming dark-store clusters and operating hours every week so that rider and staffing resources can be directed towards areas requiring improvement.

## 5. KPI Definition

### KPI: Sub-10-Minute Compliance

| Field | Definition |
|---|---|
| Name | Sub-10-Minute Compliance |
| Definition | Percentage of delivered orders completed within or exactly at 10 minutes |
| Question answered | What percentage of delivered orders meet the 10-minute delivery promise? |
| Formula | SUM(within_sla) × 100.0 / COUNT(delivery_minutes) |
| Counted on | Delivered orders only. Cancelled orders are excluded. |
| Date used | order_date |
| Cut by | City, cluster, hour band and product category |
| Target | At least 80% in every cluster and every hour band |
| Deadline | End of the next quarter |
| Starting point | Pending Part B Task 3 calculation |
| Owner | Regional Operations Director |
| Source | orders table in blinkit_sla.db |

### SLA Calculation Rule

An order is considered on time when:

`delivery_minutes <= 10`

An order delivered in exactly 10 minutes is included as compliant. Cancelled orders have no delivery time and are excluded from the calculation.

### Boundary Note

The difference between `delivery_minutes <= 10` and `delivery_minutes < 10` is important because an order delivered in exactly 10 minutes has fulfilled the stated delivery promise. According to the prescribed dataset checkpoints, overall compliance is 79.01% using `<= 10`, whereas it is 57.75% using `< 10`. Therefore, the inclusive boundary must be followed throughout the project to avoid understating delivery performance. Both values will be verified against the SQL results in Part B.

## 6. Decision Log

| Date | Decision | Roles involved | Why it matters |
|---|---|---|---|
| 07-12-2026 | Use delivery_minutes <= 10 as the compliance boundary and exclude cancelled orders | Regional Operations Director (requirement owner), Analyst | Ensures that the KPI is calculated consistently |
| 07-12-2026 | Use weekly reporting and focus on clusters, hour bands and categories | Regional Operations Director (requirement owner), Analyst | Keeps the analysis aligned with the actual operational requirement |

## 7. Out of Scope

1. **Real-time order monitoring:** The director has confirmed that weekly reporting is sufficient for the operational review.

2. **Live rider tracking:** The project focuses on delivery performance patterns rather than individual rider locations.

3. **Actual Blinkit operational data:** Only simulated data is used, so the findings do not represent actual Blinkit operations.

4. **Predictive delivery modelling:** The main objective is to understand existing performance patterns and identify bottlenecks rather than predict future delivery times.

---

