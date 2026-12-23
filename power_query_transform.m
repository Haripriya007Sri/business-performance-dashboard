// ============================================================================
// Project 6: Business Performance Dashboard - Power Query (M) Script
// Use in Power BI Desktop: Home -> Transform Data -> Advanced Editor
// ============================================================================

// 1. Orders Cleaning & Type Enforcement (replace FolderPath with your local path)
let
    FolderPath = "E:\PROJECTS\06_Business_Performance_Dashboard\",
    Source = Csv.Document(File.Contents(FolderPath & "orders.csv"), [Delimiter=",", Columns=11, Encoding=65001, QuoteStyle=QuoteStyle.None]),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    ChangedTypes = Table.TransformColumnTypes(PromotedHeaders, {
        {"Order_ID", type text},
        {"Order_Date", type date},
        {"Customer_ID", type text},
        {"Product_ID", type text},
        {"Region_ID", type text},
        {"Quantity", Int64.Type},
        {"Discount", type number},
        {"Sales", type number},
        {"Revenue", type number},
        {"Cost", type number},
        {"Profit", type number}
    }),
    RemovedNullOrders = Table.SelectRows(ChangedTypes, each [Order_ID] <> null and [Order_Date] <> null),
    RemovedDuplicates = Table.Distinct(RemovedNullOrders, {"Order_ID"})
in
    RemovedDuplicates

// 2. Dynamic Calendar Dimension Table (Paste as New Blank Query -> Calendar)
/*
let
    StartDate = #date(2026, 1, 1),
    EndDate = #date(2026, 12, 31),
    DayCount = Duration.Days(EndDate - StartDate) + 1,
    DateList = List.Dates(StartDate, DayCount, #duration(1, 0, 0, 0)),
    ToTable = Table.FromList(DateList, Splitter.SplitByNothing(), {"Date"}),
    TypedDate = Table.TransformColumnTypes(ToTable, {{"Date", type date}}),
    AddYear = Table.AddColumn(TypedDate, "Year", each Date.Year([Date]), Int64.Type),
    AddMonthNum = Table.AddColumn(AddYear, "Month Number", each Date.Month([Date]), Int64.Type),
    AddMonthName = Table.AddColumn(AddMonthNum, "Month", each Date.ToText([Date], "yyyy-MM"), type text),
    AddQuarter = Table.AddColumn(AddMonthName, "Quarter", each "Q" & Text.From(Date.QuarterOfYear([Date])), type text)
in
    AddQuarter
*/
