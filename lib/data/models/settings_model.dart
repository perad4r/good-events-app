class SettingsModel {
  final String hotline;
  final String zalo;
  final String facebook;
  final String facebookGroup;
  final String youtube;
  final String tiktok;
  final String instagram;

  const SettingsModel({
    required this.hotline,
    required this.zalo,
    this.facebook = '',
    this.facebookGroup = '',
    this.youtube = '',
    this.tiktok = '',
    this.instagram = '',
  });

  factory SettingsModel.fromJson(Map<String, dynamic> json) {
    String read(String key) => (json[key] as String?)?.trim() ?? '';

    return SettingsModel(
      hotline: read('hotline'),
      zalo: read('zalo'),
      facebook: read('facebook'),
      facebookGroup: read('facebook_group'),
      youtube: read('youtube'),
      tiktok: read('tiktok'),
      instagram: read('instagram'),
    );
  }

  Map<String, dynamic> toJson() => {
    'hotline': hotline,
    'zalo': zalo,
    'facebook': facebook,
    'facebook_group': facebookGroup,
    'youtube': youtube,
    'tiktok': tiktok,
    'instagram': instagram,
  };

  factory SettingsModel.empty() => const SettingsModel(hotline: '', zalo: '');
}
