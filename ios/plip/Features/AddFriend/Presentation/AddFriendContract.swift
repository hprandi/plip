import Foundation

enum AddFriendContract {
    struct State {
        var name = ""
        var isSaving = false
    }

    enum Event {
        case nameChanged(String)
        case addTapped
        case cancelTapped
    }

    enum Effect {
        case dismiss
    }
}

extension AddFriendContract.State {
    var canAdd: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty && !isSaving
    }
}
