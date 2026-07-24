# 🚀 Eskwelabs Internship Project Blueprint: Sales Pipeline Analytics System

**Project:** CGO Pipeline & Dealflow Dashboard
**Target Go-Live:** August 2026
**Tech Stack:** SQL (Data Cleaning) + Google Sheets (Storage) + Looker Studio (Frontend)

---

## 1. Executive Summary (The "Why")

**Business Objective**
To build a Business Intelligence (BI) application that allows the Chief Growth Officer (CGO) to monitor the company's "Sales Pipeline."
* *Jargon Check - Sales Pipeline:* The total list of all ongoing proposals and deals that haven't been signed yet.
* *Jargon Check - CGO:* The executive whose main job is to grow the company's revenue. They need big-picture summaries to make strategic choices, not raw spreadsheets.

**Success Criteria**
* We successfully ingest and clean the messy `log_proposals` and `proposal_lxd_inputs` CSV files automatically.
* The dashboard loads in under 3 seconds.
* The CGO officially approves the dashboard during testing (UAT).

**Major Engineering Risk**
Our initial data profiling shows that the Primary Keys (`proposal_id`) in our raw data are duplicated. If we join these tables without cleaning them first, we will trigger a **Cartesian Explosion** (a database bug where rows multiply, causing a $10,000 deal to look like $50,000). Fixing this is priority #1.

---

## 2. Dashboard Requirements Analysis (The "What")

Before coding, we must define what data goes into the dashboard.

### Functional Requirements
* **KPIs (Key Performance Indicators):** The "hero numbers." We need Total Pipeline Value (in PHP), Average Deal Size, and Proposal Readiness Rate (%).
* **Metrics (The Math):** The numbers we will aggregate. E.g., Count of Proposals, Total Expected Students.
* **Dimensions (The Text):** The categories we group the math by. E.g., Date, Topic (Data Analytics, GenAI), Client Segment (Corporate vs B2C).
* **Filters (Slicers):** UI dropdowns allowing the user to filter the data by Date Range, Segment, and Topic.

### Non-Functional Requirements
* **Performance:** High-speed rendering.
* **Security:** Role-Based Access Control (RBAC). Only executives should see financial data.

### Open Questions to Ask Your Mentor
1. **The ID Bug:** Since `proposal_id` is duplicated, how exactly do you want us to merge the versions? (e.g., Keep only the most recent date?)
2. **Lost Deals:** How do we know if a proposal was rejected so we can filter it out of the "active" pipeline?

---

## 3. Recommended Tech Stack

In the business world, we don't build custom React/Node.js web apps just to show charts. We use specialized BI (Business Intelligence) tools because they are faster to deploy and easier to maintain.

| System Layer | Tool We Will Use | Why We Chose It |
| :--- | :--- | :--- |
| **Data Extraction** | CSV Exports | Simplest way to get data from the current operational system. |
| **ETL (Transform)** | SQL / Pandas | We need your intermediate SQL skills to clean strings (like removing commas from `"54,903"`) and deduplicate the IDs. |
| **Data Storage** | Google Sheets | Acts as our lightweight database to feed the dashboard. |
| **Frontend / UI** | Looker Studio | Eskwelabs' preferred BI tool. It automatically translates your UI clicks into database queries (like `GROUP BY` and `SUM`). |

---

## 4. System Architecture & Database Design

### Data Flow (The ETL Pipeline)
*ETL stands for Extract, Transform, Load. It is the backend plumbing.*
1. **Extract:** Pull the raw CSV files.
2. **Transform:** Write a script/query to remove commas from `Total Value`, cast it to a `FLOAT` data type, and `GROUP BY` proposal ID to remove duplicates.
3. **Load:** Push the clean data to a master Google Sheet.

### Database Design: Star Schema

In a normal web app, you use 3rd Normal Form (3NF) to save space. In analytics, we use a **Star Schema** to make reading data fast.
* **Fact Table (`fct_Proposals`):** The center of the star. It contains the hard numbers (Total Value, Students) and foreign keys.
* **Dimension Tables (`dim_Topic`, `dim_Dates`):** The points of the star. They contain descriptive text used for filtering.
* *Our Goal:* We need to build a clean 1-to-Many relationship between our dimensions and our central fact table.

---

## 5. UI/UX Wireframe Recommendations

### Page 1: The Macro View (For the CGO)
* **Objective:** Show the high-level financial health of the pipeline.
* **Top Row (Scorecards):** Big numbers showing `Total Pipeline Value ($)`, `Avg Deal Size`, and `Active Deals Count`.
* **Middle Row (Charts):**
  * A Bar Chart showing Revenue grouped by `Topic`.
  * A Time-Series Line Chart tracking Proposal Volume over time.
* **Filters:** Date Slicer, Segment Slicer (Corporate vs Impact).

### Page 2: The Micro View (For Operations Managers)
* **Objective:** Show *Funnel Velocity* (how fast deals are moving) and spot bottlenecks.
* **Charts:** A Pivot Table (Matrix) with `Course Advisor` names on the Y-axis and `Readiness Status` on the X-axis. This shows managers exactly which employees have deals stuck in the waiting room.

