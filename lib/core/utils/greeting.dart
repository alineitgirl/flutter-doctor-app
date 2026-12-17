/// Время суток для приветствия на Главной.
enum GreetingPeriod { morning, day, evening, night }

/// 5–11 утро, 12–16 день, 17–22 вечер, остальное ночь.
GreetingPeriod greetingPeriod(DateTime now) => switch (now.hour) {
  >= 5 && < 12 => GreetingPeriod.morning,
  >= 12 && < 17 => GreetingPeriod.day,
  >= 17 && < 23 => GreetingPeriod.evening,
  _ => GreetingPeriod.night,
};
