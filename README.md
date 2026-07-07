# iOS MVVM + DI Practice

A minimal SwiftUI project demonstrating **MVVM architecture** with **Dependency Injection** using protocol-based abstractions.

---

## Project Structure

```
testing/
├── App/
│   └── testingApp.swift          # Entry point — wires up DI graph
│
├── Core/
│   ├── Network/
│   │   ├── NetworkClient.swift   # Generic HTTP client
│   │   ├── ApiConfig.swift       # Base URL config
│   │   └── ApiError.swift        # Typed network errors
│   └── State/
│       └── LoaderState.swift     # Generic async state enum
│
├── Features/
│   └── User/
│       ├── Model/
│       │   └── User.swift        # Decodable data model
│       ├── Services/
│       │   └── UserServices.swift  # Fetches users via NetworkClient
│       ├── ViewModel/
│       │   └── UserViewModel.swift # Holds state, calls service
│       └── View/
│           └── UserView.swift    # Renders state, owns ViewModel
│
└── Mock/
    └── UserMockServices.swift    # Fake service for previews & tests
```

---

## Architecture

### MVVM

| Layer | Responsibility |
|-------|---------------|
| **Model** | Plain data (`User`) — no logic |
| **ViewModel** | Fetches data, publishes `States<[User]>` |
| **View** | Reads `@Published` state, renders UI |

```
View  ──calls──▶  ViewModel  ──calls──▶  Service  ──calls──▶  NetworkClient
  ◀──@Published──                ◀──throws──          ◀──URLSession──
```

### State Machine

```swift
enum States<T> {
    case idle
    case loading
    case sucess(T)
    case failure(String)
}
```

`UserView` switches on this enum — each case maps to a distinct UI.

---

## Dependency Injection

Every dependency is injected through a **protocol**, never a concrete type.

```
NetworkClientProtocol
    └── NetworkClient (live)       ← used in production

UserServicesProtocol
    ├── UserServices(client:)      ← uses real NetworkClient
    └── UserMockServices(client:)  ← returns hardcoded data (previews/tests)
```

### Composition root — `testingApp.swift`

```swift
private let client = NetworkClient(baseURL: ApiConfig.live.baseURL)

UserView(viewModel: UserViewModel(service: UserServices(client: client)))
```

All objects are built here and passed down — nothing creates its own dependencies internally.

### Swapping for tests / previews

```swift
// Preview — no network needed
UserViewModel(service: UserMockServices(client: ...))

// Test — inject any conforming mock
UserViewModel(service: MyCustomMock())
```

---

## Data Flow

```
.task { await viewModel.load() }
    │
    ▼
state = .loading  →  ProgressView()
    │
    ▼
service.fetchUsers()
    │
    ├─ success → state = .sucess(users)  →  List(users)
    └─ failure → state = .failure(msg)   →  Text(msg)
```

---

## API

- **Base URL:** `https://jsonplaceholder.typicode.com`
- **Endpoint:** `GET /users`
- **Model:** `{ id, name, email }`
# swiftui-mvvm-practice
