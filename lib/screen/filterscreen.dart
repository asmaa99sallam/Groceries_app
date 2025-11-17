import 'package:flutter/material.dart';
import 'package:groceries/widget/check_row_item.dart';
import 'package:groceries/widget/elevatedbutton.dart';

class Filterscreen extends StatefulWidget {
  const Filterscreen({super.key});

  @override
  State<Filterscreen> createState() => _FilterscreenState();
}

class _FilterscreenState extends State<Filterscreen> {
  final Map<String, bool> categorise = {
    'Eggs': true,
    'Noodles & Pasta': false,
    'Chips & Crisps': false,
    'Fast Food': false,
  };
  final Map<String, bool> brands = {
    'Individual Collection': false,
    'Cocola': true,
    'Ifad': false,
    'Kazi Farmas': false,
  };
  Color get green => const Color(0xFF4CAF50);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),

        title: Text("Filters", style: TextStyle(fontWeight: FontWeight.w600)),
        centerTitle: true,
      ),

      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F5F5),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      children: [
                        Text(
                          'Categories',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 12),
                        ...categorise.entries.map(
                          (e) => CheckRowItem(
                            label: e.key,
                            value: e.value,
                            onChanged: (val) {
                              setState(() {
                                categorise[e.key] = val ?? false;
                              });
                            },
                          ),
                        ),
                        SizedBox(height: 24),
                        Text(
                          'Brand',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 12),
                        ...brands.entries.map(
                          (toElement) => CheckRowItem(
                            label: toElement.key,
                            value: toElement.value,
                            onChanged: (val2) {
                              setState(() {
                                brands[toElement.key] = val2 ?? false;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
              child: SizedBox(
                width: double.infinity,
                child: CoustomButton(
                  text: 'Apply Filter',
                  backgroundColor: Colors.green,
                  textColor: Colors.white,
                  onPressed: () {},
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
