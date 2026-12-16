enum ExpenseListContract {
    struct State {
        var items: [ExpenseListItem] = []
        var isAddExpensePresented = false
    }

    enum Event {
        case addTapped
        case addExpenseDismissed
    }
}
