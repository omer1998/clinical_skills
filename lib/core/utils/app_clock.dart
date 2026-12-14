/// Injectable source of the current time so time-based rules are testable.
class AppClock {
  const AppClock();

  DateTime now() => DateTime.now();
}
