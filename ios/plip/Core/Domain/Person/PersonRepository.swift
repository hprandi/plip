import Observation

protocol PersonRepository: Observable {
    var people: [Person] { get }
    func add(_ person: Person) async throws
}
