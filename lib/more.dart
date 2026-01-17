import 'package:flutter/material.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Main Menu",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    "Edit Menu",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.green,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              GridView.count(
                shrinkWrap: true,
                crossAxisCount: 4,
                mainAxisSpacing: 24,
                crossAxisSpacing: 12,
                physics: const NeverScrollableScrollPhysics(),
                children: const [
                  MenuItem(icon: Icons.swap_horiz, label: "Transfer"),
                  MenuItem(icon: Icons.account_balance_wallet, label: "Top Up"),
                  MenuItem(icon: Icons.payments_outlined, label: "Withdraw"),
                  MenuItem(icon: Icons.request_page_outlined, label: "Request"),

                  MenuItem(icon: Icons.phone_android, label: "Mobile Data"),
                  MenuItem(icon: Icons.flash_on, label: "Electricity"),
                  MenuItem(icon: Icons.confirmation_number, label: "Online Ticket"),
                  MenuItem(icon: Icons.school, label: "Education"),

                  MenuItem(icon: Icons.health_and_safety, label: "Insurance"),
                  MenuItem(icon: Icons.trending_up, label: "Invest"),
                  MenuItem(icon: Icons.wifi, label: "Internet & TV Cable"),
                  MenuItem(icon: Icons.sports_esports, label: "Games Voucher"),

                  MenuItem(icon: Icons.attach_money, label: "E-Money"),
                  MenuItem(icon: Icons.water_drop, label: "Water"),
                  MenuItem(icon: Icons.shopping_bag, label: "E-Commerce"),
                  MenuItem(icon: Icons.wifi_tethering, label: "Streaming"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap; 

  const MenuItem({super.key, required this.icon, required this.label, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector( 
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: const Color.fromARGB(255, 15, 53, 83),
            size: 28,
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}