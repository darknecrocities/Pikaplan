import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/data_models.dart';
import '../engine/calculators.dart';

class TripState {
  final CityCost? city;
  final double budget;
  final int days;
  final String style;
  final double survivalScore;

  TripState({
    this.city,
    this.budget = 1000.0,
    this.days = 7,
    this.style = 'mid',
    this.survivalScore = 0.0,
  });

  TripState copyWith({
    CityCost? city,
    double? budget,
    int? days,
    String? style,
    double? survivalScore,
  }) {
    return TripState(
      city: city ?? this.city,
      budget: budget ?? this.budget,
      days: days ?? this.days,
      style: style ?? this.style,
      survivalScore: survivalScore ?? this.survivalScore,
    );
  }
}

class TripNotifier extends StateNotifier<TripState> {
  TripNotifier() : super(TripState());

  void setTrip(CityCost city, double budget, int days, String style) {
    final score = BudgetCalculator.calculateSurvivalScore(budget, days, city, style);
    state = state.copyWith(
      city: city,
      budget: budget,
      days: days,
      style: style,
      survivalScore: score,
    );
  }

  void updateCity(CityCost city) {
    final score = BudgetCalculator.calculateSurvivalScore(state.budget, state.days, city, state.style);
    state = state.copyWith(city: city, survivalScore: score);
  }

  void updateBudget(double budget) {
    if (state.city == null) {
      state = state.copyWith(budget: budget);
      return;
    }
    final score = BudgetCalculator.calculateSurvivalScore(budget, state.days, state.city!, state.style);
    state = state.copyWith(budget: budget, survivalScore: score);
  }

  void updateDays(int days) {
    if (state.city == null) {
      state = state.copyWith(days: days);
      return;
    }
    final score = BudgetCalculator.calculateSurvivalScore(state.budget, days, state.city!, state.style);
    state = state.copyWith(days: days, survivalScore: score);
  }

  void updateStyle(String style) {
    if (state.city == null) {
      state = state.copyWith(style: style);
      return;
    }
    final score = BudgetCalculator.calculateSurvivalScore(state.budget, state.days, state.city!, style);
    state = state.copyWith(style: style, survivalScore: score);
  }
}

final tripProvider = StateNotifierProvider<TripNotifier, TripState>((ref) {
  return TripNotifier();
});
