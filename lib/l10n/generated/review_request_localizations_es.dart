// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'review_request_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class ReviewRequestLocalizationsEs extends ReviewRequestLocalizations {
  ReviewRequestLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get title => '¡Gracias por su apoyo!';

  @override
  String get desc =>
      '¡Gracias por usar nuestra aplicación! Si le gusta nuestra aplicación, por favor, califíquela. \\n\\nSus amables comentarios nos animan a seguir desarrollando la aplicación. \\n\\nAdemás, no dude en compartir sus opiniones y comentarios. Los utilizaremos para mejorar la aplicación y ofrecerle una mejor experiencia. \\n¡Gracias por su colaboración!';

  @override
  String get goReview => 'Calificar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get noMoreDisplay => 'No volver a mostrar';

  @override
  String get reviewCannotOpened =>
      'El acceso a la App Store ha fallado. Por favor, compruebe su conexión a internet e inténtelo de nuevo.';
}
