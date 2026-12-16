import SwiftUI

struct ExpenseListScreen: View {
    @State private var viewModel = ExpenseListViewModel.sample()

    var body: some View {
        List(viewModel.state.items) { item in
            ExpenseRow(item: item)
        }
        .navigationTitle("Expenses")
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

#Preview {
    NavigationStack {
        ExpenseListScreen()
    }
}
