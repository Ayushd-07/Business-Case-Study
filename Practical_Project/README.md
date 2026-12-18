<div align="center">

<img src="Practical_Project/files/Assets/Logo.png" alt="SkyRoutes Airlines Logo" width="120">

# SkyRoutes Airlines

## Route Profitability Analysis & Dashboard

*Flight Operations and Revenue Analytics · January – December 2026*

<br>

![Power BI](https://img.shields.io/badge/Power_BI-Dashboard-F2C811?style=flat-square&logo=powerbi&logoColor=black)
![MySQL](https://img.shields.io/badge/MySQL-Analysis-4479A1?style=flat-square&logo=mysql&logoColor=white)
![Flights](https://img.shields.io/badge/Flights_Analysed-360-1F3A8A?style=flat-square)
![Routes](https://img.shields.io/badge/Routes-15-0078D4?style=flat-square)
![Status](https://img.shields.io/badge/Status-Completed-2E7D32?style=flat-square)

<br>

**Flight Data → SQL Analysis → Route KPIs → Better Route Decisions**

</div>

---

## ✨ Project Overview

The **SkyRoutes Route Profitability Dashboard** is a data analytics project that studies **360 flights from January to December 2026** across 15 domestic and international routes. Flight data is loaded into **MySQL**, analysed with SQL queries, and then presented in an interactive **Power BI** dashboard so airline managers can quickly see which routes earn money, which lose it, and why.

The project is organized into three parts:

- 🗄️ **SQL Analysis:** Seven business queries covering route frequency, profit, occupancy, monthly trend, domestic vs international and revenue per minute.
- 📊 **Power BI Dashboard:** One interactive page with KPI cards, charts, a route map and filters.
- 📝 **Insights File:** A short written summary of the main findings.

> 💡 **Main Power BI File:** `RouteProfitDashboard.pbix`

---

## 🖼️ Dashboard Preview

<p align="center">
<img src="Output/Output.png" alt="SkyRoutes Route Profitability Dashboard" width="100%">
</p>

A single-page view of route performance through KPI cards and interactive visuals.

**Key elements:**
- 🔢 KPI cards for Total Flights, Revenue, Cost, Net Profit and Seats Sold
- 📊 Bar chart for the Top 10 most profitable routes
- 📈 Line chart for the monthly profit trend
- 🗺️ Route map of origin airports
- 🎯 Gauge for seat occupancy (seats sold vs available)
- 📉 Stacked column chart for cost vs revenue per route
- 🎛️ Slicers for AircraftType, Month and RouteCode
- 📝 Key Insights bar at the bottom

---

## 📌 Key Metrics & Analysis

| Metric / Visual | What it shows |
|---|---|
| ✈️ **Total Flights** | 360 flights operated in 2026 |
| 💰 **Total Revenue** | ₹922.12M earned across all routes |
| 💸 **Total Cost** | ₹867.57M spent on operations |
| 📈 **Net Profit** | ₹54.55M (Revenue − Operational Cost) |
| 💺 **Seats Sold** | 59,332 of 74,818 seats, an occupancy of 79.3% |
| 🏆 **Top Routes** | BOM-DXB (₹44.15M) and BOM-SIN (₹32.39M) |
| ⚠️ **Loss-making Routes** | BOM-LHR and MAA-CCU |
| 📅 **Monthly Trend** | Peak in May (₹21.78M); losses in July, August and December |

*Interactive selections may change the displayed results.*

---

## 🔍 SQL Analysis

All queries are in [`SkyRoutesAnalysis.sql`](SkyRoutesAnalysis.sql).

| # | Business Question | Key Result |
|---|---|---|
| 1 | Top 10 most frequent routes | **BOM-DEL** leads with 40 flights, then BOM-DXB and DEL-CCU (34 each) |
| 2 | Average revenue, cost and profit per route | **BOM-SIN** has the highest average profit per flight (₹1.54M) |
| 3 | Routes with negative average profit | **BOM-LHR** (−₹9.02M) and **MAA-CCU** (−₹0.19M) |
| 4 | Seat occupancy % per route | Best: **BOM-DXB** (85.14%). Lowest: **BOM-LHR** (60.62%) and **MAA-CCU** (61.13%) |
| 5 | Monthly profit trend | Peak in **May**; losses in Jul, Aug and Dec |
| 6 | Domestic vs International profitability | Domestic ₹51.34M vs International ₹3.22M |
| 7 | Revenue per minute by route | **DEL-LHR** is highest at ₹24,787/min |

```sql
-- Routes where average profit is negative
SELECT RouteCode,
       AVG(Revenue - OperationalCost) AS avg_profit
FROM flights
GROUP BY RouteCode
HAVING AVG(Revenue - OperationalCost) < 0;
```

---

## 💡 Key Insights

1. 💰 **Overall performance:** 360 flights earned ₹922.12M in revenue against ₹867.57M in cost, a net profit of **₹54.55M**.
2. 🏆 **Best routes:** **BOM-DXB** and **BOM-SIN** are the most profitable overall, and BOM-SIN has the highest average profit per flight.
3. ⚠️ **Loss-making routes:** **BOM-LHR** and **MAA-CCU** lose money, largely because of low seat occupancy (about 61%).
4. 🛫 **High revenue, low profit:** **DEL-LHR** earns the most revenue per minute and has 83.50% occupancy, yet total profit is only ₹8.63M because widebody operating costs are very high.
5. 🏠 **Domestic strength:** Domestic routes give **₹51.34M (94% of total profit)** from 233 flights, while 127 international flights give ₹3.22M.
6. 📅 **Seasonality:** Profit peaks in **May** and **March**, while **July, August and December** are loss-making months.

---

## 🗃️ Data Model

The project uses one source file loaded into a MySQL table named `flights`:

| Column | Description |
|---|---|
| `FlightID` | Unique flight identifier |
| `RouteCode` | Route in ORIGIN-DESTINATION format (e.g. BOM-DXB) |
| `Origin` / `Destination` | Airport codes |
| `FlightDate` | Date of the flight |
| `FlightDurationMins` | Flight duration in minutes |
| `AircraftType` | Aircraft used on the flight |
| `SeatsAvailable` / `SeatsSold` | Seat capacity and seats sold |
| `Revenue` | Revenue earned (₹) |
| `OperationalCost` | Cost of operating the flight (₹) |

**Derived metric:** `Profit = Revenue − OperationalCost`

---

## 🎛️ Filters & Interactivity

- 🎛️ **Slicers** to filter by Aircraft Type, Month and Route Code.
- 🖱️ **Cross-filtering:** select a route, month or bar to see how every other visual responds.
- 🗺️ **Map and charts** update together with the selected filters.

---

## 🎨 Dashboard Design

- 🔵 Dark navy header with the SkyRoutes logo
- 🟦 Blue bars for revenue and profit, orange and red for cost
- 🟢 Green line for the monthly trend
- ⬜ Clean white visual containers on a light background
- 🔢 Colour-coded KPI cards arranged for quick scanning

---

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| **MySQL** | Table creation, data loading and business queries |
| **Microsoft Power BI** | Dashboard development and data visualization |
| **CSV File** | Source data (`AirlineRoutesData.csv`) |

---

## ▶️ How to Use

### 💻 Requirements

- MySQL (with `local_infile` enabled)
- Microsoft Power BI Desktop
- `RouteProfitDashboard.pbix`

### 🚀 Steps

1. Open `SkyRoutesAnalysis.sql`, update the CSV file path in the `LOAD DATA LOCAL INFILE` line, and run the script in MySQL.
2. Review the query results for each business question.
3. Open `RouteProfitDashboard.pbix` in Power BI Desktop.
4. If asked, point the data source to `files/AirlineRoutesData.csv` and click **Refresh**.
5. Use the slicers to filter by Aircraft Type, Month or Route Code.
6. Select any bar, point or route to compare different groups.

---

## 📁 Project Structure

```text
📦 Practical_Project
│
├── 📊 RouteProfitDashboard.pbix
├── 🗄️ SkyRoutesAnalysis.sql
├── 📝 RouteInsights.txt
├── 📄 README.md
├── 📁 Assets
│   └── Logo.png
├── 📁 files
│   └── AirlineRoutesData.csv
└── 📁 Output
    └── Output.png
```

---

## 🧠 Skills Demonstrated

- 🗄️ SQL querying (aggregation, grouping, CASE, date functions)
- 📊 Power BI dashboard development
- 🧩 Data loading and table design in MySQL
- ✈️ Airline route and profitability analysis
- 💺 Seat occupancy and revenue-per-minute analysis
- 📅 Monthly trend analysis
- 🎛️ Slicers and interactive reporting
- 🎨 Dashboard design and layout
- 💡 Communicating insights through visuals

---

## 👨‍💻 Author

<div align="center">

### 🌟 Ayush Donga

**B.Sc IT Student | Aspiring Data Analyst & AI/ML Engineer 🤖**

`🗄️ SQL` · `📊 Power BI` · `📈 Data Analytics` · `📗 Excel` · `🐍 Python`

**Project File:** `RouteProfitDashboard.pbix`

</div>

---

<div align="center">

### ✈️ Turn flight data into smarter route decisions. 🚀

**💰 Revenue • 💸 Cost • 💺 Occupancy • 📅 Trends**

</div>
