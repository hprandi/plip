import Foundation

enum AddExpenseContract {
    struct State {
        var title = ""
        var amountText = ""
        var people: [PersonItem] = []
        var payerId: Person.ID?
        var shares: [ShareItem] = []
        var isSaving = false

        var amount: Decimal? { try? Decimal(amountText, format: .number) }

        var canAdd: Bool {
            !title.trimmingCharacters(in: .whitespaces).isEmpty
                && (amount ?? 0) > 0
                && payerId != nil
                && !shares.isEmpty
                && !isSaving
        }
    }

    enum Event {
        case titleChanged(String)
        case amountChanged(String)
        case payerSelected(Person.ID)
        case shareToggled(Person.ID)
        case addTapped
        case cancelTapped
    }

    enum Effect {
        case dismiss
    }
}
