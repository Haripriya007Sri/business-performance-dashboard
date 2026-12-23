# Step-by-Step User Guide — Business Performance Dashboard (Power BI & Excel)

## 1. Using the Excel Companion Dashboard
1. Open `Business_Performance_Dashboard.xlsx` in **Microsoft Excel**.
2. Click **Enable Editing** if prompted.
3. Explore the `Dashboard` tab for Total Revenue, Total Profit, Total Orders, Average Order Value, Profit Margin, Region-wise & Product-wise tables, Monthly Revenue vs Profit Trend, and both charts.

## 2. Building the `.pbix` Report in Power BI Desktop
1. Open **Power BI Desktop** (free from Microsoft Store or `powerbi.microsoft.com`).
2. Click **Get Data > Excel Workbook** and select `Business_Performance_Dashboard.xlsx` (or import `orders.csv`, `products.csv`, `customers.csv`, `regions.csv`).
3. Select the **`Orders`**, **`Products`**, **`Customers`**, and **`Regions`** tables, then click **Transform Data** to open Power Query Editor.
4. Use `power_query_transform.m` as reference for data type cleaning and creating the **`Calendar`** dimension table. Click **Close & Apply**.
5. In **Model View**, verify 1-to-many (`1:*`) relationships:
   - `Products[Product_ID]` → `Orders[Product_ID]`
   - `Customers[Customer_ID]` → `Orders[Customer_ID]`
   - `Regions[Region_ID]` → `Orders[Region_ID]`
   - `Calendar[Date]` → `Orders[Order_Date]`
6. Create a measures table (`_Measures`) and add the DAX formulas from `dax_measures.dax` (`Total Revenue`, `Total Profit`, `Total Orders`, `Average Order Value`, `Profit Margin`, etc.).
7. In **Report View**, add:
   - 5 **KPI Cards** (`Total Revenue`, `Total Profit`, `Total Orders`, `Average Order Value`, `Profit Margin`)
   - **Line / Clustered Column Chart**: Monthly Revenue & Profit Trend (`Calendar[Month]`)
   - **Bar Chart**: Region-wise Performance (`Regions[Region]`)
   - **Bar Chart**: Product-wise Performance (`Products[Product]`)
   - **Scatter / Combo Chart**: Sales vs Profit by Product/Category
   - **Slicers**: `Calendar[Quarter]`, `Regions[Region]`, `Products[Category]`
8. Save the file inside this folder as **`Business_Performance_Dashboard.pbix`**.
