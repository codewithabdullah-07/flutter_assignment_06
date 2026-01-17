
import 'package:easecash/more.dart';
import 'package:easecash/transfer.dart';
import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  showBottom(context) async {
    await showModalBottomSheet<void>(
      isScrollControlled: true,
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Container(
          decoration: const BoxDecoration(
            color: Color.fromARGB(255, 207, 206, 206),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text("Main Menu", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                    Text("Edit Menu", style: TextStyle(fontSize: 14, color: Colors.green, fontWeight: FontWeight.w500)),
                  ],
                ),
                const SizedBox(height: 10),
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
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    const Color themeColor = Color.fromARGB(255, 15, 53, 83);

    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        backgroundColor: themeColor,
        selectedItemColor: const Color.fromARGB(255, 167, 165, 165),
        unselectedItemColor: Colors.white,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.report), label: 'Reports'),
          BottomNavigationBarItem(icon: Icon(Icons.qr_code_2_rounded), label: 'Scan & Pay'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'profile'),
        ],
      ),
      body: SafeArea(
        child: Stack(
          children: [
            
            Positioned(
              top: 0, right: 0, left: 0,
              child: Container(
                height: 260,
                color: themeColor,
                child: Column(
                  children: [
                   
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('CashEase', style: TextStyle(fontStyle: FontStyle.italic, fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                            child: const Text("⭐ 1.987 Points", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 12)),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text('Your Balance', style: TextStyle(fontSize: 16, color: Colors.white70)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text('Rs. 12,34,500.00', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
                        SizedBox(width: 8),
                        Icon(Icons.visibility_off, size: 20, color: Colors.white),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            
            Positioned(
              top: 220, left: 0, right: 0, bottom: 0,
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(24)),
                ),
              ),
            ),

            Positioned(
              top: 190, left: 20, right: 20,
              child: Container(
                height: 90,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 235, 235, 235),
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _quickAction(context, Icons.swap_horiz, "Transfer", true),
                    _quickAction(context, Icons.wallet_rounded, "Top Up", false),
                    _quickAction(context, Icons.receipt_long_sharp, "Withdraw", false),
                    _quickAction(context, Icons.more_horiz, "More", false, isMore: true),
                  ],
                ),
              ),
            ),

            
            Positioned(
              top: 290, left: 20, right: 0,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Send Again', style: TextStyle(fontWeight: FontWeight.bold)),
                      TextButton(onPressed: () {}, child: const Text('See All...', style: TextStyle(color: themeColor, fontSize: 12))),
                    ],
                  ),
                  SizedBox(
                    height: 100,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _userItem('Add New', Icons.add, isAdd: true),
                        _userItem('Abdullah', 'assets/images/Abdullah.png'),
                        _userItem('AHJ', 'assets/images/ahj.png'),
                        _userItem('Hammad', 'assets/images/hammad.png'),
                        _userItem('Samantha', 'assets/images/user4.png'),
                      ],
                    ),
                  ),
                ],
              ),
            ),

           
            Positioned(
              top: 435, left: 20, right: 20, bottom: 0,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Lastest Transaction', style: TextStyle(fontWeight: FontWeight.bold)),
                      TextButton(onPressed: () {}, child: const Text('See all →', style: TextStyle(color: themeColor, fontSize: 12))),
                    ],
                  ),
                  Expanded(
                    child: ListView(
                      padding: EdgeInsets.zero,
                      children: [
                        _transactionItem(Icons.swap_horiz, "Transfer", "Yesterday · 19:12", "-Rp 600.000", true),
                        _transactionItem(Icons.account_balance_wallet, "Top Up", "May 29, 2023 · 19:12", "+Rp 260.000", false),
                        _transactionItem(Icons.wifi, "Internet", "May 16, 2023 · 17:34", "-Rp 350.000", true),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  

  Widget _quickAction(BuildContext context, IconData icon, String label, bool isTransfer, {bool isMore = false}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          onPressed: () {
            if (isTransfer) Navigator.push(context, MaterialPageRoute(builder: (context) => const Transfer()));
            if (isMore) showBottom(context);
          },
          icon: Icon(icon, color: const Color.fromARGB(255, 15, 53, 83)),
        ),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  Widget _userItem(String name, dynamic imageOrIcon, {bool isAdd = false}) {
    return Padding(
      padding: const EdgeInsets.only(right: 15),
      child: Column(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: isAdd ? Colors.grey[200] : Colors.transparent,
            backgroundImage: isAdd ? null : AssetImage(imageOrIcon),
            child: isAdd ? Icon(imageOrIcon, color: Colors.black) : null,
          ),
          const SizedBox(height: 5),
          Text(name, style: const TextStyle(fontSize: 11)),
        ],
      ),
    );
  }

  Widget _transactionItem(IconData icon, String title, String date, String amount, bool isDebit) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundColor: Colors.grey[100],
        child: Icon(icon, color: const Color.fromARGB(255, 15, 53, 83), size: 20),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
      subtitle: Text(date, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      trailing: Text(amount, style: TextStyle(fontWeight: FontWeight.bold, color: isDebit ? Colors.red : Colors.green)),
    );
  }
}