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

    func onEvent(_ event: ExpenseListContract.Event) {
        switch event {
        case .addTapped:
            state.isAddExpensePresented = true
        case .addExpenseDismissed:
            state.isAddExpensePresented = false
        }
    }

    func run() async {
        await observeExpenses()
    }

    private func observeExpenses() async {
        let changes = Observations { (self.expenseRepository.expenses, self.personRepository.people) }
        for await (expenses, people) in changes {
            let peopleById = Dictionary(uniqueKeysWithValues: people.map { ($0.id, $0) })
            state.items = expenses
                .sorted { $0.date > $1.date }
                .map { $0.toListItem(payerName: peopleById[$0.payerId]?.name ?? "") }
        }
    }
}

private extension Expense {
    func toListItem(payerName: String) -> ExpenseListItem {
        ExpenseListItem(id: id, title: title, payerName: payerName, amount: amount)
    }
}
