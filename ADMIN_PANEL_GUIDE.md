# 🚌 Bus Booking Admin Panel - Implementation Guide

## ✅ WHAT'S NEW

The Admin Panel has been successfully integrated into your Bus Booking Web Application. Here's what was added:

---

## 📁 NEW FILES CREATED

### **Frontend Components**

#### 1. **AdminDashboard.jsx** (NEW)
**Location:** `frontend/src/pages/AdminDashboard.jsx`

Features:
- Main admin dashboard with tabbed interface
- Dashboard tab with platform analytics:
  - Total buses count
  - Total bookings count
  - Confirmed bookings count
  - Total revenue (₹)
  - Additional metrics (avg price, booking rate, active routes)
- Bus Management tab
- Add Bus tab
- All Bookings view with search/filter
- Real-time stats updates

```jsx
// Main tabs: Dashboard | Manage Buses | Add Bus | All Bookings
```

#### 2. **AddBusForm.jsx** (NEW)
**Location:** `frontend/src/components/AddBusForm.jsx`

Features:
- Form to add new buses
- Fields:
  - Bus Name
  - Bus Number (unique)
  - Source & Destination
  - Departure & Arrival Time (datetime-local)
  - Price (₹)
  - Total Seats (1-80)
  - Amenities (comma-separated)
- Real-time amenities display
- Validation & error handling
- Success/error messages
- Auto-refresh buses after adding

#### 3. **ManageBuses.jsx** (NEW)
**Location:** `frontend/src/components/ManageBuses.jsx`

Features:
- List all buses in the system
- For each bus, displays:
  - Bus name & number
  - Route (Source → Destination)
  - Price
  - Seats booked/total
  - Amenities
  - Departure time
  - Seat availability progress bar
- Edit bus details (name, source, destination, price, seats)
- Delete bus with confirmation dialog
- Real-time updates
- Inline editing mode

---

## 📝 MODIFIED FILES

### **Frontend Changes**

#### 1. **App.jsx** (MODIFIED)
Changes:
- Replaced `Admin` import with `AdminDashboard`
- Updated route to use new AdminDashboard component
- AdminRoute protection already in place

```jsx
import AdminDashboard from './pages/AdminDashboard';
// ...
<Route path="/admin" element={<AdminRoute><AdminDashboard /></AdminRoute>} />
```

#### 2. **Login.jsx** (MODIFIED)
Changes:
- Added auto-redirect based on user role
- Admin users → `/admin` dashboard
- Regular users → `/dashboard`
- Added `useEffect` to handle role-based routing

```jsx
// After login, checks user.role and redirects accordingly
if (user.role === 'admin') navigate('/admin');
else navigate('/dashboard');
```

#### 3. **Navbar.jsx** (NO CHANGES NEEDED)
✓ Already has admin link support
✓ Shows "Admin" button for admin users
✓ Hidden for regular users

---

## ⚙️ BACKEND (Already Configured)

### Existing Routes
✅ `POST /api/buses` - Create bus (Admin)
✅ `GET /api/buses/search` - Search buses (Public)
✅ `GET /api/buses/:id` - Get bus details (Public)
✅ `GET /api/buses/:id/seats` - Get available seats (Public)
✅ `PUT /api/buses/:id` - Update bus (Admin)
✅ `DELETE /api/buses/:id` - Delete bus (Admin)
✅ `GET /api/bookings` - Get all bookings (Admin)

### Middleware
✅ `auth.js` - Verify JWT token
✅ `admin.js` - Check if user is admin

### Models
✅ `User.js` - Has `role` field (admin/user)
✅ `Bus.js` - Full CRUD ready
✅ `Booking.js` - Populated with user & bus data

---

## 🔐 AUTHENTICATION

### Login Flow
1. User enters email & password
2. Backend validates & returns JWT token + role
3. Frontend stores token in localStorage
4. AuthContext loads user data (including role)
5. Based on role:
   - Admin → redirected to `/admin`
   - User → redirected to `/dashboard`

### Test Credentials
```
📌 Admin Account
Email: admin@busapp.com
Password: admin123

📌 Regular User Account
Email: user@busapp.com
Password: user123
```

---

## 🚀 HOW TO USE

### 1. **Start MongoDB**
```bash
# Option A: Local MongoDB
mongod

# Option B: MongoDB Atlas (Cloud)
# Update MONGO_URI in backend/.env
MONGO_URI=mongodb+srv://username:password@cluster.mongodb.net/bus-booking
```

### 2. **Populate Database**
```bash
cd backend
node seed.js
```

Output:
```
✅ Connected to MongoDB
🗑️ Cleared existing buses
🗑️ Cleared existing users
✅ Inserted 8 buses
✅ Admin user created: admin@busapp.com / admin123
✅ Regular user created: user@busapp.com / user123
```

### 3. **Start Applications**
```bash
# Terminal 1 - Backend
cd backend
npm run dev

# Terminal 2 - Frontend
cd frontend
npm run dev

# Terminal 3 - Mobile (optional)
cd myProfile
npm start
```

### 4. **Access Admin Panel**

**Step 1:** Go to `http://localhost:3000`

**Step 2:** Click "Login"

**Step 3:** Enter admin credentials:
```
Email: admin@busapp.com
Password: admin123
```

**Step 4:** You'll be redirected to `/admin` dashboard

---

## 📊 ADMIN DASHBOARD FEATURES

### Dashboard Tab
- View all statistics:
  - 🚌 Total Buses
  - 📋 Total Bookings
  - ✅ Confirmed Bookings
  - 💰 Total Revenue

### Manage Buses Tab
- See all buses in system
- Click "✎ Edit" to modify:
  - Bus name
  - Source/Destination
  - Price
  - Total seats
