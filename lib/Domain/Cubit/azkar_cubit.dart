import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import '../../Constant/string.dart';
part 'azkar_state.dart';

class AzkarCubit extends Cubit<AzkarState> {
  AzkarCubit() : super(AzkarInitial());


  void onTap(int value)
  {
    currentIndex=value;
    emit(ChangeCurrentIndex());
  }

}
