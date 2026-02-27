import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/widgets/custom_card.dart';

class CategoryDetailScreen extends StatefulWidget {
  final String categoryName;
  final String categoryImage;

  const CategoryDetailScreen({
    super.key,
    required this.categoryName,
    required this.categoryImage,
  });

  @override
  State<CategoryDetailScreen> createState() => _CategoryDetailScreenState();
}

class _CategoryDetailScreenState extends State<CategoryDetailScreen> {
  String _sortBy = 'Sort By';
  String? _selectedBrand;
  String? _selectedState;
  String? _selectedYear;
  RangeValues _priceRange = const RangeValues(0, 1000000);

  late List<Map<String, dynamic>> _products;

  @override
  void initState() {
    super.initState();
    _products = List.generate(8, (index) {
      return {
        'name': '${widget.categoryName} Model ${index + 1}',
        'price': '₹ ${(index + 1) * 120}K',
        'distance': '${(index + 1) * 1.5} km',
        'image': 'https://picsum.photos/seed/${widget.categoryName.replaceAll(' ', '')}$index/300/200',
        'isSoldOut': index % 4 == 0,
        'isAdlibad': index % 2 == 0,
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.categoryName),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter Section
          Container(
            padding: const EdgeInsets.all(16),
            color: AppColors.surfaceDark,
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _buildFilterButton(
                        'BRANDS',
                        Icons.keyboard_arrow_down,
                        () => _showBrandsFilter(),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _buildFilterButton(
                        'STATES',
                        Icons.keyboard_arrow_down,
                        () => _showStatesFilter(),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: _buildFilterButton(
                        'YEAR',
                        Icons.keyboard_arrow_down,
                        () => _showYearFilter(),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _buildFilterButton(
                        'PRICE',
                        Icons.keyboard_arrow_down,
                        () => _showPriceFilter(),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Sort Section
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: AppColors.divider, width: 1),
              ),
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildSortChip('Sort By', _sortBy == 'Sort By'),
                  const SizedBox(width: 8),
                  _buildSortChip('High to Low', _sortBy == 'Price: High to Low'),
                  const SizedBox(width: 8),
                  _buildSortChip('Low to High', _sortBy == 'Price: Low to High'),
                  const SizedBox(width: 8),
                  _buildSortChip('Newest First', _sortBy == 'Newest First'),
                ],
              ),
            ),
          ),

          // Products Grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.75,
              ),
              itemCount: _products.length,
              itemBuilder: (context, index) {
                return _buildProductCard(_products[index]);
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: AppColors.primaryGreen,
        icon: const Icon(Icons.filter_list),
        label: const Text('Clear Filter'),
      ),
    );
  }

  Widget _buildFilterButton(String label, IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.primaryGreen),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: const TextStyle(
                color: AppColors.primaryGreen,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            Icon(icon, color: AppColors.primaryGreen, size: 18),
          ],
        ),
      ),
    );
  }

  Widget _buildSortChip(String label, bool isSelected) {
    return InkWell(
      onTap: () {
        setState(() => _sortBy = label);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryGreen : Colors.transparent,
          border: Border.all(
            color: isSelected ? AppColors.primaryGreen : AppColors.divider,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.textSecondary,
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildProductCard(Map<String, dynamic> product) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image with SOLD OUT badge
          Stack(
            children: [
              Container(
                height: 140,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.surfaceDark,
                  image: DecorationImage(
                    image: NetworkImage(product['image']),
                    fit: BoxFit.cover,
                    onError: (_, __) {},
                  ),
                ),
                child: const Icon(
                  Icons.image,
                  size: 50,
                  color: AppColors.textHint,
                ),
              ),
              if (product['isSoldOut'])
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                    child: Transform.rotate(
                      angle: -0.3,
                      child: Column(
                        children: [
                          const Text(
                            'SOLD OUT',
                            style: TextStyle(
                              color: AppColors.primaryGreen,
                              fontSize: 8,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Icon(
                            Icons.star,
                            color: AppColors.primaryGreen,
                            size: 16,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),

          // Product Details
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product['name'],
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                if (product['isAdlibad'])
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primaryGreen,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.verified, color: Colors.white, size: 10),
                        SizedBox(width: 2),
                        Text(
                          'Adlibad',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 8),
                Text(
                  product['price'],
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryGreen,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on,
                      size: 12,
                      color: AppColors.textSecondary,
                    ),
                    const SizedBox(width: 2),
                    Text(
                      'Distance : ${product['distance']}',
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showBrandsFilter() {
    showModalBottomSheet(
      context: context,
      builder: (context) => _buildFilterSheet(
        'Select Brand',
        ['Mahindra', 'Massey Ferguson', 'John Deere', 'Swaraj', 'Sonalika'],
        _selectedBrand,
        (value) => setState(() => _selectedBrand = value),
      ),
    );
  }

  void _showStatesFilter() {
    showModalBottomSheet(
      context: context,
      builder: (context) => _buildFilterSheet(
        'Select State',
        ['Maharashtra', 'Punjab', 'Haryana', 'Uttar Pradesh', 'Gujarat'],
        _selectedState,
        (value) => setState(() => _selectedState = value),
      ),
    );
  }

  void _showYearFilter() {
    showModalBottomSheet(
      context: context,
      builder: (context) => _buildFilterSheet(
        'Select Year',
        ['2024', '2023', '2022', '2021', '2020'],
        _selectedYear,
        (value) => setState(() => _selectedYear = value),
      ),
    );
  }

  void _showPriceFilter() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Price Range',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 24),
            RangeSlider(
              values: _priceRange,
              min: 0,
              max: 2000000,
              divisions: 20,
              activeColor: AppColors.primaryGreen,
              labels: RangeLabels(
                '₹${(_priceRange.start / 1000).toStringAsFixed(0)}K',
                '₹${(_priceRange.end / 1000).toStringAsFixed(0)}K',
              ),
              onChanged: (values) {
                setState(() => _priceRange = values);
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '₹${(_priceRange.start / 1000).toStringAsFixed(0)}K',
                  style: const TextStyle(color: AppColors.textSecondary),
                ),
                Text(
                  '₹${(_priceRange.end / 1000).toStringAsFixed(0)}K',
                  style: const TextStyle(color: AppColors.textSecondary),
                ),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Apply'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterSheet(
    String title,
    List<String> options,
    String? selectedValue,
    Function(String) onSelect,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          ...options.map((option) => ListTile(
                title: Text(option),
                trailing: selectedValue == option
                    ? const Icon(Icons.check, color: AppColors.primaryGreen)
                    : null,
                onTap: () {
                  onSelect(option);
                  Navigator.pop(context);
                },
              )),
        ],
      ),
    );
  }
}
