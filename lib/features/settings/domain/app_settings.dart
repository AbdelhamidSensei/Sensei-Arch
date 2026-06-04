class AppSettings {
  const AppSettings({
    this.preferredHeight = 720,
    this.sponsorBlock = true,
    this.backgroundAudio = true,
  });

  final int preferredHeight; // 360/480/720/1080
  final bool sponsorBlock;
  final bool backgroundAudio;

  AppSettings copyWith({
    int? preferredHeight,
    bool? sponsorBlock,
    bool? backgroundAudio,
  }) =>
      AppSettings(
        preferredHeight: preferredHeight ?? this.preferredHeight,
        sponsorBlock: sponsorBlock ?? this.sponsorBlock,
        backgroundAudio: backgroundAudio ?? this.backgroundAudio,
      );
}
