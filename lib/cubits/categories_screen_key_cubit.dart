import 'package:flutter_bloc/flutter_bloc.dart';

class CategoriesScreenKeyCubit extends Cubit<int> {
  CategoriesScreenKeyCubit() : super(0);

  void bump() => emit(state + 1);
}
