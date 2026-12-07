import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yalla_go_app/yalla_go/features/customer/favourites/data/repos/favourites_repo.dart';
import 'package:yalla_go_app/yalla_go/features/customer/favourites/presentation/bloc/favourites_event.dart';
import 'package:yalla_go_app/yalla_go/features/customer/favourites/presentation/bloc/favourites_state.dart';

class FavouritesBloc extends Bloc<FavouritesEvent, FavouritesState> {
  FavouritesBloc(this._repo) : super(const FavouritesState.initial()) {
    on<LoadFavourites>(_onLoadFavourites);
    on<ToggleFavourite>(_onToggleFavourite);
  }

  final FavouritesRepo _repo;

  FutureOr<void> _onLoadFavourites(
    LoadFavourites event,
    Emitter<FavouritesState> emit,
  ) {
    emit(const FavouritesState.loading());
    final favourites = _repo.getFavourites();
    emit(FavouritesState.success(
      favourites: favourites,
      count: favourites.length,
    ));
  }

  FutureOr<void> _onToggleFavourite(
    ToggleFavourite event,
    Emitter<FavouritesState> emit,
  ) async {
    if (_repo.isFavourite(event.product.id)) {
      await _repo.removeFavourite(event.product.id);
    } else {
      await _repo.addFavourite(event.product);
    }
    
    final favourites = _repo.getFavourites();
    emit(FavouritesState.success(
      favourites: favourites,
      count: favourites.length,
    ));
  }
}
