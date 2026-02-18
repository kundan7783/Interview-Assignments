import 'package:flutter/material.dart';
import 'package:interview_assigements/screens/payment_success_screen.dart';
import 'package:provider/provider.dart';

import '../providers/voucher_provider.dart';

class VoucherScreen extends StatefulWidget {
  const VoucherScreen({super.key});

  @override
  State<VoucherScreen> createState() => _VoucherScreenState();
}

class _VoucherScreenState extends State<VoucherScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<VoucherProvider>().loadVoucher());
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<VoucherProvider>();

    if (provider.isLoading || provider.voucher == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: const Color(0xffF5F5F7),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: const Row(
                              children: [
                                Icon(Icons.share, size: 14),
                                SizedBox(width: 6),
                                Text(
                                  "REFER & EARN ₹500",
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: const Icon(Icons.close, size: 18),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      Container(
                        height: 140,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.grey.shade300),
                          image: const DecorationImage(
                            image: NetworkImage(
                              "https://www.gyftr.com/_next/image?url=https%3A%2F%2Fcdn2.gyftr.com%2Fgyftrweb%2Fbrands%2F143.png&w=384&q=75",
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      const Text(
                        "W",
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),

                      const SizedBox(height: 16),

                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Enter your desired / bill amount",
                              style: TextStyle(
                                fontSize: 13,
                                color: Color(0xff7C5CFF),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const Text("₹ "),
                                Expanded(
                                  child: TextField(
                                    keyboardType: TextInputType.number,
                                    decoration: const InputDecoration(
                                      border: InputBorder.none,
                                      isDense: true,
                                    ),
                                    onChanged: (val) => provider.updateAmount(
                                      double.tryParse(val) ?? 0,
                                    ),
                                  ),
                                ),
                                Text(
                                  "Max: ₹${provider.voucher!.maxAmount}",
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 16,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xffE6F4EC),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              children: [
                                const Text(
                                  "YOU PAY",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.black54,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "₹${provider.youPay.toStringAsFixed(2)}",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.green,
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              height: 35,
                              width: 1,
                              color: Colors.green.shade200,
                            ),
                            Column(
                              children: [
                                const Text(
                                  "SAVINGS",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.black54,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "₹${provider.savings.toStringAsFixed(2)}",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      Row(
                        children: [
                          _paymentBox(provider, "UPI"),
                          const SizedBox(width: 8),
                          _paymentBox(provider, "CARD"),
                          const SizedBox(width: 8),
                          _quantityBox(provider),
                        ],
                      ),

                      const SizedBox(height: 24),

                      const Text(
                        "HOW TO REDEEM",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),

                      const SizedBox(height: 8),

                      ...provider.voucher!.redeemSteps.asMap().entries.map(
                        (e) => Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Text(
                            "${e.key + 1}. ${e.value}",
                            style: const TextStyle(fontSize: 13),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            /// GRADIENT PAY BUTTON
            Container(
              margin: const EdgeInsets.all(16),
              height: 55,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                gradient: const LinearGradient(
                  colors: [Color(0xff6A5CFF), Color(0xff8E5CFF)],
                ),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(30),
                onTap: provider.isPayEnabled
                    ? () {

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => PaymentSuccessScreen(
                              paidAmount: provider.youPay,
                            ),
                          ),
                        );
                      }
                    : null,
                child: Center(
                  child: Text(
                    "Pay ₹${provider.youPay.toStringAsFixed(2)} ✨",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _paymentBox(VoucherProvider provider, String method) {
    bool selected = provider.selectedMethod == method;

    double discount = provider.voucher!.discounts
        .firstWhere((e) => e.method == method)
        .percent
        .toDouble();

    return Expanded(
      child: GestureDetector(
        onTap: () => provider.changeMethod(method),
        child: Container(
          height: 65,
          decoration: BoxDecoration(
            color: selected ? const Color(0xffF2EDFF) : Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected ? const Color(0xff7C5CFF) : Colors.grey.shade300,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(method, style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(
                "$discount% OFF",
                style: TextStyle(
                  fontSize: 12,
                  color: selected ? const Color(0xff7C5CFF) : Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _quantityBox(VoucherProvider provider) {
    return Expanded(
      child: Container(
        height: 65,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            GestureDetector(
              onTap: provider.decrementQty,
              child: const Icon(Icons.remove),
            ),
            Text(provider.quantity.toString().padLeft(2, '0')),
            GestureDetector(
              onTap: provider.incrementQty,
              child: const Icon(Icons.add),
            ),
          ],
        ),
      ),
    );
  }
}
