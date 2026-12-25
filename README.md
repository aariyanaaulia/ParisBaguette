# Paris Baguette Malaysia – Website

## Project Overview

Paris Baguette Malaysia is a web-based bakery and café website developed to provide customers with a convenient online shopping and loyalty experience.

The website allows customers to explore bakery products, place orders, manage their accounts and participate in a loyalty rewards programme. It also provides an administration system for managing website operations.

## Project Objectives

- Develop a user-friendly and attractive bakery website.
- Allow customers to browse and purchase bakery products online.
- Provide customer account and order management features.
- Implement a loyalty points and rewards redemption system.
- Provide challenges and badge achievements to encourage customer engagement.
- Allow administrators to manage products, categories, rewards, customers and orders.

## Technologies Used

| Technology | Purpose |
|---|---|
| HTML | Website structure |
| CSS | Website styling and layout |
| JavaScript | Interactive features |
| PHP | Backend development |
| MySQL | Database management |
| Bootstrap | Responsive website components |
| XAMPP | Local development environment |
| Visual Studio Code | Code editor |

## Website Features

### Customer Features
- Home Page
- About Us
- Product Catalogue
- Product Search and Category Filter
- Shopping Cart
- Customer Registration and Login
- Checkout and Payment Method Selection
- Order History
- Customer Profile
- Loyalty Points System
- Rewards Redemption
- SweetQuest Challenges
- Badge Achievement System
- My Rewards

### Administrator Features
- Admin Login
- Admin Dashboard
- Product Management (Add, Edit and Delete)
- Category Management
- Customer Management
- Order Management
- Rewards Management
- Redemption Management
- Sales Reports

## Database

The project uses MySQL to store and manage website information.

Database name: `paris_baguette_db`

The database supports:
- Customer information
- Product information
- Product categories
- Shopping cart and orders
- Loyalty points
- Rewards and redemptions
- Challenges and badges

## Installation and Setup

Follow these steps to run the website locally.

1. Install [XAMPP](https://www.apachefriends.org/).
2. Start Apache and MySQL from the XAMPP Control Panel.
3. Copy the project folder into:

   `C:\xampp\htdocs\paris_baguette`

4. Open phpMyAdmin:

   `http://localhost/phpmyadmin`

5. Create a database named `paris_baguette_db`.
6. Import your prepared database SQL file.
7. Configure the database connection in `db.php` using your local MySQL settings.
8. Open the website in your browser:

   `http://localhost/paris_baguette/`

## Project Structure

```text
paris_baguette/
│
├── admin/
│   └── Admin management pages
│
├── images/
│   └── Product and badge images
│
├── index.php
├── about.php
├── products.php
├── cart.php
├── checkout.php
├── login.php
├── register.php
├── order_history.php
├── my_profile.php
├── rewards.php
├── my_rewards.php
├── challenges_customer.php
├── db.php
└── README.md
```

## Design Concept

The website uses a modern and elegant design inspired by the Paris Baguette brand.

**Colour Palette:**
- Navy Blue: `#203963`
- Gold: `#C7A56A`
- Cream: `#F8F6F1`
- White: `#FFFFFF`

The Poppins font is used throughout the website to maintain a consistent and professional appearance.

## Project Information

**Project Name:** Paris Baguette Malaysia Website

**Project Type:** E-Commerce and Customer Loyalty Website

**Development Environment:** XAMPP and Visual Studio Code

**Database:** MySQL

**Programming Language:** PHP

---

© 2026 Paris Baguette Malaysia. All Rights Reserved.