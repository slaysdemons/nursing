class AppConstants {
  // App Info
  static const String appName = 'Nursing App';
  static const String appVersion = '1.0.0';

  // Database
  static const String databaseName = 'nursing_app.db';
  static const int databaseVersion = 2;

  // Tablas
  static const String tableDiagnoses = 'diagnoses';
  static const String tableNOC = 'noc';
  static const String tableNIC = 'nic';
  static const String tableMedications = 'medications';
  static const String tableVaccines = 'vaccines';
  static const String tableInsulin = 'insulin';
  static const String tableCalculationHistory = 'calculation_history';
  static const String tableScaleResults = 'scale_results';
  static const String tableUsers = 'users';

  // SharedPreferences Keys
  static const String keyIsLoggedIn = 'is_logged_in';
  static const String keyUserId = 'user_id';
  static const String keyUserName = 'user_name';

  // Tipos de medicamentos
  static const List<String> medicationTypes = [
    'Analgésicos',
    'Antibiótico Analgésico',
    'Antiemético',
    'Antibióticos',
    'Espasmolíticos',
    'Antihistamínicos',
    'Cortico esteroides',
    'Diurético',
    'Antiviral',
    'Anti fúngico',
    'Antiepiléptico',
  ];

  // Tipos de calculadoras
  static const String calcDose = 'dose';
  static const String calcDrip = 'drip';
  static const String calcDeliveryDate = 'delivery_date';
  static const String calcBMI = 'bmi';
  static const String calcMAP = 'map';
  static const String calcInsensibleLosses = 'insensible_losses';

  // Escalas
  static const String scaleGlasgow = 'glasgow';
  static const String scaleRASS = 'rass';
  static const String scaleVAS = 'vas';
  static const String scaleBorg = 'borg';
  static const String scaleApgar = 'apgar';
  static const String scaleFLACC = 'flacc';
  static const String scaleDenver = 'denver';
  static const String scaleCapurro = 'capurro';
  static const String scaleBishop = 'bishop';
  static const String scaleBiophysical = 'biophysical';
  static const String scaleEPS = 'eps';

  // Mensajes
  static const String msgLoginSuccess = 'Inicio de sesión exitoso';
  static const String msgLoginError = 'Credenciales incorrectas';
  static const String msgRegisterSuccess = 'Registro exitoso';
  static const String msgRegisterError = 'Error al registrar usuario';
  static const String msgFieldRequired = 'Este campo es requerido';
  static const String msgEmailInvalid = 'Email inválido';
  static const String msgPasswordShort =
      'La contraseña debe tener al menos 6 caracteres';
}
