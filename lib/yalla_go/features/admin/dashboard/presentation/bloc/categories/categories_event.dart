import 'package:freezed_annotation/freezed_annotation.dart';

part 'categories_event.freezed.dart';

@freezed
class CategoriesNumberEvent with _$CategoriesNumberEvent {
  const factory CategoriesNumberEvent.started() = _Started;

  const factory CategoriesNumberEvent.getCategoriesNumber() =
      GetCategoriesNumberEvent;

}
