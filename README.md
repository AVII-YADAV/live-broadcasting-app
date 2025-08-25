# Live Broadcasting App

A new Flutter project for a live broadcasting application.

## Table of Contents

- [Features](#features)
- [Screenshots](#screenshots)
- [Getting Started](#getting-started)
  - [Prerequisites](#prerequisites)
  - [Installation](#installation)
- [Project Structure](#project-structure)
- [Dependencies](#dependencies)
- [Contributing](#contributing)

## Features

-   **Onboarding:** A beautiful onboarding screen with options to log in or sign up.
-   **Authentication:**
    -   User registration with email and password.
    -   User login with email and password.
    -   Social login with Google and Facebook.
    -   Detailed user registration with fields for full name, username, bio, location, birthdate, and social media links (Instagram, Twitter, LinkedIn).
-   **Main App:**
    -   A tab-based navigation system with "Explore" and "Profile" tabs.
    -   A floating action button with options to "Go live" or "Post to Explore".
-   **Explore:**
    -   A feed of posts from other users.
    -   Tabs to switch between "Explore" and "Following" feeds.
-   **Profile:**
    -   A detailed user profile screen with a profile picture, username, bio, and social media links.
    -   Statistics for posts, followers, and following.
    -   Ability to edit the user profile.
    -   Separate screens to view the list of followers and following.
-   **Custom Widgets:**
    -   A variety of custom widgets to create a unique and consistent user interface.

## Screenshots

(Add screenshots of the app here)

## Getting Started

### Prerequisites

-   [Flutter](https://flutter.dev/docs/get-started/install)
-   [Dart](https://dart.dev/get-dart)

### Installation

1.  Clone the repository:
    ```sh
    git clone https://github.com/your-username/live_broadcasting_app.git
    ```
2.  Install the dependencies:
    ```sh
    flutter pub get
    ```
3.  Run the app:
    ```sh
    flutter run
    ```

## Project Structure

```
live_broadcasting_app/
├── android/
├── assets/
│   ├── icons/
│   └── images/
├── build/
├── ios/
├── lib/
│   ├── main.dart
│   ├── screens/
│   │   ├── auth/
│   │   │   ├── login_screen.dart
│   │   │   ├── onboarding_screen.dart
│   │   │   ├── registration_screen.dart
│   │   │   └── signup_screen.dart
│   │   └── tabs_screen/
│   │       ├── explore_page.dart
│   │       ├── tabs_screen.dart
│   │       ├── model/
│   │       │   └── user_model.dart
│   │       ├── profile_screens/
│   │       │   ├── followers_screen.dart
│   │       │   ├── following_screen.dart
│   │       │   └── profile_page.dart
│   │       └── widgets/
│   │           └── post_widget.dart
│   └── widgets/
│       ├── buildStatItem.dart
│       ├── custom_text_field.dart
│       ├── gradient_button.dart
│       ├── option_line_widget.dart
│       ├── row_profile_social.dart
│       ├── social_login_options_widget.dart
│       └── text_with_underline.dart
├── linux/
├── macos/
├── test/
├── web/
└── windows/
```

## Dependencies

-   `flutter`
-   `cupertino_icons`

## Contributing

Contributions are welcome! Please feel free to submit a pull request."# live_broadcasting_app" 
