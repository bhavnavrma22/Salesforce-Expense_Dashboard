📊 Salesforce Expense Dashboard

A Salesforce project that visualizes expense data using Flow, Lightning Web Components (LWC), Apex, and Chart.js.

This dashboard allows users to filter expenses by date range and view category-wise summary in a dynamic donut chart.

🚀 Features

✔ Add & Track Expenses
✔ Filter by Start and End Date
✔ Dynamic Donut Chart using Chart.js
✔ Powered by Apex SOQL aggregation
✔ Integrated with Salesforce Flow
✔ LWC for UI visualization
✔ Works on Experience Cloud / Internal app

🧩 Tech Stack
Layer	Technology
UI	Lightning Web Components (LWC)
Flow	Screen Flow
Backend	Apex (SOQL + Aggregates)
Data Model	Custom Object
Visualization	Chart.js
Org	Salesforce DX
🛠 Architecture
Flow --> LWC --> Apex --> SOQL --> Chart.js --> UI

📈 Demo Preview

📌 Donut Chart Example:

<img width="1919" height="1017" alt="image" src="https://github.com/user-attachments/assets/e6ca7801-d05a-4e19-8aa9-9130d908ba2a" />



📂 Code Modules
force-app/main/default/classes
   └── ExpenseController.cls

force-app/main/default/lwc/expensesChartjs
   ├── expensesChartjs.js
   ├── expensesChartjs.html
   ├── expensesChartjs.js-meta.xml

🗄 SOQL Logic (Apex)

Aggregates expenses:

SELECT Expense_Type__c, SUM(Expense_Amount__c)
FROM Expense__c
WHERE Expense_Date__c >= :startDate
AND Expense_Date__c <= :endDate
GROUP BY Expense_Type__c

🧪 Future Enhancements

📍 Add monthly trend graph
📍 Export to CSV
📍 Support mobile form factor
📍 Add filters by category

📘 Setup Instructions

Clone repo

Authorize Salesforce ORG

Deploy using SFDX

Add custom object Expense__c

Run Flow “Expense Summary”

👤 Author

Bhavana Verma
