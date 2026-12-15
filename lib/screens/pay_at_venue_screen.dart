import 'package:flutter/material.dart';
import 'notifications_screen.dart';

class PayAtVenueScreen extends StatefulWidget {
  final VoidCallback? onBack;

  const PayAtVenueScreen({super.key, this.onBack});

  @override
  State<PayAtVenueScreen> createState() => _PayAtVenueScreenState();
}

class _PayAtVenueScreenState extends State<PayAtVenueScreen> {
  String _selectedPaymentMethod = 'كارت';

  final List<String> _paymentMethods = ['كارت', 'محفظة', 'أخرى (أم كاش)'];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F9F4),
        body: Column(
          children: [
            // Top Green Gradient Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: 48, bottom: 20, right: 16, left: 16),
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF3B5616),
                    Color(0xFF587E23),
                  ],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          if (widget.onBack != null) {
                            widget.onBack!();
                          } else if (Navigator.of(context).canPop()) {
                            Navigator.of(context).pop();
                          }
                        },
                        child: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
                      ),
                      const SizedBox(width: 8),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'الدفع',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white70,
                            ),
                          ),
                          Text(
                            'إنت في الملعب',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'ادفع حصتك من التطبيق',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white90,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Amount Breakdown Card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 8,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        children: const [
                          Text(
                            'ملعب بادل 2 - جرين كلوب',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1E1E1E),
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'الإجمالي 260 جنيه | 4 لاعبين',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF6E7C66),
                            ),
                          ),
                          SizedBox(height: 16),
                          Text(
                            '65 جنيه',
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w900,
                              color: Color(0xFFCC4E1B),
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'حصتك التقسيم والمبلغ المتبقي',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFF6E7C66),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    const Text(
                      'طريقة الدفع (المزود لم يحدد)',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E1E1E),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Payment Method Options
                    ..._paymentMethods.map((method) {
                      final isSelected = method == _selectedPaymentMethod;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedPaymentMethod = method;
                          });
                        },
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          decoration: BoxDecoration(
                            color: isSelected ? const Color(0xFFE9F0D8) : Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isSelected ? const Color(0xFF587E23) : const Color(0xFFE2E8D8),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                method,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                                  color: isSelected ? const Color(0xFF3B5616) : const Color(0xFF1E1E1E),
                                ),
                              ),
                              Radio<String>(
                                value: method,
                                groupValue: _selectedPaymentMethod,
                                activeColor: const Color(0xFF587E23),
                                onChanged: (value) {
                                  if (value != null) {
                                    setState(() {
                                      _selectedPaymentMethod = value;
                                    });
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    }),

                    const Spacer(),

                    // Pay Button
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => const NotificationsScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFCC4E1B),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          'ادفع 65 جنيه',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