---

## 6. Project Delivery Roadmap (Agile Sprints)

| Timeline | Phase | Key Engineering Goals |
| :--- | :--- | :--- |
| **Week 1** | **Discovery & Schema** | Lock in the requirements. Figure out exactly how to fix the duplicate Primary Key bug. |
| **Week 2** | **Data Engineering (ETL)** | Write the SQL to clean the text strings, cast data types, and join the two tables properly. |
| **Week 3** | **Data Modeling** | Import the clean data into Looker Studio. Write the calculated fields (`SUM`, `COUNT_DISTINCT`). |
| **Week 4** | **Frontend UI Build** | Build the charts, apply Eskwelabs brand colors, and set up the dropdown filters. |
| **Week 5** | **QA Testing** | Run manual math checks. Does Looker Studio's total exactly match the raw data sum? |
| **Week 6** | **UAT & Go-Live** | Have the CGO test it, sign off, and schedule automated email deliveries of the dashboard. |

---

## 7. Detailed Weekly Deliverables (What you submit)

| Week | Deliverable Required | Acceptance Criteria (How you get a passing grade) |
| :--- | :--- | :--- |
| **1** | Data Dictionary Document | Every column is defined. Primary keys are identified. |
| **2** | Clean Database Table | The `Total Value` column is now a strict numeric type. No duplicate IDs exist. |
| **3** | Looker Studio Data Model | All fields have the correct semantic type (e.g., Dates are recognized as Dates, not Text). |
| **4** | Beta Dashboard | Visuals match the wireframes. Filters don't break the charts. |
| **5** | QA Sign-off Sheet | Intern provides a screenshot proving that a manual Excel `SUM()` matches the dashboard's `SUM()`. |
| **6** | Final Deployed Link | Dashboard is shared securely with stakeholders. |

---

## 8. Effort Estimation (Time Budgeting)

*Note: "Person-Days" means how many full 8-hour days of work it takes for one engineer.*

| Task | Role | Estimated Time | Complexity |
| :--- | :--- | :--- | :--- |
| Requirements Gathering | Analyst | 2 Days | Low |
| Fixing Data & Joins (ETL) | Data Engineer | 4 Days | **High** (Due to bad IDs) |
| Looker Studio Setup | BI Developer | 1 Day | Low |
| Building Dashboard UI | BI Developer | 3 Days | Medium |
| QA & Bug Fixing | QA Tester | 2 Days | Medium |
| **Total Build Time** | | **~12 Person-Days** | |

---

## 9. Technical Risk Assessment (What could go wrong)

| Risk / Bug Type | Impact | Mitigation Strategy (How to prevent it) |
| :--- | :--- | :--- |
| 1. **Cartesian Explosion:** Duplicate keys cause revenue to multiply. | Critical | Group by ID and take the `MAX(proposal_no)` in SQL before loading to Looker. |
| 2. **Data Type Casting Failure:** Commas in numbers crash the math. | High | Use SQL `REPLACE(',', '')` before casting to `FLOAT`. |
| 3. **Orphaned Records:** Table 2 is missing IDs that exist in Table 1. | High | Always use a `LEFT JOIN` from the main Log table so we never drop revenue data. |
| 4. **Scope Creep:** CGO asks for 10 new charts mid-project. | Medium | Lock the wireframes in Week 1. Push new ideas to "Version 2.0". |
| 5. **Broken Pointers:** Someone renames the source Google Sheet. | High | Enforce strict naming conventions and don't touch the source files during the build. |
| 6. **Slow Load Times:** Too many visuals on one page. | Medium | Keep Page 1 to a maximum of 4-5 core visuals. |
| 7. **Calculation Errors:** Using `COUNT()` instead of `COUNT_DISTINCT()` on IDs. | High | Double check Looker Studio metric aggregations in the properties panel. |
| 8. **Formatting Inconsistencies:** Dates formatted as DD/MM break. | Medium | Standardize to YYYY-MM-DD format in the ETL phase. |
| 9. **Dirty Categorical Data:** "yes" vs "Yes" grouping separately. | Low | Use `UPPER()` or `LOWER()` in SQL to standardize text cases. |
| 10. **Stakeholder Ghosting:** Boss is too busy to test it. | High | Book a 15-minute testing meeting on their calendar 3 weeks in advance. |

---

## 10. Stakeholder Management Plan (How to act like a Pro)

You aren't just writing code; you are solving a business problem.
* **The "Stand-up":** Check in with your internship mentor twice a week. Tell them what you finished, what you are doing next, and your "Blockers" (what you are stuck on).
* **The UAT Meeting (User Acceptance Testing):** When presenting the dashboard to the CGO, *do not talk about SQL or your code*. Talk about *their business*. Say: "Here is where you can filter your revenue by topic," rather than "Here is my Left Join visualization."

---

## 11. Final Recommendations for Day 1

**Do not open Looker Studio today.**
Your absolute first step is to open your SQL tool or Google Sheets, write out your logic for removing the commas from `Total Value`, and figure out exactly how to deduplicate the `proposal_id` column. If you get the backend data perfectly clean, the Looker Studio drag-and-drop UI will take you less than two days to build.
