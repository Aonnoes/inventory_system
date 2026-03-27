# 📦 Smart Inventory System (Prolog + Web Stack)

A simple yet powerful inventory system that demonstrates the strengths of **Prolog as a logic engine** integrated with a modern web stack.

---

## 🚀 Features

### 🧾 Inventory Management

- Add products
- Edit products (inline editing)
- Delete products
- Duplicate items

### 🧠 Prolog Intelligence

- Total inventory calculation
- Spoilage analysis
- Low stock detection
- Restock recommendations

### 🎨 UI/UX

- Clean black & white minimalist design
- Interactive table (highlight, edit, duplicate)
- Responsive layout
- Real-time updates

---

## 🧰 Tech Stack

| Layer        | Technology            |
| ------------ | --------------------- |
| Frontend     | HTML, CSS, JavaScript |
| Backend      | PHP                   |
| Database     | MySQL                 |
| Logic Engine | Prolog (SWI-Prolog)   |

---

## 📁 Project Structure

inventory_prolog/  
│── index.html  
│── style.css  
│── script.js  
│── backend.php  
│── inventory.pl

---

## ⚙️ Setup Guide

### 1. Install Requirements

- [XAMPP](https://www.apachefriends.org/) (Apache + MySQL)
- [SWI-Prolog](https://www.swi-prolog.org/)

---

### 2. Place Project

Copy the project folder into:
C:\xampp\htdocs\inventory_prolog

### 3. Start XAMPP

Open the XAMPP Control Panel:

- Start **Apache** ✅
- Start **MySQL** ✅

---

### 4. Setup Database

Import `database.sql` into the XAMPP **phpMyAdmin** interface.

---

### 5. Install Prolog

Ensure SWI-Prolog is installed at:
C:\Program Files\swipl\bin\swipl.exe

---

### 6. Run the System

Open your browser and navigate to:
http://localhost/inventory_system
