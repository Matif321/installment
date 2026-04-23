const express = require('express');
const mongoose = require('mongoose');
const cors = require('cors');
const jwt = require('jsonwebtoken');
require('dotenv').config();

const User = require('./models/User');
const Customer = require('./models/Customer');
const Payment = require('./models/Payment');
const { protect } = require('./middleware/auth');

const app = express();
app.use(express.json());
app.use(cors());

// =======================
// AUTH ROUTES
// =======================

const generateToken = (id) => {
  return jwt.sign({ id }, process.env.JWT_SECRET || 'fallback_secret', { expiresIn: '30d' });
};

app.post('/api/auth/signup', async (req, res) => {
  try {
    const { name, email, password, phone } = req.body;
    const userExists = await User.findOne({ email });
    if (userExists) return res.status(400).json({ message: 'User already exists' });

    const user = await User.create({ name, email, password, phone });
    if (user) {
      res.status(201).json({
        _id: user.id, name: user.name, email: user.email, token: generateToken(user._id)
      });
    } else {
      res.status(400).json({ message: 'Invalid user data' });
    }
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

app.post('/api/auth/login', async (req, res) => {
  try {
    const { email, password } = req.body;
    const user = await User.findOne({ email });
    if (user && (await user.matchPassword(password))) {
      res.json({
        _id: user.id, name: user.name, email: user.email, token: generateToken(user._id)
      });
    } else {
      res.status(401).json({ message: 'Invalid email or password' });
    }
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// =======================
// CUSTOMER ROUTES
// =======================

// Add new customer
app.post('/api/customers', protect, async (req, res) => {
  try {
    const { name, fatherName, cnic, phone, productName, totalAmount, downPayment, interestPercentage } = req.body;

    // Initial Math Calculation
    let remainingAmount = totalAmount - downPayment;
    let interest = remainingAmount * (interestPercentage / 100);
    remainingAmount += interest; // Append flat initial interest rate onto balance

    const customer = await Customer.create({
      userId: req.user.id, // from protect middleware
      name, fatherName, cnic, phone, productName, totalAmount, downPayment, remainingAmount, interestPercentage
    });
    res.status(201).json(customer);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// Get all customers for logged in user
app.get('/api/customers', protect, async (req, res) => {
  try {
    const customers = await Customer.find({ userId: req.user.id }).sort({ createdAt: -1 });
    res.json(customers);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// =======================
// PAYMENT ROUTES
// =======================

app.post('/api/payments', protect, async (req, res) => {
  try {
    const { customerId, amount } = req.body;

    const customer = await Customer.findOne({ _id: customerId, userId: req.user.id });
    if (!customer) return res.status(404).json({ message: 'Customer not found' });

    // Mathematical deduction
    let newRemaining = customer.remainingAmount - amount;
    if (newRemaining < 0) newRemaining = 0;

    // Create payment entry
    const payment = await Payment.create({
      customerId: customer._id,
      amount,
      remainingAfterPayment: newRemaining
    });

    // Update the customer record physically
    customer.remainingAmount = newRemaining;
    await customer.save();

    res.status(201).json({ payment, customer });
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// Get payments for a specific customer
app.get('/api/payments/:customerId', protect, async (req, res) => {
  try {
    const payments = await Payment.find({ customerId: req.params.customerId }).sort({ date: -1 });
    res.json(payments);
  } catch (err) {
    res.status(500).json({ message: err.message });
  }
});

// Server Listen Protocol
const PORT = process.env.PORT || 5000;
const MONGO_URI = process.env.MONGO_URI || 'mongodb://localhost:27017/installment_db';

mongoose.connect(MONGO_URI)
  .then(() => {
    console.log('Connected to MongoDB');
    app.listen(PORT, '0.0.0.0', () => console.log(`Server running on port ${PORT}`));
  })
  .catch(err => {
    console.error('MongoDB connection error:', err.message);
    process.exit(1);
  });
