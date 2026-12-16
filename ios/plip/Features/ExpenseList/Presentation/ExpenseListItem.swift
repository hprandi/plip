import Foundation

struct ExpenseListItem: Identifiable {
    let id: Expense.ID
    let title: String
    let payerName: String
    let amount: Decimal
}
