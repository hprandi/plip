import FactoryKit
import Foundation
import Observation
import os

private let logger = Logger(subsystem: "plip", category: "AddFriend")

@Observable
final class AddFriendViewModel {
    private(set) var state = AddFriendContract.State()
    let effects: AsyncStream<AddFriendContract.Effect>

    private let effectsContinuation: AsyncStream<AddFriendContract.Effect>.Continuation

    @ObservationIgnored
    @Injected(\.personRepository) private var personRepository

    init() {
        let (effects, effectsContinuation) = AsyncStream.makeStream(of: AddFriendContract.Effect.self)
        self.effects = effects
        self.effectsContinuation = effectsContinuation
    }

    func onEvent(_ event: AddFriendContract.Event) {
        switch event {
        case .nameChanged(let name):
            state.name = name
        case .addTapped:
            Task { await addFriend() }
        case .cancelTapped:
            effectsContinuation.yield(.dismiss)
        }
    }

    private func addFriend() async {
        guard state.canAdd else { return }
        state.isSaving = true

        let name = state.name.trimmingCharacters(in: .whitespaces)
        do {
            try await personRepository.add(Person(name: name))
            effectsContinuation.yield(.dismiss)
        } catch {
            logger.error("Failed to add friend: \(error)")
            state.isSaving = false
        }
    }
}
