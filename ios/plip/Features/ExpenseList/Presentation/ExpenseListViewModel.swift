import Foundation
import Observation

@Observable
final class ExpenseListViewModel {
    private(set) var state: ExpenseListContract.State

    init(people: [Person], expenses: [Expense]) {
        let peopleById = Dictionary(uniqueKeysWithValues: people.map { ($0.id, $0) })
        let items = expenses
            .sorted { $0.date > $1.date }
            .map { expense in
                ExpenseListItem(
                    id: expense.id,
                    title: expense.title,
                    payerName: peopleById[expense.payerId]?.name ?? "",
                    amount: expense.amount
                )
            }
        state = ExpenseListContract.State(items: items)
    }
}

extension ExpenseListViewModel {
    static func sample() -> ExpenseListViewModel {
        let ana = Person(name: "Ana")
        let bruno = Person(name: "Bruno")
        let carla = Person(name: "Carla")
        let everyone = [ana, bruno, carla]

        func splitEqually(_ amount: Decimal) -> [Expense.Share] {
            everyone.map { Expense.Share(personId: $0.id, amount: amount / Decimal(everyone.count)) }
        }

        let expenses = [
            Expense(
                title: "Groceries",
                amount: 150,
                date: .now.addingTimeInterval(-2 * 86_400),
                payerId: ana.id,
                shares: splitEqually(150)
            ),
            Expense(
                title: "Pizza",
                amount: 90,
                date: .now.addingTimeInterval(-86_400),
                payerId: bruno.id,
                shares: splitEqually(90)
            ),
            Expense(
                title: "Uber",
                amount: 36,
                payerId: carla.id,
                shares: splitEqually(36)
            ),
        ]
        return ExpenseListViewModel(people: everyone, expenses: expenses)
    }
}
