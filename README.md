# 🚗 Aghslha | اغسلها

\<p align="center">
&#x20; \*\*Smart Car Wash Booking System\*\*
\</p>

\<p align="center">
&#x20; A complete car wash booking platform that connects customers with car wash centers through a seamless mobile experience and an easy-to-manage dashboard.
\</p>

---

## 📖 About The Project

**Aghslha (اغسلها)** is a complete car wash booking system designed to make booking car wash services easier, faster, and more convenient.

The system allows customers to register, explore available car wash centers, select services, and schedule appointments through a mobile application.

It consists of three main components:

- **Mobile Application:** Built with Flutter for customers.
- **Backend API:** Built with Laravel to handle business logic and data management.
- **Admin Dashboard:** Built with React to manage the platform and bookings.

## ✨ Features

### 📱 Customer Mobile App

- User Registration & Login.
- Browse Available Car Wash Centers.
- Explore Available Car Wash Services.
- Select Preferred Services.
- Book Car Wash Appointments.
- Choose Preferred Appointment Times.
- Easy-to-use User Interface.

### ⚙️ Backend

- Laravel RESTful API.
- User Authentication.
- Booking Management.
- Service and Car Wash Center Management.
- Communication Between Mobile App and Dashboard.

### 🖥️ Admin Dashboard

- Manage Car Wash Centers.
- Manage Available Services.
- View and Manage Customer Bookings.
- Manage Platform Data.

## 🛠️ Tech Stack

| Technology | Usage               |
| ---------- | ------------------- |
| Flutter    | Mobile Application  |
| Dart       | Mobile Development  |
| Laravel    | Backend Development |
| PHP        | Backend Language    |
| React      | Admin Dashboard     |
| REST API   | Communication       |

## 🏗️ System Architecture

```text
          Aghslha System
                |
       -------------------
       |                 |
   Flutter App      React Dashboard
       |                 |
       |                 |
       ------ REST API ---
                |
             Laravel
                |
             Database
```

## 📸 Screenshots

Add screenshots of the mobile application and admin dashboard here.

## 🚀 Getting Started

### Mobile Application Setup

**Prerequisites**

- Flutter SDK
- Dart SDK
- Android Studio or VS Code

**Installation**

1. Clone the repository:

```bash
git clone YOUR_MOBILE_REPOSITORY_URL
```

2. Navigate to the project:

```bash
cd a8slha
```

3. Install dependencies:

```bash
flutter pub get
```

4. Run the application:

```bash
flutter run
```

### Backend Setup

The Laravel backend is maintained in a separate repository.

```bash
git clone YOUR_BACKEND_REPOSITORY_URL
cd YOUR_BACKEND_FOLDER
composer install
cp .env.example .env
php artisan key:generate
php artisan migrate
php artisan serve
```

Configure your database credentials and API settings in the `.env` file.

### Admin Dashboard Setup

The React dashboard is maintained in a separate repository.

```bash
git clone YOUR_DASHBOARD_REPOSITORY_URL
cd YOUR_DASHBOARD_FOLDER
npm install
npm run dev
```

Configure the API base URL to connect the dashboard to the Laravel backend.

## 🎯 Project Goals

- Simplify the car wash booking process.
- Provide a smooth customer experience.
- Help car wash centers manage their services and appointments.
- Provide administrators with an organized management dashboard.
- Build an integrated platform using modern technologies.

## 🔮 Future Enhancements

- Online Payment Integration.
- Push Notifications.
- Booking History.
- Customer Ratings and Reviews.
- Advanced Analytics and Reports.

## 👨‍💻 Development

Developed with ❤️ using:

**Flutter | Laravel | React**

---

\<p align="center">   \*\*Aghslha – Your Car Wash, Your Schedule! 🚗\*\* \</p>
