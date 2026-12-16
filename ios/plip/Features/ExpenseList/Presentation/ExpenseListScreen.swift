import FactoryKit
import SwiftUI

struct ExpenseListScreen: View {
    @State private var viewModel = ExpenseListViewModel()

    var body: some View {
        Group {
            if viewModel.state.items.isEmpty {
                ContentUnavailableView(
                    "No expenses yet",
                    systemImage: "list.bullet",
                    description: Text("Expenses you add will show up here.")
                )
            } else {
                List(viewModel.state.items) { item in
                    ExpenseRow(item: item)
                }
            }
        }
        .navigationTitle("Expenses")
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button("Add Expense", systemImage: "plus") {
                    viewModel.onEvent(.addTapped)
                }
            }
        }
        .sheet(isPresented: Binding(
            get: { viewModel.state.isAddExpensePresented },
            set: { isPresented in
                if !isPresented { viewModel.onEvent(.addExpenseDismissed) }
            }
        )) {
            NavigationStack {
                AddExpenseScreen()
            }
        }
        .task { await viewModel.run() }
    }
}

private struct ExpenseRow: View {
    let item: ExpenseListItem

    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(item.title)
                Text("Paid by \(item.payerName)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            Text(item.amount, format: .currency(code: "BRL"))
        }
    }
}

#Preview("Empty") {
    NavigationStack {
        ExpenseListScreen()
    }
}

#Preview("With expenses") {
    let ana = Person(name: "Ana")
    let bruno = Person(name: "Bruno")
    Container.shared.personRepository.register {
        InMemoryPersonRepository(people: [ana, bruno])
    }
    Container.shared.expenseRepository.register {
        InMemoryExpenseRepository(expenses: [
            Expense(
                title: "Groceries",
                amount: 150,
                payerId: ana.id,
                shares: [
                    Expense.Share(personId: ana.id, amount: 75),
                    Expense.Share(personId: bruno.id, amount: 75),
                ]
            ),
        ])
    }
    return NavigationStack {
        ExpenseListScreen()
    }
}
