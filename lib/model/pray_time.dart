class PrayTime {
  final String name;
  final String time;
  final String period;

  PrayTime({
    required this.name,
    required this.time,
    required this.period,
  });
}
List<PrayTime> prayTimes = [
  PrayTime(name: 'الضهر', time: '12:00', period: 'PM'),
  PrayTime(name: 'العصر', time: '04:38', period: 'PM'),
  PrayTime(name: 'المغرب', time: '06:45', period: 'PM'),
  PrayTime(name: 'العشاء', time: '08:15', period: 'PM'),
  PrayTime(name: 'الفجر', time: '05:30', period: 'AM'),
];