import Foundation

struct ShareItem: Identifiable {
    let person: PersonItem
    var amount: Decimal
    var id: Person.ID { person.id }
}
