import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fronted_end/pages/product/product_card.dart';
import 'package:fronted_end/pages/product/product_detail_dialog.dart';
import 'package:fronted_end/providers/bottom_app_bar.dart';
import 'package:fronted_end/providers/product_provider.dart';
import 'package:provider/provider.dart';

class SearchProduct extends StatefulWidget {
  const SearchProduct({super.key});

  @override
  State<SearchProduct> createState() => _SearchProductState();
}

class _SearchProductState extends State<SearchProduct> {
  TextEditingController search = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductProvider>();
    final tapProvider = context.watch<BottomAppBarState>();
    void searchProduct(String key) async {
      await provider.searchProduct(key);
    }

    void _setTapIndex(int index) {
      tapProvider.setTapIndex(index);
    }
    @override
    void initState() {
      super.initState();
      _setTapIndex(2);
    }
    
    return Column(
      children: [
        SizedBox(
          width: 300,
          child: Material(
            elevation: 10,
            borderRadius: BorderRadius.circular(22),
            child: TextField(
              clipBehavior: Clip.antiAliasWithSaveLayer,
              controller: search,
              decoration: InputDecoration(
                suffixIcon: Padding(
                  padding: const EdgeInsets.only(right: 4),
                  child: IconButton.filledTonal(
                    onPressed: () {
                      searchProduct(search.text);
                    },
                    style: IconButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 97, 205, 255),
                    ),
                    icon: const Icon(
                      Icons.search,
                    ),
                  ),
                ),
                hintText: "Search phone ...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(22),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(22),
                    borderSide: const BorderSide(
                        color: Color.fromARGB(255, 97, 205, 255))),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
              ),
            ),
          ),
        ),
        Expanded(
          child: !provider.isSearched
              ? const Center(
                  child: Text(
                      "You can search phone by its brand, name, or colour."))
              : provider.searchedProducts.isEmpty
                  ? const Center(child: Text("Phone is not found"))
                  : GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: 0.65,
                      ),
                      itemCount: provider.searchedProducts.length,
                      itemBuilder: (context, index) {
                        final phone = provider.searchedProducts[index];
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
        )
      ],
    );
  }
}
