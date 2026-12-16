import FactoryKit
import Foundation
import Observation
import os

private let logger = Logger(subsystem: "plip", category: "AddExpense")

@Observable
final class AddExpenseViewModel {
    private(set) var state = AddExpenseContract.State()
    let effects: AsyncStream<AddExpenseContract.Effect>

    private let effectsContinuation: AsyncStream<AddExpenseContract.Effect>.Continuation

    @ObservationIgnored
    @Injected(\.personRepository) private var personRepository
    @ObservationIgnored
    @Injected(\.expenseRepository) private var expenseRepository

    init() {
        let (effects, effectsContinuation) = AsyncStream.makeStream(of: AddExpenseContract.Effect.self)
        self.effects = effects
        self.effectsContinuation = effectsContinuation
    }

    func run() async {
        loadPeople()
    }

    func onEvent(_ event: AddExpenseContract.Event) {
        switch event {
        case .titleChanged(let title):
            state.title = title
        case .amountChanged(let amountText):
            state.amountText = amountText
        case .payerSelected(let personId):
            state.payerId = personId
        case .shareToggled(let personId):
            toggleShare(of: personId)
        case .shareAmountChanged(let personId, let amountText):
            updateShareAmount(of: personId, to: amountText)
        case .addTapped:
            Task { await addExpense() }
        case .cancelTapped:
            effectsContinuation.yield(.dismiss)
        }
    }

    private func loadPeople() {
        state.people = personRepository.people.map { $0.toPersonItem() }
    }

    private func toggleShare(of personId: Person.ID) {
        if state.shares.contains(where: { $0.id == personId }) {
            state.shares.removeAll { $0.id == personId }
        } else if let person = state.people.first(where: { $0.id == personId }) {
            state.shares.append(ShareItem(person: person, amountText: ""))
        }
    }

    private func updateShareAmount(of personId: Person.ID, to amountText: String) {
        guard let index = state.shares.firstIndex(where: { $0.id == personId }) else { return }
        state.shares[index].amountText = amountText
    }

    private func addExpense() async {
        guard state.canAdd, let expense = state.toExpense() else { return }
        state.isSaving = true

        do {
            try await expenseRepository.add(expense)
            effectsContinuation.yield(.dismiss)
        } catch {
            logger.error("Failed to add expense: \(error)")
            state.isSaving = false
        }
    }
}

private extension AddExpenseContract.State {
    func toExpense() -> Expense? {
        guard let amount, let payerId else { return nil }
        return Expense(
            title: title.trimmingCharacters(in: .whitespaces),
            amount: amount,
            payerId: payerId,
            shares: shares.map { $0.toExpenseShare() }
        )
    }
}

private extension Person {
    func toPersonItem() -> PersonItem {
        PersonItem(id: id, name: name)
    }
}

private extension ShareItem {
    func toExpenseShare() -> Expense.Share {
        Expense.Share(personId: person.id, amount: amount ?? 0)
    }
}
