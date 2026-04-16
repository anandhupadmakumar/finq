# FinQ (Flutter App) — Module Wise Project Report (4 Students)

## Abstract
**FinQ** is a Flutter-based mobile application that provides a structured, content-driven user experience with authenticated access and multiple information modules such as **News**, **Blogs**, **Offers**, **Events**, **Gallery**, **About Us**, **Contact Us**, **Quick Links**, and **Profile**. The app consumes backend REST APIs and also supports **Firebase Cloud Messaging push notifications** with deep-link style navigation to relevant screens.

## Objectives
- **Provide a single mobile app** to access organization updates and resources (news, events, offers, etc.).
- **Enable authenticated access** with token-based session handling.
- **Integrate REST APIs** for dynamic content.
- **Support push notifications** and open the relevant module when the user taps a notification.
- **Deliver a clean UI** with reusable widgets and responsive layout.

## Technology Stack
- **Frontend**: Flutter (Dart), Material 3 UI
- **State management & navigation**: GetX (`get`)
- **Networking**: Dio (`dio`)
- **Local storage**: Shared Preferences (`shared_preferences`)
- **Notifications**: Firebase Core / Messaging + Local Notifications  
  (`firebase_core`, `firebase_messaging`, `flutter_local_notifications`)
- **UI utilities**: ScreenUtil (`flutter_screenutil`), Cached images (`cached_network_image`), Shimmer loader (`shimmer`)
- **Media & sharing**: `photo_view`, `video_player`, `chewie`, `share_plus`, `youtube_player_flutter`
- **HTML rendering**: `flutter_widget_from_html_core` / `flutter_html`
- **PDF viewing**: `syncfusion_flutter_pdfviewer`

## Project Architecture (High Level)
The project is organized in a layered style:
- `lib/view/` — UI screens grouped by feature/module  
- `lib/controller/` — GetX controllers (business logic, API calls coordination, state)
- `lib/model/` — Data models for parsing API responses
- `lib/http/service/` — Networking layer (Dio requests, URL constants, loaders)
- `lib/core/` — Shared constants and color resources

### App Entry + Login Routing
- The app starts from `lib/main.dart`.
- Firebase is initialized, notification handlers are set up.
- A token (`finq_api_token`) is checked in `SharedPreferences`:
  - If token exists → open main app with bottom navigation.
  - Else → open login screen.

## Modules (Feature Wise)

### 1) Authentication Module (Login / Sign Up)
- **Location**:
  - UI: `lib/view/login/`, `lib/view/sign_up/`
  - Controller: `lib/controller/login/`, `lib/controller/sign_up/`
  - Model: `lib/model/login/`
- **Responsibilities**:
  - Validate user input (email/password)
  - Perform login API call and store token (`finq_api_token`)
  - Redirect user to main navigation after successful login
- **Key Outcome**: Secure access to app modules using token-based session.

### 2) Home & Bottom Navigation Module
- **Location**:
  - UI: `lib/view/home/` (includes `bottom_navigation_screen.dart`)
  - Controller: `lib/controller/home/`
  - Model: `lib/model/home/`
- **Responsibilities**:
  - Provide main navigation: **Home**, **About**, **Contact**, **Profile**
  - Load dashboard/home data from backend APIs
  - Manage page index and UI state using GetX observables
  - Show the **Home Carousel/Banner Slider** (multiple promotional/info images with indicator dots)

### 2A) Carousel / Banner Slider Module
- **Location**:
  - UI: `lib/view/home/` (home screen widgets/sections)
  - Data Source: Home/Dashboard API response or local assets (based on implementation)
- **Responsibilities**:
  - Display rotating banner images in the home section
  - Provide smooth swipe/auto-slide user experience
  - Highlight important announcements, offers, or campaigns visually
- **Presentation Note**:
  - The shared screenshot with worker uniforms is a **carousel banner slide** from this module.

### 3) Profile Module
- **Location**:
  - UI: `lib/view/profile/`
  - Controller: `lib/controller/profile/`
  - Model: `lib/model/profile/`
- **Responsibilities**:
  - Fetch and display profile details
  - Support profile-related actions (as implemented in the controller)
  - Maintain user-specific information across the app

### 4) About Us Module
- **Location**:
  - UI: `lib/view/about_us/`
  - Controller: `lib/controller/about_us/`
  - Model: `lib/model/about_us/`
- **Responsibilities**:
  - Fetch and render organization/app information
  - Display content (often HTML-based content from backend)

### 5) Contact Us Module
- **Location**:
  - UI: `lib/view/contact_us/`
  - Controller: `lib/controller/contact_us/`
  - Model: `lib/model/contact/`
- **Responsibilities**:
  - Display contact information
  - Submit contact requests / forms to backend (if enabled)

### 6) News Module
- **Location**:
  - UI: `lib/view/news/`, `lib/view/news_paper/`
  - Controller: `lib/controller/news/`
  - Model: `lib/model/news/`
- **Responsibilities**:
  - Fetch and list news items from API
  - Open details view; support rich text/HTML rendering
  - (Optional) Support sharing, media viewing depending on screen implementation

### 7) Blogs Module
- **Location**:
  - UI: `lib/view/blogs/`
  - Controller: `lib/controller/blogs/`
  - Model: `lib/model/blogs/`
- **Responsibilities**:
  - Fetch blog list + blog details from API
  - Render content including HTML/media

### 8) Offers Module
- **Location**:
  - UI: `lib/view/offers/`
  - Controller: `lib/controller/offers/`
  - Model: `lib/model/offers/`
