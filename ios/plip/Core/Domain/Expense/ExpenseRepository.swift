import Observation

protocol ExpenseRepository: Observable {
    var expenses: [Expense] { get }
    func add(_ expense: Expense) async throws
}
