import FactoryKit
import Observation

@Observable
final class FriendListViewModel {
    private(set) var state = FriendListContract.State()

    @ObservationIgnored
    @Injected(\.personRepository) private var personRepository

    func run() async {
        for await people in Observations({ self.personRepository.people }) {
            state.items = people.map { FriendListItem(id: $0.id, name: $0.name) }
        }
    }
}
