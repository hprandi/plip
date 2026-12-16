import Foundation

struct ShareItem: Identifiable {
    let person: PersonItem
    var amountText: String
    var amount: Decimal? { try? Decimal(amountText, format: .number) }
    var id: Person.ID { person.id }
}
