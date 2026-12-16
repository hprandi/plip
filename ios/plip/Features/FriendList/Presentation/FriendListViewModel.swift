import FactoryKit
import Observation

@Observable
final class FriendListViewModel {
    private(set) var state = FriendListContract.State()

    @ObservationIgnored
    @Injected(\.personRepository) private var personRepository

    func onEvent(_ event: FriendListContract.Event) {
        switch event {
        case .addTapped:
            state.isAddFriendPresented = true
        case .addFriendDismissed:
            state.isAddFriendPresented = false
        }
    }

    func run() async {
        await observeFriends()
    }

    private func observeFriends() async {
        for await people in Observations({ self.personRepository.people }) {
            state.items = people.map { $0.toListItem() }
        }
    }
}

private extension Person {
    func toListItem() -> FriendListItem {
        FriendListItem(id: id, name: name)
    }
}
