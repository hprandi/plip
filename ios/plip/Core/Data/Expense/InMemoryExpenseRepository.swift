import Observation

@Observable
final class InMemoryExpenseRepository: ExpenseRepository {
    private(set) var expenses: [Expense]

    init(expenses: [Expense] = []) {
        self.expenses = expenses
    }

    func add(_ expense: Expense) async throws {
        expenses.append(expense)
    }
}
