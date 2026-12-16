import FactoryKit

extension Container {
    @MainActor
    var personRepository: Factory<any PersonRepository> {
        self { InMemoryPersonRepository() }
            .singleton
    }

    @MainActor
    var expenseRepository: Factory<any ExpenseRepository> {
        self { InMemoryExpenseRepository() }
            .singleton
    }
}
