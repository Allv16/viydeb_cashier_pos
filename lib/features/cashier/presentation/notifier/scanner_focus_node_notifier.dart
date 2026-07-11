import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FocusNodeNotifier extends StateNotifier<FocusNode> {
  FocusNodeNotifier() : super(FocusNode());

  void requestFocus() {
    if (state.canRequestFocus) {
      state.requestFocus();
      print("[Dev's Debbug][${DateTime.now()}] FocusNodeNotifier requestFocus");
    }
  }

  void unFocus() {
    state.unfocus();
  }

  @override
  void dispose() {
    state.dispose();
    super.dispose();
  }
}

// Create a provider for the FocusNodeNotifier
final focusNodeProvider = StateNotifierProvider<FocusNodeNotifier, FocusNode>((
  ref,
) {
  return FocusNodeNotifier();
});
