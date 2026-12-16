import FactoryKit
import SwiftUI

struct AddExpenseScreen: View {
    @State private var viewModel = AddExpenseViewModel()
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        Form {
            Section {
                TextField("Title", text: Binding(
                    get: { viewModel.state.title },
                    set: { viewModel.onEvent(.titleChanged($0)) }
                ))
                TextField("Amount", text: Binding(
                    get: { viewModel.state.amountText },
                    set: { viewModel.onEvent(.amountChanged($0)) }
                ))
                .keyboardType(.decimalPad)
            }

            if viewModel.state.people.isEmpty {
                Section {
                    Text("Add friends before adding an expense.")
                        .foregroundStyle(.secondary)
                }
            } else {
                Section {
                    Picker("Paid by", selection: Binding(
                        get: { viewModel.state.payerId },
                        set: { payerId in
                            if let payerId { viewModel.onEvent(.payerSelected(payerId)) }
                        }
                    )) {
                        Text("Select").tag(Person.ID?.none)
                        ForEach(viewModel.state.people) { person in
                            Text(person.name).tag(Person.ID?.some(person.id))
                        }
                    }
                }

                Section("Split with") {
                    ForEach(viewModel.state.people) { person in
                        let share = viewModel.state.shares.first { $0.id == person.id }
                        HStack {
                            Button {
                                viewModel.onEvent(.shareToggled(person.id))
                            } label: {
                                Label(person.name, systemImage: share == nil ? "circle" : "checkmark.circle.fill")
                            }
                            .buttonStyle(.borderless)

                            if let share {
                                TextField("0", text: Binding(
                                    get: { share.amountText },
                                    set: { viewModel.onEvent(.shareAmountChanged(person.id, $0)) }
                                ))
                                .keyboardType(.decimalPad)
                                .multilineTextAlignment(.trailing)
                            }
                        }
                    }
                }
            }
        }
        .navigationTitle("Add Expense")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel") { viewModel.onEvent(.cancelTapped) }
            }
            ToolbarItem(placement: .confirmationAction) {
                Group {
                    if viewModel.state.isSaving {
                        ProgressView()
                    } else {
                        Button("Add") { viewModel.onEvent(.addTapped) }
                            .disabled(!viewModel.state.canAdd)
                    }
                }
                .animation(.default, value: viewModel.state.isSaving)
            }
        }
        .task { await viewModel.run() }
        .task {
            for await effect in viewModel.effects {
                switch effect {
                case .dismiss:
                    dismiss()
                }
            }
        }
    }
}

#Preview("No friends") {
    NavigationStack {
        AddExpenseScreen()
    }
}

#Preview("With friends") {
    Container.shared.personRepository.register {
        InMemoryPersonRepository(people: [Person(name: "Ana"), Person(name: "Bruno")])
    }
    return NavigationStack {
        AddExpenseScreen()
    }
}
