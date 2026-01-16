public with sharing class expenseController {
    
    @AuraEnabled(cacheable=true)
    public static List<AggregateResult> getExpensesGroupByType(Date startDate, Date endDate) {
        
        return [
            SELECT Expense_Type__c, SUM(Expense_Amount__c) totalAmount
            FROM Expense__c
            WHERE Expense_Date__c >= :startDate
            AND Expense_Date__c <= :endDate
            GROUP BY Expense_Type__c
        ];
    }
}
