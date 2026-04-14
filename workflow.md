# App Name: QuickBite

## 1. Product Definition (Strict Scope)

QuickBite is a mobile-first web app that connects users to nearby smart vending machines.

Strict Rules:
- ONLY 3 features
- No social features, chat, or gamification
- Max 2 onboarding screens
- No notifications
- No maps
- Focus: speed + minimal taps

---

## 2. Target Users

User 1: Rohan Mehta (24, Business Analyst)
- Needs food in under 5 minutes
- Hates waiting

User 2: Aditi Sharma (20, Student)
- Wants high-protein meals under ₹200
- Needs clear nutrition

User 3: Kunal Verma (27, Startup employee)
- Wants to improve eating habits

---

## 3. Core Features

Feature 1: Pre-Order & QR Pickup
- Select item → Reserve → Get QR → Scan at machine
- Reservation expires in 10 minutes
- Single item only

Feature 2: Smart Filters
- High Protein
- Low Calorie (<500 kcal)
- Vegan
- Toggle-based, real-time

Feature 3: Weekly Health Score
- Tracks calories, protein
- Outputs grade (A–D)
- Shows simple chart + suggestion

---

## 4. Screens

Screen 1: Home
- Filters
- Item list (image, price, calories, tags)

Screen 2: Item Detail
- Image
- Nutrition
- Reserve button

Screen 3: QR Screen
- QR code
- Countdown timer

Screen 4: Health Dashboard
- Weekly score
- Chart
- Stats

Screen 5: Onboarding (2 screens)
- Intro
- Start CTA

---

## 5. Design System

Colors:
- Black #000000
- White #FFFFFF
- Green #22C55E

Style:
- Minimal
- No gradients
- Clean typography

---

## 6. Engineering

Code Quality:
- Modular
- Clean naming

Security:
- Time-bound QR
- Auth APIs

Efficiency:
- Load <1.5s
- Use caching

Testing:
- Filter logic
- Reservation flow

Accessibility:
- Font ≥14px
- High contrast

Google Services:
- Firebase
- Analytics

---

## 7. Do NOT Build

- No login/signup
- No payments
- No notifications
- No cart
- No reviews

---

## 8. Success Criteria

- Order in <10s
- Max 3 taps
- Clear UX
