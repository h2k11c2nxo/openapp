part of 'search_bottom_sheet_v2.dart';

// 1. Improved Type Definitions
typedef SearchItemTitleBuilder<T> = String Function(T item);
typedef SingleSelectCallback<T> = void Function(T item)?;
typedef MultiSelectCallback<T> = void Function(List<T> items)?;
typedef ItemWidgetBuilder<T> = Widget Function(BuildContext context, T item, bool isSelected);

// 2. Immutable Models with better naming
@immutable
class LeadingOption {
  final String? title;
  final VoidCallback? onTap;
  final Widget? widget;

  const LeadingOption({this.title, this.onTap, this.widget})
    : assert(title != null || widget != null, 'Either title or widget must be provided');
}

@immutable
class SearchBottomSheetConfig {
  final bool showSubmitButton;
  final bool showCancelButton;
  final bool showCheckbox;
  final bool showRightHeader;
  final bool shouldPopOnSelect;
  final bool useCustomWidget;
  final bool showSeparator;
  final bool customTitleButton;
  final bool customLeftButton;
  final bool showSearchBar;

  const SearchBottomSheetConfig({
    this.showSubmitButton = true,
    this.showCancelButton = false,
    this.showCheckbox = false,
    this.showRightHeader = false,
    this.shouldPopOnSelect = false,
    this.useCustomWidget = true,
    this.showSeparator = false,
    this.customTitleButton = false,
    this.customLeftButton = false,
    this.showSearchBar = true,
  });

  // Factory constructors for common configurations
  factory SearchBottomSheetConfig.singleSelect() =>
      const SearchBottomSheetConfig(showSubmitButton: false, shouldPopOnSelect: true, useCustomWidget: true);

  factory SearchBottomSheetConfig.multiSelect() =>
      const SearchBottomSheetConfig(showCheckbox: true, showCancelButton: true, useCustomWidget: true);

  SearchBottomSheetConfig copyWith({
    bool? showSubmitButton,
    bool? showCancelButton,
    bool? showCheckbox,
    bool? showRightHeader,
    bool? shouldPopOnSelect,
    bool? useCustomWidget,
    bool? showSeparator,
    bool? customTitleButton,
    bool? customLeftButton,
    bool? showSearchBar,
  }) {
    return SearchBottomSheetConfig(
      showSubmitButton: showSubmitButton ?? this.showSubmitButton,
      showCancelButton: showCancelButton ?? this.showCancelButton,
      showCheckbox: showCheckbox ?? this.showCheckbox,
      showRightHeader: showRightHeader ?? this.showRightHeader,
      shouldPopOnSelect: shouldPopOnSelect ?? this.shouldPopOnSelect,
      useCustomWidget: useCustomWidget ?? this.useCustomWidget,
      showSeparator: showSeparator ?? this.showSeparator,
      customTitleButton: customTitleButton ?? this.customTitleButton,
      customLeftButton: customLeftButton ?? this.customLeftButton,
      showSearchBar: showSearchBar ?? this.showSearchBar,
    );
  }
}

// 3. Improved Item Model
@immutable
class SelectableItem<T> {
  final T data;
  final bool isSelected;

  const SelectableItem({required this.data, this.isSelected = false});

  SelectableItem<T> copyWith({T? data, bool? isSelected}) {
    return SelectableItem<T>(data: data ?? this.data, isSelected: isSelected ?? this.isSelected);
  }

  SelectableItem<T> toggleSelection() {
    return copyWith(isSelected: !isSelected);
  }
}

// 4. Extension for conversion
extension SelectableListExtension<T> on List<T> {
  List<SelectableItem<T>> toSelectableItems({List<T>? selectedItems}) {
    return map((item) => SelectableItem<T>(data: item, isSelected: selectedItems?.contains(item) ?? false)).toList();
  }
}

// 5. Search State Enum
enum SearchState { idle, loading, loadingMore, error, empty }

// 6. Improved Search Controller
class SearchController<T> extends ChangeNotifier {
  SearchController({
    required this.loadData,
    this.debounceDelay = const Duration(milliseconds: 500),
    this.pageSize = 20,
  });

  // Configuration
  final Future<List<T>> Function({String? query, int page}) loadData;
  final Duration debounceDelay;
  final int pageSize;

  // State
  final List<SelectableItem<T>> _items = [];
  SearchState _state = SearchState.idle;
  String? _currentQuery;
  int _currentPage = 1;
  bool _hasNextPage = false;
  bool _isLoadingMore = false;
  String? _errorMessage;
  Timer? _debounceTimer;

  // Getters
  List<SelectableItem<T>> get items => List.unmodifiable(_items);
  SearchState get state => _state;
  String? get errorMessage => _errorMessage;
  bool get hasData => _items.isNotEmpty;
  bool get canLoadMore => _hasNextPage && !_isLoadingMore;
  bool get hasMore => _hasNextPage;
  List<T> get selectedItems => _items.where((item) => item.isSelected).map((item) => item.data).toList();

  // Public Methods
  Future<void> initialize() async {
    await _performLoad(page: 1);
  }

  void search(String query) {
    _debounceTimer?.cancel();

    if (query.isEmpty) {
      clearSearch();
      return;
    }

    _currentQuery = query;
    _debounceTimer = Timer(debounceDelay, () {
      _performLoad(page: 1, query: query);
    });
  }

  void clearSearch() {
    _debounceTimer?.cancel();
    _currentQuery = null;
    _currentPage = 1;
    _performLoad(page: 1);
  }

  Future<void> loadMore() async {
    if (!canLoadMore) return;

    _isLoadingMore = true;
    notifyListeners();

    await _performLoad(page: _currentPage + 1, query: _currentQuery, isLoadMore: true);
  }

  void toggleItemSelection(T item) {
    final index = _items.indexWhere((i) => i.data == item);
    if (index == -1) return;

    _items[index] = _items[index].toggleSelection();
    notifyListeners();
  }

  void selectAll() {
    for (int i = 0; i < _items.length; i++) {
      _items[i] = _items[i].copyWith(isSelected: true);
    }
    notifyListeners();
  }

  void deselectAll() {
    for (int i = 0; i < _items.length; i++) {
      _items[i] = _items[i].copyWith(isSelected: false);
    }
    notifyListeners();
  }

  // Private Methods
  Future<void> _performLoad({required int page, String? query, bool isLoadMore = false}) async {
    try {
      if (!isLoadMore) {
        _state = SearchState.loading;
        _errorMessage = null;
        notifyListeners();
      }

      final data = await loadData(query: query, page: page);

      if (isLoadMore) {
        _items.addAll(data.toSelectableItems());
      } else {
        _items.clear();
        _items.addAll(data.toSelectableItems());
      }

      _currentPage = page;
      _hasNextPage = data.length >= pageSize;
      _isLoadingMore = false;
      _state = _items.isEmpty ? SearchState.empty : SearchState.idle;
    } catch (error) {
      _state = SearchState.error;
      _errorMessage = error.toString();
      _isLoadingMore = false;
    }

    notifyListeners();
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    super.dispose();
  }
}
