import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Uygulama yalnızca Türkçedir. Flutter'ın hazır bileşenlerinde görünen ya da
/// ekran okuyucunun söylediği metinlerin Türkçe karşılıkları buradadır.
const Locale appLocale = Locale('tr', 'TR');

const List<LocalizationsDelegate<dynamic>> appLocalizationsDelegates = [
  _TrDelegate<MaterialLocalizations>(_TrMaterialLocalizations()),
  _TrDelegate<CupertinoLocalizations>(_TrCupertinoLocalizations()),
  _TrDelegate<WidgetsLocalizations>(DefaultWidgetsLocalizations()),
];

class _TrDelegate<T> extends LocalizationsDelegate<T> {
  final T localizations;

  const _TrDelegate(this.localizations);

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'tr';

  @override
  Future<T> load(Locale locale) => SynchronousFuture<T>(localizations);

  @override
  bool shouldReload(_TrDelegate<T> old) => false;
}

class _TrMaterialLocalizations extends DefaultMaterialLocalizations {
  const _TrMaterialLocalizations();

  @override
  String get backButtonTooltip => 'Geri';
  @override
  String get closeButtonTooltip => 'Kapat';
  @override
  String get closeButtonLabel => 'Kapat';
  @override
  String get cancelButtonLabel => 'İptal';
  @override
  String get okButtonLabel => 'Tamam';
  @override
  String get copyButtonLabel => 'Kopyala';
  @override
  String get cutButtonLabel => 'Kes';
  @override
  String get pasteButtonLabel => 'Yapıştır';
  @override
  String get selectAllButtonLabel => 'Tümünü seç';
  @override
  String get deleteButtonTooltip => 'Sil';
  @override
  String get moreButtonTooltip => 'Diğer';
  @override
  String get showMenuTooltip => 'Menüyü göster';
  @override
  String get modalBarrierDismissLabel => 'Kapat';
  @override
  String get scrimLabel => 'Arka plan';
  @override
  String get bottomSheetLabel => 'Alt pencere';
  @override
  String get dialogLabel => 'Pencere';
  @override
  String get alertDialogLabel => 'Uyarı';
  @override
  String get licensesPageTitle => 'Lisanslar';
  @override
  String get viewLicensesButtonLabel => 'Lisansları göster';
  @override
  String licensesPackageDetailText(int licenseCount) => '$licenseCount lisans';
  @override
  String tabLabel({required int tabIndex, required int tabCount}) =>
      'Sekme $tabIndex / $tabCount';
}

class _TrCupertinoLocalizations extends DefaultCupertinoLocalizations {
  const _TrCupertinoLocalizations();

  @override
  String get copyButtonLabel => 'Kopyala';
  @override
  String get cutButtonLabel => 'Kes';
  @override
  String get pasteButtonLabel => 'Yapıştır';
  @override
  String get selectAllButtonLabel => 'Tümünü Seç';
  @override
  String get modalBarrierDismissLabel => 'Kapat';
  @override
  String get backButtonLabel => 'Geri';
  @override
  String get cancelButtonLabel => 'İptal';
}
