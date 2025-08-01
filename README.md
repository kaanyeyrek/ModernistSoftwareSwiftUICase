Modernist Software SwiftUI Case

A SwiftUI-based app for managing users, adding/removing favorites, and searching through favorite users, with a focus on modularity, flexibility, and real-time updates.

Key Features
User List: Displays users fetched from an API with the ability to add/remove users to/from favorites.

Favorites View: Lists favorite users with a search bar for filtering by name/email.

User Detail View: Shows detailed information about each user, including name, email, phone, website, and company.

Advanced Concepts
1. Modular Architecture
The app is designed with a modular architecture to separate concerns and ensure code reusability.

Key features like the Network Service, UserDefaults Manager, and ViewModels are separated into distinct modules, improving maintainability and scalability.

Protocol-Oriented Programming (POP) is used to decouple modules, allowing easy swapping of implementations without modifying other parts of the app.

2. Protocol-Oriented Dependency Injection
By using protocols and dependency injection, the app ensures that each component is independent and easy to test. For example, the Network Service is injected into the UserViewModel, allowing easy substitution with mock services for testing purposes.

3. Real-Time Data Binding
@StateObject and @ObservedObject are used for reactive data binding.

Changes made to the favorite list or user data are automatically reflected across all views, ensuring real-time updates without manual refreshing.

4. Generic UserDefaults Manager
A generic UserDefaults manager is implemented for flexible and reusable storage of Codable objects.

This manager abstracts away the complexity of saving and retrieving data, allowing different types of objects (such as users and favorites) to be stored and fetched with ease.

5. Real-Time Search Functionality
Both the User List View and Favorites View include a search bar for filtering users.

The search functionality is efficient and real-time, allowing users to quickly find what they are looking for without unnecessary performance hits.

Technologies
SwiftUI: The entire UI is built using SwiftUI, ensuring a clean and modern declarative approach.

UserDefaults: For persistent storage of favorite users and other data.

Protocol-Oriented Programming: Ensures modularity and flexibility by defining clear protocols and injecting dependencies.

Conclusion
This app demonstrates a modular, testable, and scalable architecture, built with SwiftUI. The design focuses on reusability, separation of concerns, and real-time updates to provide an efficient and seamless user experience.
