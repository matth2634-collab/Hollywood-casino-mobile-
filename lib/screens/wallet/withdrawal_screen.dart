import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../providers/wallet_provider.dart';
import '../../config/app_theme.dart';

class WithdrawalScreen extends StatefulWidget {
  const WithdrawalScreen({Key? key}) : super(key: key);

  @override
  State<WithdrawalScreen> createState() => _WithdrawalScreenState();
}

class _WithdrawalScreenState extends State<WithdrawalScreen> {
  late TextEditingController _amountController;
  String _selectedMethod = 'bank_account';
  final List<Map<String, dynamic>> _withdrawalMethods = [
    {'id': 'bank_account', 'name': 'Bank Account', 'icon': Icons.account_balance, 'time': '1-3 business days'},
    {'id': 'paypal', 'name': 'PayPal', 'icon': Icons.payment, 'time': 'Instant'},
    {'id': 'debit_card', 'name': 'Debit Card', 'icon': Icons.credit_card, 'time': '1-3 business days'},
  ];

  @override
  void initState() {
    super.initState();
    _amountController = TextEditingController();
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightBg,
      appBar: AppBar(
        title: const Text('Withdraw Funds'),
      ),
      body: Consumer<WalletProvider>(
        builder: (context, walletProvider, _) {
          final maxAmount = walletProvider.wallet?.balance ?? 0;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Available Balance
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Available Balance',
                          style: TextStyle(color: Colors.grey),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '\$${maxAmount.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 32),

                // Withdrawal Amount
                Text(
                  'Withdrawal Amount',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _amountController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    prefixText: '\$ ',
                    hintText: '0.00',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // Max Button
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () =>
                        _amountController.text = maxAmount.toStringAsFixed(0),
                    child: const Text('Max'),
                  ),
                ),

                const SizedBox(height: 32),

                // Withdrawal Methods
                Text(
                  'Withdrawal Method',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 16),
                Column(
                  children: _withdrawalMethods.map((method) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Card(
                        child: RadioListTile(
                          value: method['id'],
                          groupValue: _selectedMethod,
                          onChanged: (value) {
                            setState(() {
                              _selectedMethod = value!;
                            });
                          },
                          title: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(method['icon'],
                                      color: AppTheme.primary, size: 24),
                                  const SizedBox(width: 12),
                                  Text(method['name']),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                method['time'],
                                style: Theme.of(context).textTheme.labelSmall,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 32),

                // Withdrawal Fee Info
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.blue[200]!),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info, color: Colors.blue[700], size: 20),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'No withdrawal fees • Usually processed within 1-3 business days',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.blue[700],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                // Withdraw Button
                ElevatedButton(
                  onPressed: _amountController.text.isEmpty
                      ? null
                      : () {
                          final amount = double.tryParse(_amountController.text);
                          if (amount == null || amount > maxAmount) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Invalid amount'),
                              ),
                            );
                            return;
                          }

                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text('Confirm Withdrawal'),
                              content: Text(
                                'Withdraw \$${amount.toStringAsFixed(2)}?',
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text('Cancel'),
                                ),
                                ElevatedButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                    walletProvider.withdrawFunds(amount);
                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              'Withdrawal processing...',
                                            ),
                                          ),
                                        );
                                    Future.delayed(
                                      const Duration(seconds: 2),
                                      () {
                                        if (mounted) context.go('/wallet');
                                      },
                                    );
                                  },
                                  child: const Text('Confirm'),
                                ),
                              ],
                            ),
                          );
                        },
                  child: const Padding(
                    padding: EdgeInsets.all(14.0),
                    child: Text(
                      'Request Withdrawal',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