- Click "🗑 Delete" to remove bus
- View seat availability progress

### Add Bus Tab
- Fill form with bus details:
  - Bus Name *
  - Bus Number * (must be unique)
  - Source *
  - Destination *
  - Departure Time *
  - Arrival Time *
  - Price * (₹)
  - Total Seats (default: 40)
  - Amenities (AC, WiFi, USB Charging, etc.)
- Submit to add bus
- Success message displayed
- Bus appears in manage/search immediately

### All Bookings Tab
- View all bookings across platform:
  - User name & email
  - Bus name & route
  - Seats booked
  - Total price
  - Booking status (Confirmed/Pending/Cancelled)
  - Booking date

---

## 🧪 TESTING THE SYSTEM

### Test 1: Admin Login
1. Go to Login page
2. Enter: `admin@busapp.com` / `admin123`
3. ✅ Should redirect to `/admin` dashboard

### Test 2: User Login
1. Go to Login page
2. Enter: `user@busapp.com` / `user123`
3. ✅ Should redirect to `/dashboard`

### Test 3: Add Bus
1. Login as admin
2. Go to "Add Bus" tab
3. Fill form:
   - Bus Name: "Test Bus"
   - Bus Number: "TEST-001"
   - Source: "TestCity"
   - Destination: "OtherCity"
   - Time: Any future date/time
   - Price: 500
4. Click "Add Bus"
5. ✅ Success message
6. ✅ Bus appears in "Manage Buses"

### Test 4: Search Bus (Public)
1. Go to Home or Search page
2. Enter same route (TestCity → OtherCity)
3. ✅ Bus appears in results

### Test 5: Make Booking
1. Login as regular user
2. Search & book a bus
3. Check admin dashboard → All Bookings
4. ✅ Booking appears with user details

### Test 6: Access Control
1. Try accessing `/admin` as regular user
2. ✅ Should redirect to home page
3. Try accessing `/dashboard` as admin
4. ✅ Should be allowed

---

## 📱 API ENDPOINTS (Reference)

### Admin Only
```
POST   /api/buses
PUT    /api/buses/:id
DELETE /api/buses/:id
GET    /api/bookings
```

### Public/User
```
GET  /api/buses/search
GET  /api/buses/:id
GET  /api/buses/:id/seats
POST /api/bookings
GET  /api/bookings/user
```

---

## 🛠️ TECH STACK

**Frontend:**
- React 18.2.0
- React Router v6
- Axios
- Tailwind CSS
- Vite

**Backend:**
- Node.js + Express
- MongoDB + Mongoose
- JWT Authentication
- bcryptjs (password hashing)

**Database:**
- MongoDB (local or Atlas)
- Collections:
  - Users (with role field)
  - Buses (with seat management)
  - Bookings (with user/bus refs)

---

## ✨ KEY FEATURES IMPLEMENTED

✅ Role-based access control
✅ Secure admin authorization
✅ Add/Edit/Delete buses
✅ View all bookings with details
✅ Real-time statistics
✅ Seat availability tracking
✅ Responsive UI (mobile-friendly)
✅ Error handling & validation
✅ Success/error messages
✅ MongoDB population for data joins
✅ Atomic seat booking operations
✅ User-friendly dashboard

---

## 🐛 TROUBLESHOOTING

### Issue: Admin can't add bus
- ✅ Confirm JWT token in localStorage
- ✅ Confirm user.role === 'admin'
- ✅ Backend running on port 5000
- ✅ Proxy correctly configured

### Issue: Bookings not showing
- ✅ Check MongoDB connection
- ✅ Run seed.js to populate data
- ✅ Verify booking route has admin middleware

### Issue: Can't login as admin
- ✅ Run seed.js first
- ✅ Try email: admin@busapp.com, password: admin123
- ✅ Check backend logs for errors

### Issue: Bus not appearing in search
- ✅ Confirm bus was added successfully
- ✅ Check bus route matches search query
- ✅ Ensure bus departure date is in future

---

## 📦 FILE STRUCTURE

```
frontend/
├── src/
│   ├── pages/
│   │   ├── AdminDashboard.jsx (NEW)
│   │   ├── App.jsx (MODIFIED)
│   │   ├── Login.jsx (MODIFIED)
│   │   └── ...
│   ├── components/
│   │   ├── AddBusForm.jsx (NEW)
│   │   ├── ManageBuses.jsx (NEW)
│   │   ├── Navbar.jsx (unchanged)
│   │   └── ...
│   └── context/
│       └── AuthContext.jsx (uses role)

backend/
├── routes/
│   ├── buses.js ✅ (already has admin protection)
│   ├── bookings.js ✅ (already has admin protection)
│   └── ...
├── middleware/
│   ├── admin.js ✅ (already configured)
│   └── auth.js
├── models/
│   ├── User.js ✅ (has role field)
│   ├── Bus.js ✅ (CRUD ready)
│   └── Booking.js ✅ (with populate)
└── seed.js ✅ (creates admin user)
```

---

## ✅ INSTALLATION CHECKLIST

- [ ] Backend running (`npm run dev`)
- [ ] Frontend running (`npm run dev`)
- [ ] MongoDB running (local or Atlas)
- [ ] Seed script executed (`node seed.js`)
- [ ] Can login as admin@busapp.com
- [ ] Can access `/admin` dashboard
- [ ] Can add buses
- [ ] Can view all bookings
- [ ] Regular users redirected to `/dashboard`

---

## 🎉 YOU'RE ALL SET!

Your Bus Booking Admin Panel is ready to use. 

**Login at:** `http://localhost:3000`
**Admin Email:** `admin@busapp.com`
**Admin Password:** `admin123`

Happy managing! 🚌✨
