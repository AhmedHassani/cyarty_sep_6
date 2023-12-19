import "dart:async";

import "package:flutter/material.dart";
import "package:freezed_annotation/freezed_annotation.dart";

part "count_down_controller.freezed.dart";
part "count_down_controller.g.dart";

@freezed
sealed class CountDownValue with _$CountDownValue {
  const factory CountDownValue.inProgress(Duration duration) =
      CountDownValueValueInProgress;
  const factory CountDownValue.finished() = CountDownValueValueFinished;

  factory CountDownValue.fromJson(Map<String, dynamic> json) =>
      _$CountDownValueFromJson(json);
}

extension DurationFormat on Duration {
  String format(String locale) {
    final duration = this;
    final years = duration.inDays ~/ 365;
    final months = (duration.inDays % 365) ~/ 30;
    final days = duration.inDays % 30;
    final hours = duration.inHours % 24;
    final minutes = duration.inMinutes % 60;
    final seconds = duration.inSeconds % 60;

    final dateParts = <String>[];
    final isArabic = locale.toLowerCase() == "ar";
    if (years > 0) dateParts.add("$years ${isArabic ? "سنة" : "y"}");
    if (months > 0) dateParts.add("$months ${isArabic ? "شهر" : "m"}");
    if (days > 0) dateParts.add("$days ${isArabic ? "يوم" : "d"}");

    final timeParts = <String>[];
    if (hours > 0) timeParts.add(hours.toString().padLeft(2, "0"));
    if (minutes > 0) timeParts.add(minutes.toString().padLeft(2, "0"));
    if (seconds > 0) timeParts.add(seconds.toString().padLeft(2, "0"));

    String formatted = "";

    if (dateParts.isNotEmpty) {
      formatted += dateParts.join(isArabic ? " و " : " ");
    }

    if (dateParts.isNotEmpty && timeParts.isNotEmpty) {
      formatted += isArabic ? " و " : " ";
    }

    if (timeParts.isNotEmpty){
      formatted += timeParts.join(":");
    }
    
    return formatted.isEmpty ? "0" : formatted;
  }
}

class CountDownController extends ValueNotifier<CountDownValue> {
  final Duration duration;

  CountDownController({required this.duration})
      : super(CountDownValue.inProgress(duration)) {
    _startCountDown(duration);
  }

  Timer? _timer;

  void _startCountDown(Duration duration) {
    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (duration.inSeconds == 0) {
          value = const CountDownValue.finished();
          timer.cancel();
        } else {
          value = CountDownValue.inProgress(duration);
          duration -= const Duration(seconds: 1);
        }
      },
    );
  }

  void restart() {
    _timer?.cancel();
    _startCountDown(duration);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
