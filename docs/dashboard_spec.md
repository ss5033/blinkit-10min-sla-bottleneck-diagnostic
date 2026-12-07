\# Dashboard Specification – Blinkit Delivery SLA Diagnostic



\## 1. Dashboard Overview



The purpose of this dashboard is to analyse delivery performance and identify the store clusters and time periods where delivery delays are more common.



The dashboard uses the output CSV files generated from the SQL analysis. It focuses on overall SLA compliance, daily performance, cluster and time-band performance, and product category performance.



The SLA target used in this analysis is 80%. A delivery is considered within SLA when its delivery time is less than or equal to 10 minutes.



The dashboard contains five main views:



1\. Daily Compliance Trend

2\. Cluster and Time-Band Performance

3\. Worst N Cells

4\. Category-wise Compliance

5\. KPI Summary



\## 2. Data Sources



The following CSV files generated during the SQL analysis are used in Tableau.



| Worksheet | Data source | Purpose |

|---|---|---|

| Daily Compliance Trend | daily\_compliance.csv | To track daily SLA performance |

| Cluster-Band Cells | cluster\_band\_cells.csv | To compare store clusters and time bands |

| Worst N Cells | cluster\_band\_cells.csv | To identify the lowest-performing cells |

| Category Compliance | category\_compliance.csv | To compare product categories |

| KPI Summary | kpi\_summary.csv | To display the main performance values |



All the percentages displayed in the dashboard are based on the SQL-generated results.



\## 3. Worksheet Specifications



\### Worksheet 1 – Daily Compliance Trend



\*\*Objective:\*\* To understand how delivery compliance changes over the 28-day analysis period.



\- Data source: `daily\_compliance.csv`

\- Chart type: Line chart

\- Columns: `order\_date` (Day, continuous)

\- Rows: `AVG(compliance\_pct)`

\- Marks: Line

\- Colour: A single colour for the daily trend line.

\- Filters: Date range, if required.

\- Sorting: Dates arranged in chronological order.

\- Labels: Daily compliance values can be viewed through the marks and tooltips.



The lowest daily compliance value is 72.86% on 31 October 2026. The first day's compliance is 76.50%, while the last day's compliance is 73.91%.



The first seven days recorded an average compliance of 80.97%, whereas the last seven days recorded 76.14%. This indicates that performance was lower towards the end of the observation period.



\*\*Annotations:\*\* The lowest point is identified on the trend, and the final seven-day period is highlighted for comparison.



\### Worksheet 2 – Cluster-Band Cells



\*\*Objective:\*\* To identify which store cluster and delivery time-band combinations have the lowest SLA compliance.



\- Data source: `cluster\_band\_cells.csv`

\- Chart type: Horizontal bar chart

\- Columns: `AVG(compliance\_pct)`

\- Rows: `cell\_label`

\- Marks: Bar

\- Colour: The three lowest-performing cells are highlighted, while the remaining cells are shown in grey.

\- Labels: Compliance percentages displayed on the bars.

\- Sorting: Ascending order of compliance percentage.

\- Filters: City filter, where applicable.



The three major bottlenecks identified are:



| Cell | Compliance |

|---|---:|

| Whitefield – Lunch | 42.63% |

| Andheri – Evening | 48.49% |

| Koramangala – Evening | 59.54% |



These values show that performance is not uniform across all clusters and time bands. The results help identify where operational attention is required.



\### Worksheet 3 – Worst N Cells



\*\*Objective:\*\* To make it easier to examine the lowest-performing cells instead of viewing all 24 combinations at once.



\- Data source: `cluster\_band\_cells.csv`

\- Chart type: Horizontal bar chart

\- Columns: `AVG(compliance\_pct)`

\- Rows: `cell\_label`

\- Marks: Bar

\- Colour: A consistent highlight colour for the selected lowest-performing cells.

\- Labels: Compliance percentages displayed on the bars.

\- Sorting: Ascending order of compliance percentage.

\- Parameter: Integer parameter named `N`, with a current value of 3 and a range from 3 to 7.

\- Filter: Top-and-Bottom filtering controlled by the parameter, to display the lowest N cells.



\*\*At N = 3\*\*, the worksheet displays the three lowest-performing cells:



| Rank | Cluster – Time Band | Compliance |

|---:|---|---:|

| 1 | Whitefield – Lunch | 42.63% |

| 2 | Andheri – Evening | 48.49% |

| 3 | Koramangala – Evening | 59.54% |



\*\*At N = 5\*\*, the worksheet displays the five lowest-performing cells:



| Rank | Cluster – Time Band | Compliance |

|---:|---|---:|

| 1 | Whitefield – Lunch | 42.63% |

| 2 | Andheri – Evening | 48.49% |

| 3 | Koramangala – Evening | 59.54% |

| 4 | Andheri – Afternoon | 91.49% |

| 5 | Koramangala – Afternoon | 93.30% |



Thane – Morning has a compliance value of 93.40% and is the sixth value in this comparison. Therefore, it is not included when N = 5.



