import 'package:flutter_riverpod/flutter_riverpod.dart';

class UserProfile {
  final String name;
  final String preferredCurrency;
  final bool isPro;
  final List<String> favoriteCities;
  final int totalTripsPlanned;

  UserProfile({
    this.name = "Explorer",
    this.preferredCurrency = "USD",
    this.isPro = false,
    this.favoriteCities = const [],
    this.totalTripsPlanned = 0,
  });

  UserProfile copyWith({
    String? name,
    String? preferredCurrency,
    bool? isPro,
    List<String>? favoriteCities,
    int? totalTripsPlanned,
  }) {
    return UserProfile(
      name: name ?? this.name,
      preferredCurrency: preferredCurrency ?? this.preferredCurrency,
      isPro: isPro ?? this.isPro,
      favoriteCities: favoriteCities ?? this.favoriteCities,
      totalTripsPlanned: totalTripsPlanned ?? this.totalTripsPlanned,
    );
  }
}

class UserNotifier extends StateNotifier<UserProfile> {
  UserNotifier() : super(UserProfile());

  void updateName(String name) => state = state.copyWith(name: name);
  void togglePro() => state = state.copyWith(isPro: !state.isPro);
  void addFavorite(String city) {
    if (!state.favoriteCities.contains(city)) {
      state = state.copyWith(favoriteCities: [...state.favoriteCities, city]);
    }
  }
}

final userProvider = StateNotifierProvider<UserNotifier, UserProfile>((ref) {
  return UserNotifier();
});
