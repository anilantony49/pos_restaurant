// ...existing code...
import 'package:flutter/material.dart';
import 'package:pos_restuarent/table_layout_screen.dart';

class PosMenuScreen extends StatefulWidget {
  const PosMenuScreen({super.key});

  @override
  State<PosMenuScreen> createState() => _PosMenuScreenState();
}

class _PosMenuScreenState extends State<PosMenuScreen> {
  int _selectedCategoryIndex = 0;
  List<CartItem> cartItems = [];
  void _onCategorySelected(int index) {
    setState(() => _selectedCategoryIndex = index);
  }

  void addToCart(String name, double price) {
    setState(() {
      final existingItem = cartItems.firstWhere(
        (item) => item.name == name,
        orElse: () => CartItem(name: '', price: 0, quantity: 0),
      );

      if (existingItem.name.isEmpty) {
        cartItems.add(CartItem(name: name, price: price, quantity: 1));
      } else {
        existingItem.quantity++;
      }
    });
  }

  void increaseQuantity(int index) {
    setState(() {
      cartItems[index].quantity++;
    });
  }

  void decreaseQuantity(int index) {
    setState(() {
      if (cartItems[index].quantity > 1) {
        cartItems[index].quantity--;
      } else {
        cartItems.removeAt(index);
      }
    });
  }

  void removeItem(int index) {
    setState(() {
      cartItems.removeAt(index);
    });
  }

  double calculateTotal() {
    return cartItems.fold(0, (sum, item) => sum + (item.price * item.quantity));
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: false,
          title: const Text(
            'POS Menu',
            style: TextStyle(color: Colors.black87),
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(30),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  ElevatedButton.icon(
                    icon: const Icon(Icons.category, color: Colors.white),
                    label: const Text('Categories'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 13, 185, 116),
                      foregroundColor: Colors.black87,
                      elevation: 2,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    onPressed:
                        () => DefaultTabController.of(context).animateTo(0),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.list_alt, color: Colors.white),
                    label: const Text('Active Orders'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 13, 185, 116),
                      foregroundColor: Colors.black87,
                      elevation: 2,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    onPressed:
                        () => DefaultTabController.of(context).animateTo(1),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.shopping_cart, color: Colors.white),
                    label: const Text('Online Orders'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 13, 185, 116),
                      foregroundColor: Colors.black87,
                      elevation: 2,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    onPressed:
                        () => DefaultTabController.of(context).animateTo(2),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.clear_all, color: Colors.white),
                    label: const Text('Clear Cart'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 13, 185, 116),
                      foregroundColor: Colors.black87,
                      elevation: 2,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    onPressed:
                        () => DefaultTabController.of(context).animateTo(3),
                  ),
                ],
              ),
            ),
          ),
        ),
        body: TabBarView(
          children: [
            // Tab 1: Categories (original layout)
            _CategoriesTab(
              selectedIndex: _selectedCategoryIndex,
              onCategorySelected: _onCategorySelected,
              addToCart: addToCart,
              cartItems: cartItems,
              increaseQuantity: increaseQuantity,
              decreaseQuantity: decreaseQuantity,
              removeItem: removeItem,
              calculateTotal: calculateTotal, // Pass the addToCart function
            ),

            // Tab 2: Active Orders (placeholder)
            _ActiveOrdersTab(),

            // Tab 3: Online Orders (placeholder)
            _OnlineOrdersTab(),

            // Tab 4: Clear Cart (placeholder)
            _ClearCartTab(),
          ],
        ),
      ),
    );
  }
}

