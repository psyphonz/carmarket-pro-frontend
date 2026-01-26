import 'package:flutter/foundation.dart';
import '../models/car.dart';
import '../core/services/api_service.dart';
import '../config/constants.dart';
import '../core/utils/mock_data.dart';

class CarProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  List<Car> _allCars = [];
  List<Car> _filteredCars = [];
  bool _isLoading = false;
  String? _error;
  
  // Filter parameters
  String? _selectedBrand;
  String? _selectedFuelType;
  String? _selectedTransmission;
  double _minPrice = 0;
  double _maxPrice = 100000;
  int _minYear = 2015;
  int _maxYear = DateTime.now().year;
  String _searchQuery = '';
  String _sortBy = 'price_asc'; // price_asc, price_desc, year_asc, year_desc, mileage_asc
  
  // Pagination
  int _currentPage = 1;
  final int _pageSize = 10;
  bool _hasMore = true;

  // Getters
  List<Car> get cars => _filteredCars;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get hasMore => _hasMore;
  int get currentPage => _currentPage;
  
  // Filter getters
  String? get selectedBrand => _selectedBrand;
  String? get selectedFuelType => _selectedFuelType;
  String? get selectedTransmission => _selectedTransmission;
  double get minPrice => _minPrice;
  double get maxPrice => _maxPrice;
  int get minYear => _minYear;
  int get maxYear => _maxYear;
  String get searchQuery => _searchQuery;
  String get sortBy => _sortBy;
  
  // Get unique values for filters
  List<String> get availableBrands {
    return _allCars.map((car) => car.brand).toSet().toList()..sort();
  }
  
  List<String> get availableFuelTypes {
    return _allCars.map((car) => car.fuelType).toSet().toList()..sort();
  }
  
  List<String> get availableTransmissions {
    return _allCars.map((car) => car.transmission).toSet().toList()..sort();
  }

  CarProvider() {
    loadCars();
  }

  // Load cars from API or mock data
  Future<void> loadCars({bool reset = false}) async {
    if (reset) {
      _currentPage = 1;
      _filteredCars = [];
      _hasMore = true;
    }
    
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // TODO: Replace with real API call when backend is ready
      // final response = await _apiService.get(
      //   AppConstants.carsEndpoint,
      //   queryParameters: {
      //     'page': _currentPage,
      //     'limit': _pageSize,
      //   },
      // );
      
      // For now, use mock data
      await Future.delayed(const Duration(milliseconds: 500)); // Simulate network delay
      
      if (_allCars.isEmpty) {
        _allCars = MockData.getMockCars();
      }
      
      _applyFiltersAndSort();
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Apply filters and sorting
  void _applyFiltersAndSort() {
    List<Car> filtered = List.from(_allCars);
    
    // Apply brand filter
    if (_selectedBrand != null && _selectedBrand!.isNotEmpty) {
      filtered = filtered.where((car) => car.brand == _selectedBrand).toList();
    }
    
    // Apply fuel type filter
    if (_selectedFuelType != null && _selectedFuelType!.isNotEmpty) {
      filtered = filtered.where((car) => car.fuelType == _selectedFuelType).toList();
    }
    
    // Apply transmission filter
    if (_selectedTransmission != null && _selectedTransmission!.isNotEmpty) {
      filtered = filtered.where((car) => car.transmission == _selectedTransmission).toList();
    }
    
    // Apply price range filter
    filtered = filtered.where((car) => 
      car.price >= _minPrice && car.price <= _maxPrice
    ).toList();
    
    // Apply year range filter
    filtered = filtered.where((car) => 
      car.year >= _minYear && car.year <= _maxYear
    ).toList();
    
    // Apply search query
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((car) {
        final query = _searchQuery.toLowerCase();
        return car.brand.toLowerCase().contains(query) ||
               car.model.toLowerCase().contains(query) ||
               car.description.toLowerCase().contains(query);
      }).toList();
    }
    
    // Apply sorting
    switch (_sortBy) {
      case 'price_asc':
        filtered.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'price_desc':
        filtered.sort((a, b) => b.price.compareTo(a.price));
        break;
      case 'year_asc':
        filtered.sort((a, b) => a.year.compareTo(b.year));
        break;
      case 'year_desc':
        filtered.sort((a, b) => b.year.compareTo(a.year));
        break;
      case 'mileage_asc':
        filtered.sort((a, b) => a.mileage.compareTo(b.mileage));
        break;
    }
    
    _filteredCars = filtered;
  }

  // Set filters
  void setBrandFilter(String? brand) {
    _selectedBrand = brand;
    _applyFiltersAndSort();
    notifyListeners();
  }

  void setFuelTypeFilter(String? fuelType) {
    _selectedFuelType = fuelType;
    _applyFiltersAndSort();
    notifyListeners();
  }

  void setTransmissionFilter(String? transmission) {
    _selectedTransmission = transmission;
    _applyFiltersAndSort();
    notifyListeners();
  }

  void setPriceRange(double min, double max) {
    _minPrice = min;
    _maxPrice = max;
    _applyFiltersAndSort();
    notifyListeners();
  }

  void setYearRange(int min, int max) {
    _minYear = min;
    _maxYear = max;
    _applyFiltersAndSort();
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    _applyFiltersAndSort();
    notifyListeners();
  }

  void setSortBy(String sortBy) {
    _sortBy = sortBy;
    _applyFiltersAndSort();
    notifyListeners();
  }

  // Reset all filters
  void resetFilters() {
    _selectedBrand = null;
    _selectedFuelType = null;
    _selectedTransmission = null;
    _minPrice = 0;
    _maxPrice = 100000;
    _minYear = 2015;
    _maxYear = DateTime.now().year;
    _searchQuery = '';
    _sortBy = 'price_asc';
    _applyFiltersAndSort();
    notifyListeners();
  }

  // Check if any filter is active
  bool get hasActiveFilters {
    return _selectedBrand != null ||
           _selectedFuelType != null ||
           _selectedTransmission != null ||
           _minPrice > 0 ||
           _maxPrice < 100000 ||
           _minYear > 2015 ||
           _maxYear < DateTime.now().year ||
           _searchQuery.isNotEmpty;
  }

  // Load more (pagination)
  Future<void> loadMore() async {
    if (!_hasMore || _isLoading) return;
    
    _currentPage++;
    // TODO: Implement pagination with real API
    notifyListeners();
  }
}