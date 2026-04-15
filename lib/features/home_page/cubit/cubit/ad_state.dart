part of 'ad_cubit.dart';

sealed class AdState {}

final class AdInitial extends AdState {}

final class AdVisible extends AdState {}

final class AdHidden extends AdState {}
