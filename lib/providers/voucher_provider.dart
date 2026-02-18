import 'package:flutter/material.dart';
import '../models/voucher_model.dart';
import '../repository/voucher_repository.dart';

class VoucherProvider extends ChangeNotifier {
  final VoucherRepository repository;

  VoucherProvider(this.repository);

  VoucherModel? voucher;

  double amount = 0;
  int quantity = 1;
  String selectedMethod = "UPI";

  bool isLoading = false;

  Future<void> loadVoucher() async {
    isLoading = true;
    notifyListeners();

    voucher = await repository.fetchVoucher();

    isLoading = false;
    notifyListeners();
  }

  void updateAmount(double value) {
    amount = value;
    notifyListeners();
  }

  void changeMethod(String method) {
    selectedMethod = method;
    notifyListeners();
  }

  void incrementQty() {
    quantity++;
    notifyListeners();
  }

  void decrementQty() {
    if (quantity > 1) {
      quantity--;
      notifyListeners();
    }
  }
  void reset() {
    amount = 0;
    quantity = 1;
    selectedMethod = "UPI";
    notifyListeners();
  }

  double get discountPercent {
    if (voucher == null) return 0;
    return voucher!.discounts.firstWhere((e) => e.method == selectedMethod).percent.toDouble();
  }
  double get discountAmount => amount * discountPercent / 100;

  double get youPay => (amount - discountAmount) * quantity;

  double get savings => discountAmount * quantity;

  bool get isValidAmount {
    if (voucher == null) return false;

    return amount >= voucher!.minAmount && amount <= voucher!.maxAmount;
  }

  bool get isPayEnabled {
    if (voucher == null) return false;
    return !voucher!.disablePurchase && isValidAmount;
  }
}