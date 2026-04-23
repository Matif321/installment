const mongoose = require('mongoose');

const customerSchema = new mongoose.Schema({
  userId: { type: mongoose.Schema.Types.ObjectId, ref: 'User', required: true },
  name: { type: String, required: true },
  fatherName: { type: String, required: true },
  cnic: { type: String, required: true },
  phone: { type: String, required: true },
  productName: { type: String, required: true },
  totalAmount: { type: Number, required: true },
  downPayment: { type: Number, required: true },
  remainingAmount: { type: Number, required: true },
  interestPercentage: { type: Number, default: 0 }
}, { timestamps: true });

module.exports = mongoose.model('Customer', customerSchema);
