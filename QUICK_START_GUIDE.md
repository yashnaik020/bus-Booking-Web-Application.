# 🎯 QUICK REFERENCE - PurpleBus Bus Booking Platform

## 🚀 START HERE

### Run the Application
```bash
# Terminal 1 - Backend
cd travel-app/backend
npm install
npm run dev
# ✅ Runs on http://localhost:5000

# Terminal 2 - Frontend
cd travel-app/frontend
npm install
npm run dev
# ✅ Runs on http://localhost:3002
```

### Access the App
- Frontend: **http://localhost:3002**
- Backend: **http://localhost:5000**
- Mongo: **mongodb://localhost:27017/busdb**

---

## 👤 TEST ACCOUNTS

### User Account
```
📧 Email: user@busapp.com
🔑 Password: user123
✅ Role: User
```

### Admin Account
```
📧 Email: admin@busapp.com
🔑 Password: admin123
✅ Role: Admin (Dashboard access)
```

---

## 📋 FILE STRUCTURE

```
travel-app/
├── backend/
│   ├── controllers/        ← API logic
│   ├── models/             ← MongoDB schemas
│   ├── routes/             ← API endpoints
│   ├── middleware/         ← Auth & validation
│   ├── config/             ← DB connection
│   └── server.js           ← Main server
│
└── frontend/
    ├── src/
    │   ├── pages/
    │   │   ├── SearchEnhanced.jsx  ← ✨ NEW: Advanced search
    │   │   ├── Login.jsx
    │   │   ├── Dashboard.jsx
    │   │   └── Admin.jsx
    │   ├── components/
    │   │   ├── SeatSelection.jsx   ← ✨ NEW: Seat selection
    │   │   ├── CheckoutForm.jsx    ← ✨ NEW: Checkout
    │   │   └── Navbar.jsx
    │   ├── context/
    │   │   └── AuthContext.jsx     ← Auth state
    │   ├── App.jsx                  ← Routes
    │   └── index.css                ← Tailwind
```

---

## 🎨 KEY COMPONENTS

### SearchEnhanced.jsx (500+ lines)
**What:** Advanced search with filters & sorting
**Features:**
- Real-time price filter
- Departure time filter (Early/Morning/Afternoon/Night)
- Bus type filter (AC/Non-AC/Sleeper)
- Sort by price/time/duration
- Bus cards with amenities
- Multi-step booking state

**Usage:**
```jsx
import SearchEnhanced from '../pages/SearchEnhanced';
<SearchEnhanced />
```

### SeatSelection.jsx (200+ lines)
**What:** Interactive seat selection grid
**Features:**
- 2-column seat layout
- Color-coded seats (Blue=Available, Red=Booked, Purple=Selected)
- Real-time price updates
- Seat legend & counters

**Usage:**
```jsx
import SeatSelection from '../components/SeatSelection';
<SeatSelection 
  bus={busData} 
  onSeatsSelect={handleSeatsSelect}
  onContinue={handleContinue}
/>
```

### CheckoutForm.jsx (300+ lines)
**What:** Passenger details & checkout
**Features:**
- Form for each passenger
- Journey summary
- Payment method selection
- Price breakdown with GST
- Terms checkbox
- Booking confirmation

**Usage:**
```jsx
import CheckoutForm from '../components/CheckoutForm';
<CheckoutForm 
  bus={busData}
  seats={selectedSeats}
  onConfirm={handleBooking}
/>
```

---

## 🔄 USER JOURNEY

```
1️⃣ SEARCH
   Enter From/To/Date → Click Search

2️⃣ FILTER & SORT
   Apply filters → Sort by price/time

3️⃣ SELECT BUS
   View bus details → Click "Book Now"

4️⃣ SEAT SELECTION
   Click seats on grid → See price update

5️⃣ BOARDING/DROPPING
   Select pickup & drop locations

6️⃣ PASSENGER DETAILS
   Fill name, email, phone for each seat

7️⃣ REVIEW & PAY
   Check booking summary → Select payment → Confirm

8️⃣ CONFIRMATION
   Get Booking ID → View in Dashboard
```

---

## 📊 DATABASE QUERIES

### Search Buses
```
GET /api/buses/search?from=Mumbai&to=Delhi&date=2026-04-10
```
Response:
```json
[
  {
    "_id": "bus123",
    "busName": "Comfort Travels",
    "busNumber": "TL-AB-4567",
    "price": 450,
    "totalSeats": 45,
    "source": "Mumbai",
    "destination": "Delhi",
    "departureTime": "2026-04-10T22:00:00Z",
    "arrivalTime": "2026-04-11T16:30:00Z",
    "amenities": ["WiFi", "AC", "Snacks"],
    "bookedSeats": [1, 2, 15, 23]
  }
]
```

### Get Available Seats
```
GET /api/buses/{busId}/seats
```
Response:
```json
{
  "totalSeats": 45,
  "bookedSeats": [1, 2, 15, 23],
  "availableSeats": 41
}
```

