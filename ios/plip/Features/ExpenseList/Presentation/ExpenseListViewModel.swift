import FactoryKit
import Foundation
import Observation

@Observable
final class ExpenseListViewModel {
    private(set) var state = ExpenseListContract.State()

    @ObservationIgnored
    @Injected(\.expenseRepository) private var expenseRepository
    @ObservationIgnored
    @Injected(\.personRepository) private var personRepository

    func run() async {
        let changes = Observations { (self.expenseRepository.expenses, self.personRepository.people) }
        for await (expenses, people) in changes {
            state.items = Self.makeItems(expenses: expenses, people: people)
        }
    }
}

private extension ExpenseListViewModel {
    static func makeItems(expenses: [Expense], people: [Person]) -> [ExpenseListItem] {
        let peopleById = Dictionary(uniqueKeysWithValues: people.map { ($0.id, $0) })
        return expenses
            .sorted { $0.date > $1.date }
            .map { expense in
                ExpenseListItem(
                    id: expense.id,
                    title: expense.title,
                    payerName: peopleById[expense.payerId]?.name ?? "",
                    amount: expense.amount
                )
            }
    }
}
