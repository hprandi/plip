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

        var sharesTotal: Decimal? {
            let amounts = shares.compactMap(\.amount)
            guard amounts.count == shares.count, amounts.allSatisfy({ $0 > 0 }) else { return nil }
            return amounts.reduce(0, +)
        }

        var canAdd: Bool {
            !title.trimmingCharacters(in: .whitespaces).isEmpty
                && (amount ?? 0) > 0
                && payerId != nil
                && !shares.isEmpty
                && sharesTotal == amount
                && !isSaving
        }
    }

    enum Event {
        case titleChanged(String)
        case amountChanged(String)
        case payerSelected(Person.ID)
        case shareToggled(Person.ID)
        case shareAmountChanged(Person.ID, String)
        case addTapped
        case cancelTapped
    }

    enum Effect {
        case dismiss
    }
}
