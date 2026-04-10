import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rythu_connect/l10n/app_localizations.dart';
import 'package:rythu_connect/models/listing.dart';
import 'package:rythu_connect/providers/app_providers.dart';

class CreateListingScreen extends ConsumerStatefulWidget {
  const CreateListingScreen({super.key});

  @override
  ConsumerState<CreateListingScreen> createState() => _CreateListingScreenState();
}

class _CreateListingScreenState extends ConsumerState<CreateListingScreen> {
  final TextEditingController cropController = TextEditingController();
  final TextEditingController qtyController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  @override
  void dispose() {
    cropController.dispose();
    qtyController.dispose();
    priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(t.createListingTitle)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            TextField(
              controller: cropController,
              decoration: InputDecoration(
                labelText: t.cropTypeLabel,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: qtyController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: t.quantityKgLabel,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: priceController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: t.expectedPricePerKgLabel,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  final crop = cropController.text.trim();
                  final qty = double.tryParse(qtyController.text.trim());
                  final price = double.tryParse(priceController.text.trim());
                  if (crop.isEmpty || qty == null || price == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(t.fillAllFields)),
                    );
                    return;
                  }
                  final listing = Listing(
                    cropType: crop,
                    quantityKg: qty,
                    expectedPricePerKg: price,
                  );
                  final listNotifier = ref.read(myListingsProvider.notifier);
                  listNotifier.state = <Listing>[...listNotifier.state, listing];

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(t.listingCreated)),
                  );
                },
                icon: const Icon(Icons.check),
                label: Text(t.saveListingCta),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

