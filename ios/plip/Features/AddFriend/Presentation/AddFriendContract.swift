import Foundation

enum AddFriendContract {
    struct State {
        var name = ""
        var isSaving = false
        var canAdd: Bool { !name.trimmingCharacters(in: .whitespaces).isEmpty && !isSaving }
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
