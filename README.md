# Swiggy Clone (Flutter) - 3 Screens

A simple **Swiggy clone** built in **Flutter** with **3 screens**: **Login**, **OTP**, and **Home**. This project is created to demonstrate **BLoC pattern** for state management and integration with **Firebase Authentication (OTP login)**, along with API handling and UI updates using BLoC.  

---

## Screens

1. **Login Screen**  
   - User enters phone number  
   - Initiates OTP request via Firebase  

2. **OTP Screen**  
   - User enters OTP received  
   - Verification handled via Firebase Authentication  

3. **Home Screen**  
   - Displays dummy content after successful login  

---

## Features

- **BLoC Pattern**  
  - Separate `Event`, `State`, and `Bloc` for Login, OTP, and Home flows  
  - UI updates reactively based on state changes  

- **Firebase OTP Authentication**  
  - Phone number verification using Firebase  

- **API Integration (Optional/Example)**  
  - Demonstrates API call handling using BLoC (can be extended for product or banner APIs)  

- **Clean Architecture Concept**  
  - Separation of UI, Business Logic, and Data layers  

---

## Project Structure


