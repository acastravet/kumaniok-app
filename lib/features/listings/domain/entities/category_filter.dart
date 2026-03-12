/// Backend returns filters for a category: GET /categories/{id}/filters
/// Render dynamically by type: TEXT, NUMBER, BOOLEAN, SELECT.
enum FilterType { text, number, boolean, select }

class CategoryFilterDefinition {
  const CategoryFilterDefinition({
    required this.key,
    required this.type,
    required this.label,
    this.options,
    this.min,
    this.max,
  });

  final String key;
  final FilterType type;
  final String label;
  final List<String>? options; // for SELECT
  final double? min; // for NUMBER
  final double? max;

  static FilterType fromString(String? v) {
    switch (v?.toUpperCase()) {
      case 'TEXT':
        return FilterType.text;
      case 'NUMBER':
        return FilterType.number;
      case 'BOOLEAN':
        return FilterType.boolean;
      case 'SELECT':
        return FilterType.select;
      default:
        return FilterType.text;
    }
  }
}