The parameter allows the viewer to change the number of lowest-performing cells displayed, from 3 to 7. This makes it easier to examine different levels of delivery performance.



The worksheet uses the same data source as Worksheet 2 so that both views can be compared easily.



\### Worksheet 4 – Category Compliance



\*\*Objective:\*\* To compare delivery compliance across the different product categories.



\- Data source: `category\_compliance.csv`

\- Chart type: Horizontal bar chart

\- Columns: `AVG(compliance\_pct)`

\- Rows: `category`

\- Marks: Bar

\- Colour: Fruits \& Vegetables is highlighted, while the remaining categories are shown in grey.

\- Labels: Compliance percentages displayed on the bars.

\- Sorting: Ascending order of compliance percentage.



The category-wise compliance values are:



| Category | Compliance |

|---|---:|

| Fruits \& Vegetables | 62.40% |

| Snacks \& Beverages | 83.56% |

| Dairy \& Bread | 84.74% |

| Category 4 | 81.63% |

| Category 5 | 84.57% |



Fruits \& Vegetables has the lowest compliance among the five categories shown. This makes it an important category for further investigation.



\### Worksheet 5 – KPI Summary



\*\*Objective:\*\* To provide a quick view of the main SLA performance figures without requiring the viewer to interpret multiple charts.



\- Data source: `kpi\_summary.csv`

\- Chart type: Text / Big Number view

\- Columns: Empty

\- Rows: Empty

\- Marks: Text

\- Labels: Large percentage values.

\- Colour: Simple, consistent formatting for readability.

\- Filters: No additional filters.



The three main KPI values displayed are:



| KPI | Value |

|---|---:|

| Overall compliance | 79.01% |

| First seven days average | 80.97% |

| Last seven days average | 76.14% |



The overall compliance is slightly below the target of 80%. The comparison between the first and last seven days also shows a decline in performance.



The KPI values are presented as separate text views and arranged together in the dashboard.



\## 4. Dashboard Layout and Interactivity



The executive dashboard brings the important views together in one place.



The dashboard uses a fixed layout of approximately 1200 × 768 pixels.



The layout contains:



1\. Dashboard title at the top.

2\. KPI summary section for the three main percentages.

3\. Daily compliance trend to show performance over time.

4\. Cluster and time-band comparison to identify bottlenecks.

5\. Worst N Cells view for a closer examination of poor-performing combinations.

6\. Category compliance view for product-wise comparison.



A City filter is provided for the Cluster-Band Cells worksheet. It is intended to help compare the performance of the selected city without changing the other views.



The Worst N Cells worksheet uses the overall cluster-band dataset and is kept independent of the City filter. This is important because the purpose of this view is to identify the lowest-performing cells across the complete dataset.



A bar selection in the Cluster-Band Cells view can also be used to filter the Worst N Cells view, allowing the selected cell to be examined separately.



For example, selecting Whitefield – Lunch displays that cell's compliance value of 42.63% in the corresponding filtered view.



The City filter is not intended to affect the daily trend, Worst N Cells, Category Compliance, or KPI Summary views.



\## 5. Story Points and Main Findings



The following five points summarise the observations from the analysis.



\*\*Story Point 1 – Overall SLA Performance\*\*



The overall compliance is 79.01%, which is below the target of 80%. This indicates that the delivery process needs improvement to consistently meet the SLA target.



\*\*Story Point 2 – Change in Daily Performance\*\*



The average compliance during the first seven days is 80.97%, compared with 76.14% during the last seven days. This shows a decline in the later part of the analysis period.



\*\*Story Point 3 – Major Cluster and Time-Band Bottlenecks\*\*



Whitefield – Lunch has the lowest compliance at 42.63%, followed by Andheri – Evening at 48.49% and Koramangala – Evening at 59.54%.



\*\*Story Point 4 – Category-wise Performance\*\*



Fruits \& Vegetables has a compliance value of 62.40%, which is considerably lower than the other four categories. This category should be examined further.



\*\*Story Point 5 – Comparing the Worst Performing Cells\*\*



The Worst N Cells view helps examine the lowest-performing combinations. At N = 3, it displays the three major bottlenecks. At N = 5, it expands the comparison to include Andheri – Afternoon at 91.49% and Koramangala – Afternoon at 93.30%. Thane – Morning, at 93.40%, is the next cell in the ranking.



\## 6. Conclusion



The dashboard provides a consolidated view of delivery SLA performance using the results obtained from SQL analysis.



The overall compliance of 79.01% is below the expected target. The daily trend shows weaker performance during the last seven days, while the cluster and time-band analysis identifies specific combinations with considerably lower compliance.



The category analysis also highlights Fruits \& Vegetables as an area requiring attention.



The Worst N Cells view provides an additional way to compare the lowest-performing combinations and examine a wider group of cells when required.



These findings can help the operations team decide where to investigate further and which areas should receive priority. However, the dashboard identifies performance patterns only; the actual reasons behind the delays require additional operational investigation.

