part of 'home_cubit.dart';

sealed class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

final class HomeInitial extends HomeState {
  const HomeInitial();
}

final class HomeLoading extends HomeState {
  const HomeLoading();
}

final class HomeLoaded extends HomeState {
  final String userName;
  final List<BannerEntity> banners;
  final List<ProductEntity> products;
  final String searchQuery;

  const HomeLoaded({
    required this.userName,
    required this.banners,
    required this.products,
    this.searchQuery = '',
  });

  HomeLoaded copyWith({
    String? userName,
    List<BannerEntity>? banners,
    List<ProductEntity>? products,
    String? searchQuery,
  }) {
    return HomeLoaded(
      userName: userName ?? this.userName,
      banners: banners ?? this.banners,
      products: products ?? this.products,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [userName, banners, products, searchQuery];
}

final class HomeFailure extends HomeState {
  final String message;

  const HomeFailure(this.message);

  @override
  List<Object?> get props => [message];
}