class _CategoriesTab extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onCategorySelected;
  final Function(String name, double price) addToCart; // Add this parameter
  final Function increaseQuantity;
  final Function decreaseQuantity;
  final Function removeItem;
  final Function calculateTotal;
  final List<CartItem> cartItems;
  const _CategoriesTab({
    required this.selectedIndex,
    required this.onCategorySelected,
    required this.addToCart, // Add this parameter
    required this.cartItems,
    required this.increaseQuantity,
    required this.decreaseQuantity,
    required this.removeItem,
    required this.calculateTotal,
  });
  static const List<String> _labels = [
    'Indian',
    'South Indian',
    'Noodles',
    'Juice',
    'Vadapav',
    'Japanese',
    'French',
    'Thai',
    'Turkish',
  ];
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Left Categories Panel
        Container(
          width: 180,
          color: const Color(0xFFF4F6FA),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: _labels.length,
                  itemBuilder: (context, index) {
                    return _CategoryButton(
                      label: _labels[index],
                      selected: selectedIndex == index,
                      onTap: () => onCategorySelected(index),
                    );
                  },
                ),
              ),
            ],
          ),
        ),

        // Middle Items Grid
        Expanded(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search item code here...',
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search Item...',
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: GridView.count(
                  crossAxisCount: 5,
                  childAspectRatio: 1 / 1.2,
                  children: [
                    _MenuItemCard(
                      title: 'Biryani',
                      price: 'Rs. 200',
                      addToCart: addToCart,
                    ),
                    _MenuItemCard(
                      title: 'Chole Bhature',
                      price: 'Rs. 99',
                      addToCart: addToCart,
                    ),
                    _MenuItemCard(
                      title: 'Panipuri',
                      price: 'Rs. 99',
                      addToCart: addToCart,
                    ),
                    _MenuItemCard(
                      title: 'Meduvada',
                      price: 'Rs. 10',
                      addToCart: addToCart,
                    ),
                    _MenuItemCard(
                      title: 'Thali',
                      price: 'Rs. 10',
                      addToCart: addToCart,
                    ),
                    _MenuItemCard(
                      title: 'Brownie',
                      price: 'Rs. 299',
                      addToCart: addToCart,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // Right Cart Panel
        Container(
          // height: 1000,
          width: 500,
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Heading row
                // Row(
                //   children: [
                //     const Expanded(
                //       child: Text(
                //         'Cart',
                //         style: TextStyle(
                //           fontSize: 20,
                //           fontWeight: FontWeight.bold,
                //         ),
                //       ),
                //     ),
                //     IconButton(
                //       tooltip: 'Clear cart',
                //       icon: const Icon(Icons.delete_outline),
                //       onPressed: () {
                //         ScaffoldMessenger.of(context).showSnackBar(
                //           const SnackBar(
                //             content: Text('Clear cart (placeholder)'),
                //           ),
                //         );
                //       },
                //     ),
                //   ],
                // ),
                // const SizedBox(height: 8),

                // Cart contents (placeholder)
                Expanded(
                  child: Card(
                    elevation: 1,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Headings for items, qty, amount
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: const [
                              Expanded(
                                flex: 1,
                                child: Text(
                                  'Items',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 1,
                                child: Text(
                                  'Qty',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              Expanded(
                                flex: 1,
                                child: Text(
                                  'Amount',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  textAlign: TextAlign.end,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          const Divider(),

                          // Cart items list
                          Expanded(
                            child:
                                cartItems.isEmpty
                                    ? const Center(
                                      child: Text(
                                        'No Items Selected',
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Colors.grey,
                                        ),
                                      ),
                                    )
                                    : ListView.builder(
                                      itemCount: cartItems.length,
                                      itemBuilder: (context, index) {
                                        final item = cartItems[index];
                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 8.0,
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                flex: 1,
                                                child: Text(
                                                  item.name,
                                                  style: const TextStyle(),
                                                ),
                                              ),
                                              Expanded(
                                                flex: 1,
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    IconButton(
                                                      icon: const Icon(
                                                        Icons.remove,
                                                      ),
                                                      onPressed:
                                                          () =>
                                                              decreaseQuantity(
                                                                index,
                                                              ),
                                                      padding: EdgeInsets.zero,
                                                      constraints:
                                                          const BoxConstraints(),
                                                    ),
                                                    Text(
                                                      '${item.quantity}',
                                                      textAlign:
                                                          TextAlign.center,
                                                      style: const TextStyle(),
                                                    ),
                                                    IconButton(
                                                      icon: const Icon(
                                                        Icons.add,
                                                      ),
                                                      onPressed:
                                                          () =>
                                                              increaseQuantity(
                                                                index,
                                                              ),
                                                      padding: EdgeInsets.zero,
                                                      constraints:
                                                          const BoxConstraints(),
                                                    ),
                                                  ],
                                                ),
                                              ),

                                              Expanded(
                                                flex: 1,
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.end,
                                                  children: [
                                                    Text(
                                                      '${item.price * item.quantity}',
                                                      style: const TextStyle(),
                                                    ),
                                                    IconButton(
                                                      icon: const Icon(
                                                        Icons.close,
                                                      ),
                                                      onPressed:
                                                          () =>
                                                              removeItem(index),
                                                      padding: EdgeInsets.zero,
                                                      constraints:
                                                          const BoxConstraints(),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                          ),
                          // Total amount
                          if (cartItems.isNotEmpty) ...[
                            const Divider(),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Total Items:',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                ),
                                Text(
                                  '${cartItems.length} (${cartItems.fold(0, (sum, item) => sum + item.quantity)} units)',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Subtotal:',
                                  style: TextStyle(fontSize: 14),
                                ),
                                Text(
                                  'Rs. ${calculateTotal().toStringAsFixed(2)}',
                                  style: const TextStyle(fontSize: 14),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            // SGST (9%)
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'SGST (9%):',
                                  style: TextStyle(fontSize: 14),
                                ),
                                Text(
                                  'Rs. ${(calculateTotal() * 0.09).toStringAsFixed(2)}',
                                  style: const TextStyle(fontSize: 14),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            // CGST (9%)
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'CGST (9%):',
                                  style: TextStyle(fontSize: 14),
                                ),
                                Text(
                                  'Rs. ${(calculateTotal() * 0.09).toStringAsFixed(2)}',
                                  style: const TextStyle(fontSize: 14),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            const Divider(),
                            const SizedBox(height: 8),
                            // Grand Total
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Grand Total:',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'Rs. ${(calculateTotal() * 1.18).toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                // Action buttons
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: const Icon(
                          Icons.check_circle_outline,
                          color: Colors.white,
                        ),
                        label: const Text('Place Order'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(
                            255,
                            13,
                            185,
                            116,
                          ),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Order placed')),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.flash_on, color: Colors.black87),
                        label: const Text('Quick Settle'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black87,
                          side: const BorderSide(color: Colors.grey),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Quick settle initiated'),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.print, color: Colors.black87),
                        label: const Text('Settle & Print'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black87,
                          side: const BorderSide(color: Colors.grey),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Bill printed and settled'),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: const Icon(
                          Icons.pause_circle_outline,
                          color: Colors.black87,
                        ),
                        label: const Text('Hold Order'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black87,
                          side: const BorderSide(color: Colors.grey),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Order put on hold')),
                          );
                        },
                      ),
                    ),
                  ],
                ),
                // const SizedBox(height: 16),
                // Order type label
                const Text(
                  'Order Type',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),

                // Buttons: Take Away, Dine In, Delivery
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(
                            255,
                            13,
                            185,
                            116,
                          ),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Take Away selected (placeholder)'),
                            ),
                          );
                        },
                        child: const Text('Take Away'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black87,
                          side: const BorderSide(color: Colors.grey),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Dine In selected (placeholder)'),
                            ),
                          );
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const TableLayoutScreen(),
                            ),
                          );
                        },
                        child: const Text('Dine In'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black87,
                          side: const BorderSide(color: Colors.grey),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Delivery selected (placeholder)'),
                            ),
                          );
                        },
                        child: const Text('Delivery'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ActiveOrdersTab extends StatelessWidget {
  const _ActiveOrdersTab();

  @override
  Widget build(BuildContext context) {
    // Placeholder list for active orders
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        const ListTile(
          leading: Icon(Icons.receipt_long),
          title: Text('Order #1001'),
          subtitle: Text('2 items · Rs. 350'),
          trailing: Text('Preparing'),
        ),
        const Divider(),
        const ListTile(
          leading: Icon(Icons.receipt_long),
          title: Text('Order #1002'),
          subtitle: Text('1 item · Rs. 99'),
          trailing: Text('Ready'),
        ),
        const Divider(),
        const ListTile(
          leading: Icon(Icons.receipt_long),
          title: Text('Order #1003'),
          subtitle: Text('3 items · Rs. 560'),
          trailing: Text('Delivered'),
        ),
      ],
    );
  }
}

class _OnlineOrdersTab extends StatelessWidget {
  const _OnlineOrdersTab();

  @override
  Widget build(BuildContext context) {
    // Placeholder list for online orders
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        const ListTile(
          leading: Icon(Icons.shopping_bag),
          title: Text('Online #2001'),
          subtitle: Text('3 items · Rs. 420'),
          trailing: Text('New'),
        ),
        const Divider(),
        const ListTile(
          leading: Icon(Icons.shopping_bag),
          title: Text('Online #2002'),
          subtitle: Text('2 items · Rs. 250'),
          trailing: Text('Accepted'),
        ),
      ],
    );
  }
}

class _ClearCartTab extends StatelessWidget {
  const _ClearCartTab();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: () {
          // placeholder: implement clear cart logic
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Cart cleared (placeholder action)')),
          );
        },
        child: const Text('Clear Cart'),
      ),
    );
  }
}

