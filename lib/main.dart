import 'package:flutter/material.dart';

void main() {
  runApp(const CryptoKingApp());
}

class CryptoKingApp extends StatelessWidget {
  const CryptoKingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Crypto King Pro',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.amber,
        scaffoldBackgroundColor: const Color(0xFF0A0A0A),
      ),
      home: const CryptoHomePage(),
    );
  }
}

class CryptoHomePage extends StatefulWidget {
  const CryptoHomePage({super.key});

  @override
  State<CryptoHomePage> createState() => _CryptoHomePageState();
}

class _CryptoHomePageState extends State<CryptoHomePage> {
  double balance = 10000.0;
  double btcPrice = 65000.0;
  double btcHoldings = 0.0;

  void buyBTC() {
    setState(() {
      if (balance >= btcPrice) {
        balance -= btcPrice;
        btcHoldings += 1;
      }
    });
  }

  void sellBTC() {
    setState(() {
      if (btcHoldings >= 1) {
        balance += btcPrice;
        btcHoldings -= 1;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('👑 Crypto King Pro'),
        backgroundColor: Colors.black,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.amber.withOpacity(0.1),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.amber),
              ),
              child: Column(
                children: [
                  const Text('TOTAL BALANCE', style: TextStyle(color: Colors.grey)),
                  const SizedBox(height: 10),
                  Text('\$${balance.toStringAsFixed(2)}', 
                    style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.amber)),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    const Text('BTC PRICE', style: TextStyle(color: Colors.grey)),
                    Text('\$${btcPrice.toStringAsFixed(0)}', 
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  ],
                ),
                Column(
                  children: [
                    const Text('BTC HOLDINGS', style: TextStyle(color: Colors.grey)),
                    Text('${btcHoldings.toStringAsFixed(2)} BTC', 
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 50),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: buyBTC,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.all(20),
                    ),
                    child: const Text('BUY BTC', style: TextStyle(fontSize: 18)),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: ElevatedButton(
                    onPressed: sellBTC,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      padding: const EdgeInsets.all(20),
                    ),
                    child: const Text('SELL BTC', style: TextStyle(fontSize: 18)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
