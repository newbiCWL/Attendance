# Blueprint: Teacher's Attendance Management App

## Overview

This document outlines the design, features, and architecture of the Teacher's Attendance Management App. This Flutter-based mobile application is designed to be a comprehensive tool for teachers to manage student attendance, generate reports, and handle student data efficiently.

## Style and Design

The app will adhere to Material Design 3 principles, prioritizing a clean, intuitive, and accessible user experience.

*   **Color Scheme:** A professional and visually appealing color palette will be used. The app will support both light and dark themes.
*   **Typography:** Google Fonts will be used to create a clear and readable text hierarchy (e.g., Oswald for headers, Roboto for body text).
*   **Iconography:** Meaningful Material Design icons will be used to enhance usability and provide clear visual cues for actions.
*   **Layout:** The app will feature a dashboard-style home screen for easy access to key functionalities. Lists and cards will be used to present information in an organized manner.

## Features

### Core Features:

1.  **Home Screen Dashboard:** A central hub with quick access to all major features using interactive tiles:
    *   Attendance
    *   Monthly Report
    *   Weekly Report
    *   Student Management

2.  **Attendance Management:**
    *   Directly access a list of all students from the home screen.
    *   Mark each student's attendance with clear "Present" and "Absent" buttons.
    *   Save the attendance record for the day.

3.  **Reporting:**
    *   **Weekly Reports:** Generate and view attendance reports for the past week.
    *   **Monthly Reports:** Generate and view attendance reports for the past month.

4.  **Student Management (CRUD):**
    *   **Create:** Add new students to the roster.
    *   **Read:** View a list of all students.
    *   **Update:** Edit student information.
    *   **Delete:** Remove students from the roster.

### Technical Features:

*   **State Management:** `provider` will be used for managing app-wide state.
*   **Navigation:** `go_router` will handle declarative routing and navigation. Back buttons will be present on all non-root screens.
*   **Data Models:** The app will use structured, type-safe data models for `Student` and `AttendanceRecord`.

## Current Implementation Plan

**Goal:** Enhance UI/UX and build out placeholder screens.

**Steps:**

1.  **Add Back Buttons:** Ensure all screens except the home screen have a visible and functional back button within the `AppBar`.
2.  **Refactor Attendance Screen:**
    *   Replace the `Checkbox` with a `Row` of two buttons: "Present" and "Absent".
    *   Update the state management to track three states for each student: present, absent, or not yet marked.
    *   The buttons will be styled to reflect the current selection.
3.  **Implement Placeholder Screens:**
    *   Add a basic `Scaffold` with a titled `AppBar` and a placeholder `Text` widget to `weekly_report_screen.dart`, `monthly_report_screen.dart`, and `student_management_screen.dart`.