class _CategoryButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _CategoryButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bg = selected ? Colors.green : Colors.white;
    final fg = selected ? Colors.white : Colors.black87;
    final elevation = selected ? 3.0 : 0.0;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: bg,
          foregroundColor: fg,
          minimumSize: const Size(double.infinity, 48),
          elevation: elevation,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        ),
        onPressed: onTap,
        child: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
      ),
    );
  }
}

class _MenuItemCard extends StatelessWidget {
  final String title;
  final String price;
  final Function(String name, double price) addToCart; // Add this parameter
  const _MenuItemCard({
    required this.title,
    required this.price,
    required this.addToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      clipBehavior: Clip.hardEdge,
      child: SizedBox(
        // fixed height helps keep consistent rows when using 5 columns
        height: 160,
        child: Stack(
          children: [
            Column(
              children: [
                // Top area: 3/4 of the card
                Expanded(
                  flex: 2,
                  child: Container(
                    color: Colors.grey.shade300,
                    child: Center(
                      child: Icon(
                        Icons.image,
                        size: 36,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ),
                ),

                // Bottom area: 1/4 of the card (title & price)
                Expanded(
                  flex: 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Center(
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Center(
                        child: Text(
                          price,
                          style: const TextStyle(
                            color: Colors.black54,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // Cart icon button at top-right
            Positioned(
              top: 6,
              right: 6,
              child: Material(
                color: Colors.white.withOpacity(0.9),
                shape: const CircleBorder(),
                child: IconButton(
                  padding: const EdgeInsets.all(6),
                  splashRadius: 20,
                  iconSize: 18,
                  icon: const Icon(
                    Icons.add_shopping_cart,
                    color: Colors.black87,
                  ),
                  onPressed: () {
                    print('Adding $title to cart at price $price');
                    addToCart(
                      title,
                      price.replaceAll('Rs. ', '').trim().isEmpty
                          ? 0.0
                          : double.parse(price.replaceAll('Rs. ', '').trim()),
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('$title added to cart (placeholder)'),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CartItem {
  final String name;
  final double price;
  int quantity;

  CartItem({required this.name, required this.price, this.quantity = 1});
}
