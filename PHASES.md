

---

## ── Phase 1: Ask ──

*Focus: Define the scope, objectives, and core business problem.*

* [ ] **Define the Business Task:**  Analyze public consumer data from non-Bellabeat smart devices (Fitbit) to discover how consumers are utilizing these technologies. Then, apply these behavior insights to guide Bellabeat’s marketing strategy and drive growth.
* [ ] **Map the Stakeholders:** 
Key Stakeholders:

Urška Sršen: Co-founder and Chief Creative Officer, eager to align data insights with product development.  

Sando Mur: Co-founder and executive team member, focused on business expansion.

Bellabeat Marketing Analytics Team: Your direct peers who will execute the campaigns based on your findings.
* [ ] **Ground the Strategy:** 
1. *What are some trends in smart device usage?*
2. *How could these trends apply to Bellabeat customers?*
3. *How could these trends help influence Bellabeat marketing strategy?*


* [ ] **Select a Target Product:**  Time wellness watch

**Deliverable for this phase:** 
1. A clear summary of the business task
2. A description of all data sources used
3. Documentation of any cleaning or manipulation of data
4. A summary of your analysis
5. Supporting visualizations and key findings
6. Your top high-level content recommendations based on your analysis

---

## ── Phase 2: Prepare ──

*Focus: Locate, evaluate, and organize your data sources.*

* [ ] **Download the Source Data:** Access the public domain **FitBit Fitness Tracker Data** on Kaggle and save it securely.
* [ ] **Audit the Data Structure:** Open the files to determine how the data is organized. Identify which tables are in **long format** (multiple rows per user/date) versus **wide format** (one row per user with many columns).
* [ ] **Conduct a ROCCC Analysis:** Critique the dataset's limitations in writing:
* **R**eliability: Is the sample size (~30 users) large enough to represent the general public?
* **O**riginality: Who collected this data (Amazon Mechanical Turk third-party survey)?
* **C**omprehensiveness: Are critical demographic markers (like gender or age) missing?
* **C**urrency: The data is from 2016. Is it still relevant to current consumer behavior?
* **C**itation: Is the data properly accredited and documented?


* [ ] **Verify Ethics and Privacy:** Document how licensing (CC0: Public Domain) and anonymity protect user privacy.

**Deliverable for this phase:** A written critique detailing your data sources, their structure, and their inherent limitations.

---

## ── Phase 3: Process ──

*Focus: Clean, transform, and prepare the data for active analysis.*

* [ ] **Establish Your Workspace:** Unzip the files and organize them into a dedicated folder using uniform, lowercase, underscore-separated file-naming conventions (e.g., `daily_activity_cleaned`).
* [ ] **Select Your Toolset:** Choose the right tool for the job based on dataset sizes and your portfolio goals:
* *Spreadsheets:* Quick for basic cleaning and small files.
* *SQL (BigQuery):* Ideal for practice with joins, schema definitions, and handling larger row counts.
* *R / Python:* Excellent if you want an all-in-one script for cleaning, transforming, and visualizing.


* [ ] **Check for Data Integrity Errors:**
* Count unique user IDs across tables to ensure sample sizes match expectations.
* Scan for and delete duplicate rows (especially common in sleep and daily log tables).
* Check for missing values (`null` or `NaN`) and decide whether to drop or isolate them.


* [ ] **Transform Data Types:** Ensure all date and time columns are converted from generic string text into standardized Date/Datetime data types (`YYYY-MM-DD`).
* [ ] **Build a Cleaning Log:** Document every transformation step, function, or query you run. This serves as your technical methodology for your portfolio.

**Deliverable for this phase:** A clean, verified dataset ready for querying, accompanied by documentation of your exact cleaning steps.

---

## ── Phase 4: Analyze ──

*Focus: Query, calculate, and identify trends or correlations.*

* [ ] **Generate Summary Statistics:** Calculate basic descriptive metrics—including total row counts, minimum, maximum, and average values—for steps, active minutes, sedentary time, and sleep.
* [ ] **Isolate Time Patterns:** Group and aggregate your data by time buckets (e.g., average steps by day of the week, or average activity intensity by the hour) to find behavioral cycles.
* [ ] **Execute Table Joins:** Merge separate tables (like joining daily activity with daily sleep data) using the unique user `Id` and `Date` columns to look for cross-behavioral correlations.
* [ ] **Identify Relationships:** Run correlation checks or scatter comparisons between variables (e.g., *Do users who take more steps sleep better? Does sedentary time impact calories burned?*).
* [ ] **Note the Surprises:** Document any counterintuitive findings or gaps where user habits deviate from standard health recommendations.

**Deliverable for this phase:** A structured text summary of your calculations, discovered trends, and key analytical takeaways.

---

## ── Phase 5: Share ──

*Focus: Translate raw data insights into a compelling visual story.*

* [ ] **Know Your Audience:** Tailor your visual presentation to the executive team (Urška Sršen and Sando Mur). Keep it high-level, business-focused, and visually professional.
* [ ] **Wireframe Your Visuals:** Sketch your charts on paper before building them. Decide which charts best represent your trends (e.g., a line graph for hourly trends, a scatter plot for correlations, or a bar chart for category comparisons).
* [ ] **Build with Intentional Design:** Create your polished visualizations in your tool of choice (Tableau, R, Sheets, or Python). Apply strong design principles:
* Use contrasting colors to highlight the most critical data point.
* Keep layout lines clean and remove clutter.


* [ ] **Label Accurately:** Ensure every chart includes a clear title, subtitle explaining the core takeaway, and completely legible axis labels.

**Deliverable for this phase:** A collection of clean, high-impact charts embedded in an executive slide deck or interactive dashboard.

---

## ── Phase 6: Act ──

*Focus: Turn data insights into concrete, strategic business recommendations.*

* [ ] **Formulate Strategic Recommendations:** Based on the consumer trends you discovered in Phase 4, write down 3–4 high-level marketing recommendations. Ask yourself: *How can Bellabeat use digital marketing or new app features to address these consumer habits?*
* [ ] **Apply to Your Chosen Product:** Connect your recommendations directly to the specific Bellabeat product you selected during the "Ask" phase.
* [ ] **Draft Your Project Abstract:** Write a brief introduction paragraph for your portfolio summarizing the case study's purpose, your technical process, and your final operational discoveries.
* [ ] **Publish Your Case Study:** Upload your complete case study—including your business task, data source description, cleaning documentation, visualizations, and recommendations—to your online portfolio (e.g., Google Sites, GitHub, or a personal website).
* [ ] **Rehearse the Presentation:** Practice pitching your deck aloud to a friend or family member to ensure your narrative is logical, clear, and actionable.

**Deliverable for this phase:** A completed, live portfolio project and a definitive strategic roadmap for the Bellabeat executive team.