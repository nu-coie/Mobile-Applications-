# Movie World App

A Flutter-based movie application designed to retrieve and display movie information using The Movie Database (TMDB) API. This project demonstrates REST API integration, JSON data processing, and navigation between application screens.

## Features

- Movie information retrieved from the TMDB API.
- Now Showing and Popular Movies sections.
- Dynamic display of movie titles, ratings, and release dates.
- A dedicated details screen for the selected movie.
- Splash screen and navigation between application screens.

## Movie World App Structure

```mermaid
flowchart TD
    S[Splash Screen] --> H[Home Screen]
    H -->|HTTP GET Request| API[TMDB API]
    API -->|JSON Response| H
    H --> N[Now Showing]
    H --> P[Popular Movies]
    N -->|Selected Movie| D[Movie Details Screen]
    P -->|Selected Movie| D
    D -->|Navigate Back| H
```

## Flutter Widgets and Concepts

The application demonstrates several Flutter widgets and programming concepts:

- **StatefulWidget:** Manages application data that changes after an API request.
- **Navigator:** Facilitates navigation and the transfer of selected movie data between screens.
- **HTTP GET:** Retrieves movie information from a remote server using the `http` package.
- **Uri.parse():** Converts the API URL into a URI object.
- **jsonDecode():** Converts the JSON response into Dart data structures.
- **Future and async/await:** Handle asynchronous API requests.

## API Integration

The application communicates with the TMDB API through the following endpoints:

| Endpoint | Description |
| --- | --- |
| `/3/movie/now_playing` | Retrieves movies currently playing. |
| `/3/movie/popular` | Retrieves popular movies. |

The received JSON data is processed and displayed within the corresponding sections of the application. A valid TMDB API key is required to retrieve movie data. Keep the key out of public source code.

For more information, refer to the [TMDB API Documentation](https://developer.themoviedb.org/docs/getting-started).

## Design Inspiration

The application is designed around a simple movie browsing experience. The home screen organizes movies into two categories, allowing users to explore movie information and navigate to a dedicated details screen.

Feel free to contribute, report issues, or suggest improvements. Your feedback helps enhance the course materials.

## Movie World App - Output

The application consists of a Splash Screen, a Home Screen displaying Now Showing and Popular Movies, and a Movie Details Screen.

<!-- Add the actual application screenshots here when available. -->
