import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class BottomNavState extends Equatable {
  const BottomNavState({
    this.index = 0,
    this.isLoading = false,
    this.pages = const [],
  });

  final int index;
  final List<Widget> pages;
  final bool isLoading;

  BottomNavState copyWith({int? index, List<Widget>? pages, bool? isLoading}) {
    return BottomNavState(
      isLoading: isLoading ?? this.isLoading,
      index: index ?? this.index,
      pages: pages ?? this.pages,
    );
  }

  @override
  List<Object?> get props => [index, pages, isLoading];
}

class Error extends BottomNavState {
  const Error({required this.errorMessage});

  final String errorMessage;
}
