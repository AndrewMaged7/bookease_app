# BookEase -- Service Booking App

BookEase is a Flutter mobile application that makes booking everyday
services simple and convenient. Users can explore available services,
view service details, choose a specialist, check available appointment
times, and manage their bookings in one place.

The app is built with **Flutter** and follows **Clean Architecture**,
with **Cubit/Bloc** for state management.

## Table of Contents

-   [Overview](#overview)
-   [Features](#features)
-   [Application Flow](#application-flow)
-   [Architecture](#architecture)
-   [Tech Stack](#tech-stack)
-   [Project Structure](#project-structure)

## Overview

BookEase helps users discover and book services without needing to
contact service providers manually to ask about details or appointment
availability.

The app presents service information such as its name, image, category,
description, price, duration, and rating. Users can then select a
specialist and an available date and time for their appointment.

## Features

### Authentication

-   User registration.
-   Login.
-   Forgot password.
-   Email OTP verification.
-   Reset password.

### Home

-   Browse featured and popular services.
-   Explore service categories.
-   Search for services.
-   Filter services by category.
-   View key service information, including image, name, price,
    duration, and rating.

### Service Details & Booking

-   View detailed service information.
-   Browse available specialists.
-   Select an appointment date using a calendar.
-   Retrieve and display available time slots for the selected date.
-   Review booking details before confirmation.

### My Bookings

-   View the user's bookings.
-   Separate upcoming and past bookings.
-   Keep track of appointment details.

### Profile

-   View user information.
-   Edit profile details.
-   Update the profile image.
-   Log out.

## Application Flow

1.  **Authentication:** The user creates an account or logs in.
2.  **Discover Services:** The user browses services and categories on
    the home screen.
3.  **Choose a Service:** The user opens a service to view its details
    and available specialists.
4.  **Select an Appointment:** The user chooses a date and an available
    time slot.
5.  **Confirm Booking:** The user reviews the appointment information
    and confirms the booking.
6.  **Manage Bookings:** The user can view their upcoming and past
    appointments.
7.  **Manage Profile:** The user can view and update their personal
    information.

## Architecture

BookEase follows **Clean Architecture** to keep the code organized,
maintainable, and easier to test.

The application is separated into three main layers:

### Presentation Layer

-   Screens and reusable widgets.
-   Cubits and states.
-   Handles user interactions and displays application state.

### Domain Layer

-   Use cases.
-   Repository contracts.
-   Contains the application's core business logic.

### Data Layer

-   Data models.
-   Repository implementations.
-   Remote data sources and API communication.

### State Management

The app uses **Cubit/Bloc** to manage UI state and coordinate actions
between the presentation layer and domain use cases.

## Tech Stack

  Technology / Package   Purpose
  ---------------------- ---------------------------------------
  Flutter                Cross-platform mobile app development
  Dart                   Application programming language
  flutter_bloc           State management using Cubit/Bloc
  Dio                    HTTP client for API communication
  GetIt                  Dependency injection
  Injectable             Dependency injection code generation
  flutter_screenutil     Responsive sizing and layout
  Hive                   Local data storage

## Project Structure

The project is organized by feature, with each feature separated into
Clean Architecture layers.

``` text
lib/
├── core/
│   ├── colors/
│   ├── fonts/
│   ├── network/
│   ├── services/
│   └── ...
├── features/
│   ├── auth/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   ├── home/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   ├── details/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   ├── bookings/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   └── profile/
│       ├── data/
│       ├── domain/
│       └── presentation/
└── main.dart
```

> The structure above illustrates the feature-based Clean Architecture
> approach. Folder names may differ slightly depending on the final
> project implementation.
