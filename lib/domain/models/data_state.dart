part of '../models.dart';

@freezed
sealed class DataState<T> with _$DataState<T> {
  const DataState._();

  const factory DataState.loading() = LoadingDataState;
  const factory DataState.success(T data) = SuccessDataState;
  const factory DataState.error(String message) = ErrorDataState;
}
