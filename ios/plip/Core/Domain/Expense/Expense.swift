import Foundation

struct Expense: Identifiable, Hashable {
    let id: UUID
    var title: String
    var amount: Decimal
    var date: Date
    var payerId: Person.ID
    var shares: [Share]

    init(
        id: UUID = UUID(),
        title: String,
        amount: Decimal,
        date: Date = .now,
        payerId: Person.ID,
        shares: [Share]
    ) {
        self.id = id
        self.title = title
        self.amount = amount
        self.date = date
        self.payerId = payerId
        self.shares = shares
    }

    struct Share: Hashable {
        let personId: Person.ID
        let amount: Decimal
    }
}
