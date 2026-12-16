enum FriendListContract {
    struct State {
        var items: [FriendListItem] = []
        var isAddFriendPresented = false
    }

    enum Event {
        case addTapped
        case addFriendDismissed
    }
}