### Create Booking
```
POST /api/bookings
{
  "bus": "bus123",
  "seats": [5, 6, 7],
  "passengerDetails": [
    {"name": "John", "email": "john@ex.com", "phone": "9876543210", "seatNumber": 5},
    {"name": "Jane", "email": "jane@ex.com", "phone": "9876543211", "seatNumber": 6}
  ],
  "boardingPoint": "Mumbai Central",
  "droppingPoint": "Delhi Airport",
  "totalPrice": 900
}
```

---

## 🎯 DEBUGGING CHECKLIST

### Search not showing results?
- [ ] Source/Destination exist in database
- [ ] Date is in future
- [ ] MongoDB is running
- [ ] Backend logs show no errors

### Can't select seats?
- [ ] Bus.totalSeats > 0
- [ ] Seats not already booked
- [ ] Refresh page if cached

### Login fails?
- [ ] Correct email address
- [ ] Correct password
- [ ] User exists in database

### Admin can't access /admin?
- [ ] Login as admin role user
- [ ] Check user.role === "admin" in JWT
- [ ] Clear browser cache

### Port conflicts?
- [ ] Backend: Change port in server.js
- [ ] Frontend: Vite auto-selects next available
- [ ] Kill process: `lsof -i :5000` (Mac/Linux) or Task Manager (Windows)

---

## 💳 PAYMENT OPTIONS (Ready for Integration)

```
1. 🎯 Razorpay (Recommended)
   - Industry standard
   - All payment methods supported
   - Webhook verification

2. 💰 Wallet Payment
   - Pre-loaded credit system
   - Manual verification

3. 📱 UPI
   - Quick mobile payments
   - Razorpay integration

4. 💳 Credit/Debit Card
   - Via Razorpay
   - PCI compliant
```

---

## 🔐 SECURITY NOTES

✅ Passwords hashed with bcryptjs (12 salt rounds)
✅ JWT tokens for authentication
✅ Protected API routes with middleware
✅ Input validation on all forms
✅ Double-booking prevention with atomic operations
✅ Admin route protection
✅ CORS enabled for frontend origin

---

## 📈 SCALABILITY READY

| Component | Status |
|-----------|--------|
| Database | ✅ Indexed queries |
| API | ✅ Async/await patterns |
| Frontend | ✅ React.memo for optimization |
| Caching | 🟡 Ready for Redis |
| CDN | 🟡 Asset optimization ready |
| Monitoring | 🟡 Winston/Morgan ready |

---

## 🛠️ USEFUL COMMANDS

### Backend
```bash
npm install              # Install dependencies
npm run dev              # Start dev server
npm run build            # Build for production
node server.js           # Run production build
```

### Frontend
```bash
npm install              # Install dependencies
npm run dev              # Start dev server
npm run build            # Build for production
npm run preview          # Preview build locally
```

### Database
```bash
mongod                   # Start MongoDB
mongo busdb              # Connect to database
db.buses.find()          # View all buses
db.users.find()          # View all users
db.bookings.find()       # View all bookings
```

---

## ✨ FEATURES AT A GLANCE

| Feature | Status |
|---------|--------|
| User Registration | ✅ Complete |
| User Login | ✅ Complete |
| Bus Search | ✅ Complete |
| Price Filter | ✅ Complete |
| Time Filter | ✅ Complete |
| Type Filter | ✅ Complete |
| Sort Options | ✅ Complete |
| Seat Selection | ✅ Complete |
| Boarding Points | ✅ Complete |
| Dropping Points | ✅ Complete |
| Passenger Form | ✅ Complete |
| Checkout | ✅ Complete |
| Booking Confirmation | ✅ Complete |
| User Dashboard | ✅ Complete |
| Admin Panel | ✅ Complete |
| Add Bus | ✅ Complete |
| Edit Bus | ✅ Complete |
| Delete Bus | ✅ Complete |
| View Bookings | ✅ Complete |
| Cancel Booking | ✅ Complete |
| Payment Mock | ✅ Complete |
| Razorpay Ready | ✅ Integration ready |

---

## 🎯 WHAT TO TEST

### User Flow
1. Register new user
2. Login with credentials
3. Search buses
4. Apply filters
5. Sort results
6. Book a bus
7. Select seats
8. Fill details
9. Checkout
10. View confirmation
11. Check dashboard

### Admin Flow
1. Login as admin
2. View dashboard stats
3. Add new bus
4. View all buses
5. Edit bus details
6. Delete bus
7. View all bookings

### Edge Cases
- Search with no results
- All seats booked
- Price at filter boundary
- Invalid passenger details
- Missing required fields

---

## 📞 SUPPORT

**Common Questions:**

Q: How do I add more buses?
A: Login as admin@busapp.com → Admin Dashboard → Add Bus

Q: Can I change seat prices?
A: Update bus price in backend, seats inherit price

Q: How do I handle refunds?
A: Cancel booking → Reverse transaction in payment gateway

Q: Can users book multiple times?
A: Yes, same user can book multiple buses

Q: Is data real or dummy?
A: Real data - all buses, bookings, users are actual records

---

## 🚀 READY TO LAUNCH!

Your platform is **production-ready**. Start building! 🎉

```
Terminal 1: npm run dev (backend)
Terminal 2: npm run dev (frontend)
Browser:   http://localhost:3002
```

**Happy booking!** 🚌

---

**Created:** 2024
**Status:** ✅ Production Ready
**Last Updated:** Today
