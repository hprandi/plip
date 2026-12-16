import FactoryKit

extension Container {
    @MainActor
    var personRepository: Factory<any PersonRepository> {
        self { InMemoryPersonRepository() }
            .singleton
    }
}
