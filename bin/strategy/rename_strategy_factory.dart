import 'rename_strategy.dart';
import 'camel_case_rename_strategy.dart';
import 'kebab_case_rename_strategy.dart';
import 'lower_case_rename_strategy.dart';
import 'pascal_case_rename_strategy.dart';
import 'snake_case_rename_strategy.dart';
import 'upper_case_rename_strategy.dart';

class RenameStrategyFactory {
  static final Map<String, RenameStrategy> _strategies = {
    '--camel': CamelCaseRenameStrategy(),
    '--kebab': KebabCaseRenameStrategy(),
    '--lower': LowerCaseRenameStrategy(),
    '--pascal': PascalCaseRenameStrategy(),
    '--snake': SnakeCaseRenameStrategy(),
    '--upper': UpperCaseRenameStrategy()
  };

  static RenameStrategy? get(String key) {
    return _strategies[key];
  }
}