# Conventions

## Folder structure

- Folders are PascalCase.
- `App/`: app entry point and composition root.
- `Core/Domain/`: entities, repository protocols and domain logic shared by more than one feature.
- `Core/Data/`: persistence and repository implementations shared by more than one feature.
- `Features/<Feature>/`: one folder per feature (e.g. `FriendList/`), with only the layers it needs (`Domain/`, `Data/`, `Presentation/`).
- Code used by a single feature lives in that feature, not in `Core/`.

## Structs and extensions

- Struct body: stored properties, initializers and small nested types central to the type.
- Extensions: protocol conformances (one protocol per extension), accessory methods and computed properties.
- Core logic of a type stays in its body, split into small, well-named private methods.
- Conversions between types (e.g. domain to screen item) are extension methods on the source type, named `to<Target>()`.
- `run()` and event handlers delegate to named private methods instead of holding the implementation.

## Presentation architecture

- MVVM with unidirectional data flow.
- Each screen has a contract, `<Name>Contract`: a caseless `enum` grouping its `State`, `Event` and `Effect` types, in its own file.
- A view model has two outputs: `private(set) var state: <Name>Contract.State` and, when it has one-off effects, `let effects: AsyncStream<<Name>Contract.Effect>`.
- The screen consumes effects in `.task { for await effect in viewModel.effects { … } }`.
- A view model receives user input only through a synchronous `func onEvent(_ event: <Name>Contract.Event)`.
- Work tied to the screen's lifetime (e.g. observing a repository) goes in `func run() async`, started by the screen's `.task { await viewModel.run() }`.
- Views never write to view model state: no `@Bindable` or `$viewModel.property`.
- Controls that need a `Binding` get one built with `Binding(get:set:)`, whose setter calls `onEvent`.

## Naming

- Screens end in `Screen` (`ExpenseListScreen`).
- Components have no suffix (`ExpenseRow`).
- A screen's view model is `<Name>ViewModel` (`ExpenseListViewModel`).

## General conventions

- Avoid comments. Comment only when the why is not evident from the code. Before commenting, try to make the why explicit with well-named methods and variables.
