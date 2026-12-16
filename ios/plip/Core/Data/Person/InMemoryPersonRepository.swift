import Observation

@Observable
final class InMemoryPersonRepository: PersonRepository {
    private(set) var people: [Person]

    init(people: [Person] = []) {
        self.people = people
    }

    func add(_ person: Person) async throws {
        people.append(person)
    }
}
