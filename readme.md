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

- XAMPP (Apache + MySQL)
- SWI-Prolog

---

### 2. Place Project

Copy the folder into:
C:\xampp\htdocs\inventory_prolog

---

### 3. Start XAMPP

Open XAMPP Control Panel:

- Start Apache ✅
- Start MySQL ✅

---

### 4. Setup Database

Import database.sql into the XAMPP phpMyAdmin interface

### 5. Install Prolog

Make sure SWI-Prolog is installed here:

C:\Program Files\swipl\bin\swipl.exe

⚠️ If installed elsewhere, update this line in backend.php:

$cmd = "\"C:\\Program Files\\swipl\\bin\\swipl.exe\" -s inventory.pl -g main -t halt."; 6. Run the System

Open browser:

http://localhost/inventory_prolog
