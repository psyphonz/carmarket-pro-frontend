import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/car_provider.dart';

class CarFilterScreen extends StatefulWidget {
  const CarFilterScreen({super.key});

  @override
  State<CarFilterScreen> createState() => _CarFilterScreenState();
}

class _CarFilterScreenState extends State<CarFilterScreen> {
  @override
  Widget build(BuildContext context) {
    final carProvider = context.watch<CarProvider>();
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Filters'),
        actions: [
          TextButton(
            onPressed: () {
              carProvider.resetFilters();
            },
            child: const Text(
              'Reset',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Brand Filter
          _buildSectionTitle('Brand'),
          _buildDropdownFilter(
            value: carProvider.selectedBrand,
            items: carProvider.availableBrands,
            hint: 'All Brands',
            onChanged: (value) => carProvider.setBrandFilter(value),
          ),
          const SizedBox(height: 24),
          
          // Fuel Type Filter
          _buildSectionTitle('Fuel Type'),
          _buildDropdownFilter(
            value: carProvider.selectedFuelType,
            items: carProvider.availableFuelTypes,
            hint: 'All Fuel Types',
            onChanged: (value) => carProvider.setFuelTypeFilter(value),
          ),
          const SizedBox(height: 24),
          
          // Transmission Filter
          _buildSectionTitle('Transmission'),
          _buildDropdownFilter(
            value: carProvider.selectedTransmission,
            items: carProvider.availableTransmissions,
            hint: 'All Transmissions',
            onChanged: (value) => carProvider.setTransmissionFilter(value),
          ),
          const SizedBox(height: 24),
          
          // Price Range
          _buildSectionTitle('Price Range'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('\$${carProvider.minPrice.toInt()}'),
                    Text('\$${carProvider.maxPrice.toInt()}'),
                  ],
                ),
                RangeSlider(
                  values: RangeValues(
                    carProvider.minPrice,
                    carProvider.maxPrice,
                  ),
                  min: 0,
                  max: 100000,
                  divisions: 100,
                  labels: RangeLabels(
                    '\$${carProvider.minPrice.toInt()}',
                    '\$${carProvider.maxPrice.toInt()}',
                  ),
                  onChanged: (values) {
                    carProvider.setPriceRange(values.start, values.end);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          
          // Year Range
          _buildSectionTitle('Year Range'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('${carProvider.minYear}'),
                    Text('${carProvider.maxYear}'),
                  ],
                ),
                RangeSlider(
                  values: RangeValues(
                    carProvider.minYear.toDouble(),
                    carProvider.maxYear.toDouble(),
                  ),
                  min: 2015,
                  max: DateTime.now().year.toDouble(),
                  divisions: DateTime.now().year - 2015,
                  labels: RangeLabels(
                    '${carProvider.minYear}',
                    '${carProvider.maxYear}',
                  ),
                  onChanged: (values) {
                    carProvider.setYearRange(
                      values.start.toInt(),
                      values.end.toInt(),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          
          // Sort By
          _buildSectionTitle('Sort By'),
          _buildSortOptions(carProvider),
          const SizedBox(height: 24),
          
          // Results count
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '${carProvider.cars.length} car(s) found',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 50),
            ),
            child: const Text('Apply Filters'),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildDropdownFilter({
    required String? value,
    required List<String> items,
    required String hint,
    required Function(String?) onChanged,
  }) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.grey[100],
      ),
      items: [
        DropdownMenuItem(value: null, child: Text(hint)),
        ...items.map((item) => DropdownMenuItem(
          value: item,
          child: Text(item),
        )),
      ],
      onChanged: onChanged,
    );
  }

  Widget _buildSortOptions(CarProvider provider) {
    return Column(
      children: [
        RadioListTile<String>(
          title: const Text('Price: Low to High'),
          value: 'price_asc',
          groupValue: provider.sortBy,
          onChanged: (value) => provider.setSortBy(value!),
        ),
        RadioListTile<String>(
          title: const Text('Price: High to Low'),
          value: 'price_desc',
          groupValue: provider.sortBy,
          onChanged: (value) => provider.setSortBy(value!),
        ),
        RadioListTile<String>(
          title: const Text('Year: Oldest First'),
          value: 'year_asc',
          groupValue: provider.sortBy,
          onChanged: (value) => provider.setSortBy(value!),
        ),
        RadioListTile<String>(
          title: const Text('Year: Newest First'),
          value: 'year_desc',
          groupValue: provider.sortBy,
          onChanged: (value) => provider.setSortBy(value!),
        ),
        RadioListTile<String>(
          title: const Text('Mileage: Low to High'),
          value: 'mileage_asc',
          groupValue: provider.sortBy,
          onChanged: (value) => provider.setSortBy(value!),
        ),
      ],
    );
  }
}