- **Responsibilities**:
  - Display offers list and details
  - Handle images and caching for better performance

### 9) Events Module (List / Register / Comments)
- **Location**:
  - UI: `lib/view/events/`
  - Controller: `lib/controller/events/`
  - Model: `lib/model/events/`
- **Responsibilities**:
  - Fetch events list and event details
  - Event registration via API endpoint
  - Event comments (read/add) via API endpoints (as implemented)

### 10) Gallery Module
- **Location**:
  - UI: `lib/view/gallery/`
  - Controller: (if present) `lib/controller/` related folder
  - Model: `lib/model/gallery/`
- **Responsibilities**:
  - Load gallery images from API
  - Support zoom / preview experience (PhotoView)

### 11) Quick Links Module
- **Location**:
  - UI: `lib/view/quick_links/`
  - Controller: `lib/controller/quick_link/`
  - Model: `lib/model/quick_link/`
- **Responsibilities**:
  - Fetch and show useful external/internal links
  - Open links using device browser (`url_launcher`)

### 12) Our Team Module
- **Location**:
  - UI: `lib/view/our_team/`
  - Controller: `lib/controller/our_team/`
  - Model: `lib/model/our_teams/`
- **Responsibilities**:
  - Show team members list/details pulled from API

### 13) Newsletter Module
- **Location**:
  - Controller: `lib/controller/news_letter/`
  - Model: `lib/model/news_letter/`
  - UI: (screen folder present in `view/` if applicable)
- **Responsibilities**:
  - Subscribe/store newsletter information using API integration

## Cross-Cutting Modules (Used by Many Features)

### A) API / Networking Module
- **Location**: `lib/http/service/`
- **Key files**:
  - `http_request.dart` — common GET/POST wrapper using Dio + loader + headers
  - `http_urls.dart` — API endpoints and base URL constants
- **Responsibilities**:
  - Centralize base URL and endpoints
  - Attach auth headers (Bearer token) when available
  - Handle `401 Invalid token` by clearing session and routing to login

### B) Firebase Notification Module
- **Location**: `lib/http/service/firebase/notification_service.dart`
- **Responsibilities**:
  - Request notification permission
  - Configure local notifications channel (Android) and init (iOS/Android)
  - Listen to notification events:
    - Foreground (`onMessage`) → show local notification
    - Tap/open (`onMessageOpenedApp`, initial message) → navigate to module
  - Deep navigation based on payload key (e.g., `events`, `news`, `offers`, `blog`)

### C) UI Core / Reusable Widgets
- **Location**:
  - Shared widgets: `lib/view/widgets/`
  - Core colors/constants: `lib/core/`
- **Responsibilities**:
  - Consistent styling (colors, spacing)
  - Reusable components like text fields, buttons, loaders, image loaders
  - Responsive UI sizing using ScreenUtil

## Data Flow (Typical)
1. **User opens app** → token check in local storage.
2. **Login success** → token stored → user lands on main navigation.
3. **Controller triggers API** → uses `HttpService` (Dio) → response parsed into models.
4. **UI renders** using `Obx`/GetX observables.
5. **Notification received** → local notification displayed → tap routes user to target module.

## Student-Wise Module Distribution (4 Students)
Use the following split in your college presentation and viva. Replace names as needed.

### Student 1 — Authentication + Session Handling
- **Modules Owned**: Login, Sign Up, token storage, logout/session clear behavior.
- **Key Work**:
  - Form validation and UI
  - Store/clear `finq_api_token` using Shared Preferences
  - Integration with login APIs and navigation to main screen
- **Deliverables**:
  - Auth screens demo + API integration explanation

### Student 2 — Home/Dashboard + Profile
- **Modules Owned**: Bottom navigation, Home/Dashboard data, Profile screen + API.
- **Key Work**:
  - GetX state management for navigation and data loading
  - Home carousel/banner slider implementation and indicator behavior
  - Profile fetch/update flow (as implemented)
  - UI responsiveness and screen layout
- **Deliverables**:
  - Demonstrate bottom navigation and profile data loading

### Student 3 — Content Modules (News + Blogs + Offers)
- **Modules Owned**: News, Blogs, Offers (listing + details, HTML rendering, media/share if used).
- **Key Work**:
  - Consume respective APIs and bind to UI
  - Cache network images and improve user experience (shimmer/loading)
  - Content detail pages (HTML rendering)
- **Deliverables**:
  - Show how content is fetched and displayed (list → details)

### Student 4 — Events + Gallery + Notifications + Quick Links
- **Modules Owned**: Events (register/comments), Gallery, Quick Links, Firebase notifications routing.
- **Key Work**:
  - Events API integration, register flow, comments flow (if enabled)
  - Gallery image loading + zoom preview
  - Configure Firebase Messaging + local notifications, open correct module on tap
- **Deliverables**:
  - Live notification demo + open target screen + events/galleries walkthrough

## Testing Approach (Practical)
- **Unit level**: Validate form rules and model parsing (basic).
- **Integration level**: Verify API calls, token header behavior, and 401 handling.
- **UI level**: Verify navigation tabs, loading states, and empty/error states.
- **Notification**: Verify foreground message shows local notification; tap routes to correct screen.

## Conclusion
FinQ demonstrates a complete Flutter application with **modular feature separation**, **REST API integration**, **local session handling**, and **push notification navigation**. The app’s structure (View–Controller–Model + shared services) helps multiple developers collaborate effectively, making it suitable for a team-based academic project.

