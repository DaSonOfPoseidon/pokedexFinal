# Contributing to Jackson's Pokedex

Thank you for considering contributing to this project! This document provides guidelines and instructions for contributing.

## Table of Contents
- [Code of Conduct](#code-of-conduct)
- [Getting Started](#getting-started)
- [Development Setup](#development-setup)
- [Making Changes](#making-changes)
- [Coding Standards](#coding-standards)
- [Testing](#testing)
- [Submitting Changes](#submitting-changes)

## Code of Conduct

- Be respectful and inclusive
- Focus on constructive feedback
- Help others learn and grow
- Keep discussions professional

## Getting Started

### Prerequisites
- macOS with Xcode 14.0 or later
- iOS 15.0+ development knowledge
- SwiftUI experience
- Git version control familiarity

### Development Setup

1. **Fork the repository**
   ```bash
   # Click 'Fork' on GitHub, then clone your fork
   git clone https://github.com/YOUR_USERNAME/pokedexFinal.git
   cd pokedexFinal
   ```

2. **Create a feature branch**
   ```bash
   git checkout -b feature/your-feature-name
   # or
   git checkout -b fix/issue-description
   ```

3. **Open in Xcode**
   ```bash
   open pokedexFinal.xcodeproj
   ```

4. **Build and run**
   - Select target device/simulator
   - Press ⌘R to build and run

## Making Changes

### Branch Naming
- Features: `feature/search-by-type`
- Bug fixes: `fix/crash-on-load`
- Documentation: `docs/update-readme`
- Performance: `perf/optimize-grid`

### Commit Messages
Follow the Conventional Commits specification:

```
type(scope): brief description

Detailed explanation of changes (optional)

Fixes #123 (if applicable)
```

**Types:**
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation changes
- `style`: Code style changes (formatting, etc.)
- `refactor`: Code refactoring
- `perf`: Performance improvements
- `test`: Adding or updating tests
- `chore`: Maintenance tasks

**Examples:**
```
feat(search): add filter by Pokemon generation

fix(detail): resolve image loading crash for missing assets

docs(readme): update installation instructions

perf(grid): implement lazy loading for Pokemon list
```

## Coding Standards

### Swift Style Guide

1. **Indentation**: 4 spaces (not tabs)

2. **Naming Conventions**
   ```swift
   // Classes, Structs, Enums: PascalCase
   class PokemonDataManager { }
   struct TypeColor { }
   enum DataError { }

   // Functions, Variables: camelCase
   func loadPokemon() { }
   var filteredPokemon: [Pokemon] = []

   // Constants: camelCase
   let maxPokemonCount = 1025
   ```

3. **Organization**
   ```swift
   // Use MARK comments for organization
   // MARK: - Properties
   // MARK: - Lifecycle
   // MARK: - Public Methods
   // MARK: - Private Methods
   ```

4. **SwiftUI Best Practices**
   ```swift
   // Extract complex views into computed properties
   var body: some View {
       VStack {
           headerView
           contentView
           footerView
       }
   }

   private var headerView: some View {
       // Header implementation
   }
   ```

5. **Error Handling**
   ```swift
   // Use Result type for operations that can fail
   func loadData() -> Result<[Pokemon], DataError> {
       // Implementation
   }

   // Don't use fatalError() in production code
   // ❌ fatalError("This should never happen")
   // ✅ return .failure(.unexpectedError)
   ```

6. **Comments**
   ```swift
   // Add comments for complex logic
   // Use /// for documentation comments

   /// Filters Pokemon based on search criteria
   /// - Parameter searchText: The text to search for
   /// - Returns: Filtered array of Pokemon
   func filterPokemon(by searchText: String) -> [Pokemon] {
       // Implementation
   }
   ```

### File Structure

Place new files in the appropriate directory:
```
Core Models/     - Data models, managers, utilities
Helpers/         - Reusable UI components
Data/            - JSON data files
Tests/           - Unit and UI tests
```

## Testing

### Writing Tests

1. **Unit Tests** (`pokedexFinalTests/`)
   ```swift
   import XCTest
   @testable import pokedexFinal

   class PokemonDataTests: XCTestCase {
       func testPokemonDecoding() {
           let result = decodePokemon(from: "pokedex")

           if case .success(let pokemon) = result {
               XCTAssertFalse(pokemon.isEmpty)
               XCTAssertEqual(pokemon.count, 809)
           } else {
               XCTFail("Failed to decode Pokemon data")
           }
       }
   }
   ```

2. **UI Tests** (`pokedexFinalUITests/`)
   ```swift
   func testSearchFunctionality() {
       let app = XCUIApplication()
       app.launch()

       let searchField = app.textFields["Search Pokemon"]
       searchField.tap()
       searchField.typeText("Pikachu")

       XCTAssertTrue(app.staticTexts["Pikachu"].exists)
   }
   ```

### Running Tests

```bash
# All tests
⌘U in Xcode

# Specific test class
xcodebuild test -scheme pokedexFinal -destination 'platform=iOS Simulator,name=iPhone 15'
```

## Submitting Changes

### Pull Request Process

1. **Update your branch**
   ```bash
   git checkout main
   git pull origin main
   git checkout your-feature-branch
   git rebase main
   ```

2. **Run tests**
   - Ensure all tests pass
   - Add tests for new features
   - Verify app runs without errors

3. **Update documentation**
   - Update README.md if needed
   - Add CHANGELOG.md entry
   - Update code comments

4. **Create Pull Request**
   - Use a descriptive title
   - Reference related issues
   - Explain what changed and why
   - Add screenshots for UI changes

### PR Template

```markdown
## Description
Brief description of changes

## Type of Change
- [ ] Bug fix
- [ ] New feature
- [ ] Performance improvement
- [ ] Documentation update

## Testing
- [ ] Tested on iPhone simulator
- [ ] Tested on iPad simulator
- [ ] Unit tests added/updated
- [ ] All tests passing

## Screenshots (if applicable)
[Add screenshots here]

## Related Issues
Fixes #123

## Checklist
- [ ] Code follows project style guidelines
- [ ] Self-review completed
- [ ] Comments added for complex code
- [ ] Documentation updated
- [ ] No new warnings introduced
```

### Review Process

1. Maintainer reviews code
2. Automated tests run
3. Address review feedback
4. Maintainer approves and merges

## Areas for Contribution

### High Priority
- [ ] Generation 8 & 9 Pokemon data
- [ ] Remote data fetching (PokeAPI)
- [ ] Unit test coverage
- [ ] Type effectiveness calculator
- [ ] Favorites system

### Medium Priority
- [ ] Advanced filtering (type, generation, stats)
- [ ] Sort options
- [ ] Dark mode optimization
- [ ] iPad layout improvements
- [ ] Accessibility enhancements

### Nice to Have
- [ ] Evolution chain visualization
- [ ] Move details
- [ ] Shiny Pokemon variants
- [ ] Localization (multiple languages)
- [ ] Stats comparison tool

## Questions?

- Open an issue for bugs
- Start a discussion for feature ideas
- Contact maintainer for urgent matters

## License

By contributing, you agree that your contributions will be licensed under the same license as the project.

---

Thank you for contributing! 🎉
