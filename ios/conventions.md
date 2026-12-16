# Conventions

## Folder structure

- Folders are PascalCase.
- `App/`: app entry point and composition root.
- `Core/Domain/`: entities and repository protocols shared by more than one feature.
- `Core/Data/`: persistence and repository implementations shared by more than one feature.
- `Features/<Name>/`: one folder per feature, with only the layers it needs (`Domain/`, `Data/`, `Presentation/`).
- Code used by a single feature lives in that feature, not in `Core/`.

## Structs and extensions

- Struct body: stored properties, initializers and small nested types central to the type.
- Extensions: protocol conformances (one protocol per extension), helper methods and computed properties.

## Naming

- Screens end in `Screen` (`ExpenseListScreen`).
- Components have no suffix (`ExpenseRow`).
- A screen's view model is `<Name>ViewModel` (`ExpenseListViewModel`).

## General conventions

- Avoid comments. Comment only when the why is not evident from the code. Before commenting, try to make the why explicit with well-named methods and variables.
