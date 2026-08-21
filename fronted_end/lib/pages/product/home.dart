import 'package:flutter/material.dart';
import 'package:fronted_end/pages/product/product_card.dart';
import 'package:fronted_end/pages/product/product_detail_dialog.dart';
import 'package:fronted_end/providers/bottom_app_bar.dart';
import 'package:fronted_end/providers/product_provider.dart';
import 'package:provider/provider.dart';

class ProductHome extends StatefulWidget {
  const ProductHome({super.key});

  @override
  State<ProductHome> createState() => _ProductHomeState();
}

class _ProductHomeState extends State<ProductHome> {
  String? selectedValue = 'All';
  final List<String> categories = [
    'All',
    'I-phone',
    'Samsung',
    'Huawei',
    'Oppo'
  ];
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<ProductProvider>().fetchProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductProvider>();
    final tapProvider = context.watch<BottomAppBarState>();
    void setTapIndex(int index) {
      tapProvider.setTapIndex(index);
    }

    if (provider.isLoading) {
      return const Center(
        child: CircularProgressIndicator.adaptive(),
      );
    }

    if (provider.error != null) {
      return Center(
        child: Text(provider.error!),
      );
    }

    if (provider.products.isEmpty) {
      return const Center(
        child: Text("No products"),
      );
    }

    final phones = provider.products;
    return RefreshIndicator(
      onRefresh: () => provider.refreshProducts(),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 16,
            children: categories.map((category) {
              return ChoiceChip(
                label: Text(category),
                selected: selectedValue == category,
                onSelected: (value) {
                  setState(() {
                    selectedValue = value ? category : null;
                  });
                  context.read<ProductProvider>().selectCategory(category);
                },
              );
            }).toList(),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.65,
              ),
              itemCount: phones.length,
              itemBuilder: (context, index) {
                final phone = phones[index];
                //print("ImageOfPhone ${phone.image}");
                return ProductCard(
                  image: phone.image,
                  name: phone.name,
                  brand: phone.brand.name,
                  price: phone.price,
                  ram: phone.ram,
                  storage: phone.storage,
                  onTap: () async {
                    await ProductDetailDialog.ShowDetail(
                      context: context,
                      pro: phone,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
