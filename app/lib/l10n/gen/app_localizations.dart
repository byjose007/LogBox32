import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('es')];

  /// No description provided for @appTitle.
  ///
  /// In es, this message translates to:
  /// **'LogBox'**
  String get appTitle;

  /// No description provided for @navHome.
  ///
  /// In es, this message translates to:
  /// **'Inicio'**
  String get navHome;

  /// No description provided for @navLive.
  ///
  /// In es, this message translates to:
  /// **'En vivo'**
  String get navLive;

  /// No description provided for @navTrips.
  ///
  /// In es, this message translates to:
  /// **'Viajes'**
  String get navTrips;

  /// No description provided for @navHealth.
  ///
  /// In es, this message translates to:
  /// **'Salud'**
  String get navHealth;

  /// No description provided for @navMore.
  ///
  /// In es, this message translates to:
  /// **'Más'**
  String get navMore;

  /// No description provided for @welcomeTitle.
  ///
  /// In es, this message translates to:
  /// **'Bienvenido a LogBox'**
  String get welcomeTitle;

  /// No description provided for @welcomeBody.
  ///
  /// In es, this message translates to:
  /// **'LogBox lee los datos de tu vehículo a través del equipo conectado al puerto OBD y te avisa cuando algo no va bien. Solo lee: nunca modifica nada en el vehículo.'**
  String get welcomeBody;

  /// No description provided for @permBluetooth.
  ///
  /// In es, this message translates to:
  /// **'Bluetooth'**
  String get permBluetooth;

  /// No description provided for @permBluetoothWhy.
  ///
  /// In es, this message translates to:
  /// **'Para hablar con el equipo LogBox.'**
  String get permBluetoothWhy;

  /// No description provided for @permLocation.
  ///
  /// In es, this message translates to:
  /// **'Ubicación'**
  String get permLocation;

  /// No description provided for @permLocationWhy.
  ///
  /// In es, this message translates to:
  /// **'Para dibujar la ruta de tus viajes, también en segundo plano.'**
  String get permLocationWhy;

  /// No description provided for @permNotifications.
  ///
  /// In es, this message translates to:
  /// **'Notificaciones'**
  String get permNotifications;

  /// No description provided for @permNotificationsWhy.
  ///
  /// In es, this message translates to:
  /// **'Para avisarte de alertas aunque no tengas la app abierta.'**
  String get permNotificationsWhy;

  /// No description provided for @grant.
  ///
  /// In es, this message translates to:
  /// **'Permitir'**
  String get grant;

  /// No description provided for @granted.
  ///
  /// In es, this message translates to:
  /// **'Concedido'**
  String get granted;

  /// No description provided for @continueLabel.
  ///
  /// In es, this message translates to:
  /// **'Continuar'**
  String get continueLabel;

  /// No description provided for @skip.
  ///
  /// In es, this message translates to:
  /// **'Omitir'**
  String get skip;

  /// No description provided for @cancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In es, this message translates to:
  /// **'Borrar'**
  String get delete;

  /// No description provided for @close.
  ///
  /// In es, this message translates to:
  /// **'Cerrar'**
  String get close;

  /// No description provided for @retry.
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get retry;

  /// No description provided for @edit.
  ///
  /// In es, this message translates to:
  /// **'Editar'**
  String get edit;

  /// No description provided for @add.
  ///
  /// In es, this message translates to:
  /// **'Añadir'**
  String get add;

  /// No description provided for @pairTitle.
  ///
  /// In es, this message translates to:
  /// **'Vincular equipo'**
  String get pairTitle;

  /// No description provided for @pairScanning.
  ///
  /// In es, this message translates to:
  /// **'Buscando equipos LogBox cercanos…'**
  String get pairScanning;

  /// No description provided for @pairNone.
  ///
  /// In es, this message translates to:
  /// **'No se encontró ningún equipo. Comprueba que el equipo tiene corriente y está cerca.'**
  String get pairNone;

  /// No description provided for @pairPasskeyHint.
  ///
  /// In es, this message translates to:
  /// **'Al conectar, el teléfono pedirá una clave de 6 dígitos: es la que muestra el equipo por el puerto serie en el primer arranque (o la etiqueta del equipo).'**
  String get pairPasskeyHint;

  /// No description provided for @pairConnect.
  ///
  /// In es, this message translates to:
  /// **'Conectar'**
  String get pairConnect;

  /// No description provided for @pairDemo.
  ///
  /// In es, this message translates to:
  /// **'Probar sin equipo (demostración)'**
  String get pairDemo;

  /// No description provided for @pairScanAgain.
  ///
  /// In es, this message translates to:
  /// **'Buscar de nuevo'**
  String get pairScanAgain;

  /// No description provided for @vehicleTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu vehículo'**
  String get vehicleTitle;

  /// No description provided for @vehicleName.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get vehicleName;

  /// No description provided for @vehicleMake.
  ///
  /// In es, this message translates to:
  /// **'Marca'**
  String get vehicleMake;

  /// No description provided for @vehicleModel.
  ///
  /// In es, this message translates to:
  /// **'Modelo'**
  String get vehicleModel;

  /// No description provided for @vehicleYear.
  ///
  /// In es, this message translates to:
  /// **'Año'**
  String get vehicleYear;

  /// No description provided for @vehicleOdometer.
  ///
  /// In es, this message translates to:
  /// **'Kilometraje actual (km)'**
  String get vehicleOdometer;

  /// No description provided for @vehicleTank.
  ///
  /// In es, this message translates to:
  /// **'Capacidad del tanque (L)'**
  String get vehicleTank;

  /// No description provided for @vehicleFuelPrice.
  ///
  /// In es, this message translates to:
  /// **'Precio del combustible (USD/galón)'**
  String get vehicleFuelPrice;

  /// No description provided for @linkConnected.
  ///
  /// In es, this message translates to:
  /// **'Conectado'**
  String get linkConnected;

  /// No description provided for @linkConnecting.
  ///
  /// In es, this message translates to:
  /// **'Conectando…'**
  String get linkConnecting;

  /// No description provided for @linkDisconnected.
  ///
  /// In es, this message translates to:
  /// **'Sin conexión'**
  String get linkDisconnected;

  /// No description provided for @linkDemo.
  ///
  /// In es, this message translates to:
  /// **'Demostración'**
  String get linkDemo;

  /// No description provided for @elmOk.
  ///
  /// In es, this message translates to:
  /// **'ELM327 conectado'**
  String get elmOk;

  /// No description provided for @elmMissing.
  ///
  /// In es, this message translates to:
  /// **'El equipo no encuentra el ELM327'**
  String get elmMissing;

  /// No description provided for @ecuAsleep.
  ///
  /// In es, this message translates to:
  /// **'Motor apagado'**
  String get ecuAsleep;

  /// No description provided for @homeHealth.
  ///
  /// In es, this message translates to:
  /// **'Salud del vehículo'**
  String get homeHealth;

  /// No description provided for @homeAlerts.
  ///
  /// In es, this message translates to:
  /// **'Alertas activas'**
  String get homeAlerts;

  /// No description provided for @homeNoAlerts.
  ///
  /// In es, this message translates to:
  /// **'Sin alertas. Todo en orden.'**
  String get homeNoAlerts;

  /// No description provided for @homeLastTrip.
  ///
  /// In es, this message translates to:
  /// **'Último viaje'**
  String get homeLastTrip;

  /// No description provided for @homeNoTrips.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay viajes.'**
  String get homeNoTrips;

  /// No description provided for @homeDtcs.
  ///
  /// In es, this message translates to:
  /// **'Códigos de avería'**
  String get homeDtcs;

  /// No description provided for @homeMaintenance.
  ///
  /// In es, this message translates to:
  /// **'Mantenimiento próximo'**
  String get homeMaintenance;

  /// No description provided for @liveNoData.
  ///
  /// In es, this message translates to:
  /// **'Esperando datos del vehículo…'**
  String get liveNoData;

  /// No description provided for @liveTripFuel.
  ///
  /// In es, this message translates to:
  /// **'Consumo del viaje'**
  String get liveTripFuel;

  /// No description provided for @liveUpdated.
  ///
  /// In es, this message translates to:
  /// **'Actualizado {time}'**
  String liveUpdated(String time);

  /// No description provided for @tripsTitle.
  ///
  /// In es, this message translates to:
  /// **'Viajes'**
  String get tripsTitle;

  /// No description provided for @tripScore.
  ///
  /// In es, this message translates to:
  /// **'Puntuación'**
  String get tripScore;

  /// No description provided for @tripDistance.
  ///
  /// In es, this message translates to:
  /// **'Distancia'**
  String get tripDistance;

  /// No description provided for @tripDuration.
  ///
  /// In es, this message translates to:
  /// **'Duración'**
  String get tripDuration;

  /// No description provided for @tripMaxSpeed.
  ///
  /// In es, this message translates to:
  /// **'Velocidad máx.'**
  String get tripMaxSpeed;

  /// No description provided for @tripFuel.
  ///
  /// In es, this message translates to:
  /// **'Combustible'**
  String get tripFuel;

  /// No description provided for @tripIdle.
  ///
  /// In es, this message translates to:
  /// **'Ralentí'**
  String get tripIdle;

  /// No description provided for @tripMaxCoolant.
  ///
  /// In es, this message translates to:
  /// **'Temp. máx.'**
  String get tripMaxCoolant;

  /// No description provided for @tripInProgress.
  ///
  /// In es, this message translates to:
  /// **'En curso'**
  String get tripInProgress;

  /// No description provided for @tripHarshAccel.
  ///
  /// In es, this message translates to:
  /// **'Acelerones'**
  String get tripHarshAccel;

  /// No description provided for @tripHarshBrake.
  ///
  /// In es, this message translates to:
  /// **'Frenadas bruscas'**
  String get tripHarshBrake;

  /// No description provided for @tripColdRpm.
  ///
  /// In es, this message translates to:
  /// **'Acelerones en frío'**
  String get tripColdRpm;

  /// No description provided for @tripOverspeed.
  ///
  /// In es, this message translates to:
  /// **'Min. sobre el límite'**
  String get tripOverspeed;

  /// No description provided for @tripIdleOver.
  ///
  /// In es, this message translates to:
  /// **'Min. de ralentí de más'**
  String get tripIdleOver;

  /// No description provided for @tripNoRoute.
  ///
  /// In es, this message translates to:
  /// **'Sin ruta GPS para este viaje.'**
  String get tripNoRoute;

  /// No description provided for @tripCost.
  ///
  /// In es, this message translates to:
  /// **'Costo aprox.'**
  String get tripCost;

  /// No description provided for @healthTitle.
  ///
  /// In es, this message translates to:
  /// **'Salud por sistemas'**
  String get healthTitle;

  /// No description provided for @healthScore.
  ///
  /// In es, this message translates to:
  /// **'Puntuación'**
  String get healthScore;

  /// No description provided for @healthNoData.
  ///
  /// In es, this message translates to:
  /// **'Sin datos'**
  String get healthNoData;

  /// No description provided for @healthOk.
  ///
  /// In es, this message translates to:
  /// **'Bien'**
  String get healthOk;

  /// No description provided for @healthWatch.
  ///
  /// In es, this message translates to:
  /// **'Vigilar'**
  String get healthWatch;

  /// No description provided for @healthBad.
  ///
  /// In es, this message translates to:
  /// **'Revisar'**
  String get healthBad;

  /// No description provided for @dtcTitle.
  ///
  /// In es, this message translates to:
  /// **'Códigos de avería'**
  String get dtcTitle;

  /// No description provided for @dtcRead.
  ///
  /// In es, this message translates to:
  /// **'Leer códigos'**
  String get dtcRead;

  /// No description provided for @dtcClear.
  ///
  /// In es, this message translates to:
  /// **'Borrar códigos'**
  String get dtcClear;

  /// No description provided for @dtcNone.
  ///
  /// In es, this message translates to:
  /// **'No hay códigos de avería.'**
  String get dtcNone;

  /// No description provided for @dtcMilOn.
  ///
  /// In es, this message translates to:
  /// **'Testigo de avería encendido'**
  String get dtcMilOn;

  /// No description provided for @dtcPending.
  ///
  /// In es, this message translates to:
  /// **'Pendiente'**
  String get dtcPending;

  /// No description provided for @dtcStored.
  ///
  /// In es, this message translates to:
  /// **'Confirmado'**
  String get dtcStored;

  /// No description provided for @dtcPermanent.
  ///
  /// In es, this message translates to:
  /// **'Permanente'**
  String get dtcPermanent;

  /// No description provided for @dtcCauses.
  ///
  /// In es, this message translates to:
  /// **'Causas frecuentes'**
  String get dtcCauses;

  /// No description provided for @dtcNext.
  ///
  /// In es, this message translates to:
  /// **'Qué hacer'**
  String get dtcNext;

  /// No description provided for @dtcFreeze.
  ///
  /// In es, this message translates to:
  /// **'Datos al detectarse'**
  String get dtcFreeze;

  /// No description provided for @dtcHistory.
  ///
  /// In es, this message translates to:
  /// **'Historial'**
  String get dtcHistory;

  /// No description provided for @dtcClearConfirm.
  ///
  /// In es, this message translates to:
  /// **'Borrar los códigos apaga el testigo y reinicia los monitores de emisiones. Si la causa sigue, volverán a aparecer. Hazlo con el motor apagado y el contacto puesto. ¿Continuar?'**
  String get dtcClearConfirm;

  /// No description provided for @dtcCleared.
  ///
  /// In es, this message translates to:
  /// **'Códigos borrados'**
  String get dtcCleared;

  /// No description provided for @readinessTitle.
  ///
  /// In es, this message translates to:
  /// **'Monitores de emisiones'**
  String get readinessTitle;

  /// No description provided for @alertsTitle.
  ///
  /// In es, this message translates to:
  /// **'Alertas'**
  String get alertsTitle;

  /// No description provided for @alertsOpen.
  ///
  /// In es, this message translates to:
  /// **'Activas'**
  String get alertsOpen;

  /// No description provided for @alertsHistory.
  ///
  /// In es, this message translates to:
  /// **'Historial'**
  String get alertsHistory;

  /// No description provided for @alertMeaning.
  ///
  /// In es, this message translates to:
  /// **'Qué significa'**
  String get alertMeaning;

  /// No description provided for @alertAction.
  ///
  /// In es, this message translates to:
  /// **'Qué hacer'**
  String get alertAction;

  /// No description provided for @alertCanDrive.
  ///
  /// In es, this message translates to:
  /// **'¿Puedo conducir?'**
  String get alertCanDrive;

  /// No description provided for @alertSourceDevice.
  ///
  /// In es, this message translates to:
  /// **'Detectada por el equipo'**
  String get alertSourceDevice;

  /// No description provided for @alertSourceApp.
  ///
  /// In es, this message translates to:
  /// **'Detectada por la app'**
  String get alertSourceApp;

  /// No description provided for @maintTitle.
  ///
  /// In es, this message translates to:
  /// **'Mantenimiento'**
  String get maintTitle;

  /// No description provided for @maintDone.
  ///
  /// In es, this message translates to:
  /// **'Marcar como hecho'**
  String get maintDone;

  /// No description provided for @maintKmLeft.
  ///
  /// In es, this message translates to:
  /// **'{km} km restantes'**
  String maintKmLeft(String km);

  /// No description provided for @maintDaysLeft.
  ///
  /// In es, this message translates to:
  /// **'{days} días'**
  String maintDaysLeft(String days);

  /// No description provided for @maintOverdue.
  ///
  /// In es, this message translates to:
  /// **'Vencido'**
  String get maintOverdue;

  /// No description provided for @maintDueSoon.
  ///
  /// In es, this message translates to:
  /// **'Pronto'**
  String get maintDueSoon;

  /// No description provided for @maintOk.
  ///
  /// In es, this message translates to:
  /// **'Al día'**
  String get maintOk;

  /// No description provided for @maintUnknown.
  ///
  /// In es, this message translates to:
  /// **'Sin registro'**
  String get maintUnknown;

  /// No description provided for @maintCost.
  ///
  /// In es, this message translates to:
  /// **'Costo (USD)'**
  String get maintCost;

  /// No description provided for @maintNotes.
  ///
  /// In es, this message translates to:
  /// **'Notas'**
  String get maintNotes;

  /// No description provided for @taskOil.
  ///
  /// In es, this message translates to:
  /// **'Cambio de aceite y filtro'**
  String get taskOil;

  /// No description provided for @taskAirFilter.
  ///
  /// In es, this message translates to:
  /// **'Filtro de aire'**
  String get taskAirFilter;

  /// No description provided for @taskSparkPlugs.
  ///
  /// In es, this message translates to:
  /// **'Bujías'**
  String get taskSparkPlugs;

  /// No description provided for @taskCoolant.
  ///
  /// In es, this message translates to:
  /// **'Refrigerante'**
  String get taskCoolant;

  /// No description provided for @taskBrakes.
  ///
  /// In es, this message translates to:
  /// **'Frenos'**
  String get taskBrakes;

  /// No description provided for @taskTimingBelt.
  ///
  /// In es, this message translates to:
  /// **'Banda de distribución'**
  String get taskTimingBelt;

  /// No description provided for @costsTitle.
  ///
  /// In es, this message translates to:
  /// **'Combustible y gastos'**
  String get costsTitle;

  /// No description provided for @fuelAdd.
  ///
  /// In es, this message translates to:
  /// **'Registrar tanqueo'**
  String get fuelAdd;

  /// No description provided for @fuelLiters.
  ///
  /// In es, this message translates to:
  /// **'Litros'**
  String get fuelLiters;

  /// No description provided for @fuelGallons.
  ///
  /// In es, this message translates to:
  /// **'Galones'**
  String get fuelGallons;

  /// No description provided for @fuelTotal.
  ///
  /// In es, this message translates to:
  /// **'Total pagado (USD)'**
  String get fuelTotal;

  /// No description provided for @fuelFull.
  ///
  /// In es, this message translates to:
  /// **'Tanque lleno'**
  String get fuelFull;

  /// No description provided for @fuelOdometer.
  ///
  /// In es, this message translates to:
  /// **'Kilometraje'**
  String get fuelOdometer;

  /// No description provided for @fuelK.
  ///
  /// In es, this message translates to:
  /// **'Factor de calibración: {k}'**
  String fuelK(String k);

  /// No description provided for @fuelKmPerGal.
  ///
  /// In es, this message translates to:
  /// **'km/galón'**
  String get fuelKmPerGal;

  /// No description provided for @fuelMonth.
  ///
  /// In es, this message translates to:
  /// **'Este mes'**
  String get fuelMonth;

  /// No description provided for @fuelCalibrated.
  ///
  /// In es, this message translates to:
  /// **'Calibración actualizada'**
  String get fuelCalibrated;

  /// No description provided for @moreTitle.
  ///
  /// In es, this message translates to:
  /// **'Más'**
  String get moreTitle;

  /// No description provided for @settingsTitle.
  ///
  /// In es, this message translates to:
  /// **'Ajustes'**
  String get settingsTitle;

  /// No description provided for @settingsDevice.
  ///
  /// In es, this message translates to:
  /// **'Equipo'**
  String get settingsDevice;

  /// No description provided for @settingsElm.
  ///
  /// In es, this message translates to:
  /// **'ELM327'**
  String get settingsElm;

  /// No description provided for @settingsElmName.
  ///
  /// In es, this message translates to:
  /// **'Nombre Bluetooth del ELM327'**
  String get settingsElmName;

  /// No description provided for @settingsElmMac.
  ///
  /// In es, this message translates to:
  /// **'MAC del ELM327 (opcional)'**
  String get settingsElmMac;

  /// No description provided for @settingsElmPin.
  ///
  /// In es, this message translates to:
  /// **'PIN del ELM327'**
  String get settingsElmPin;

  /// No description provided for @settingsThresholds.
  ///
  /// In es, this message translates to:
  /// **'Umbrales'**
  String get settingsThresholds;

  /// No description provided for @settingsTempWarn.
  ///
  /// In es, this message translates to:
  /// **'Temperatura de aviso (°C)'**
  String get settingsTempWarn;

  /// No description provided for @settingsTempCrit.
  ///
  /// In es, this message translates to:
  /// **'Temperatura crítica (°C)'**
  String get settingsTempCrit;

  /// No description provided for @settingsSpeedLimit.
  ///
  /// In es, this message translates to:
  /// **'Límite de velocidad (km/h)'**
  String get settingsSpeedLimit;

  /// No description provided for @settingsBuzzer.
  ///
  /// In es, this message translates to:
  /// **'Zumbador del equipo'**
  String get settingsBuzzer;

  /// No description provided for @settingsSim.
  ///
  /// In es, this message translates to:
  /// **'Escenario del simulador'**
  String get settingsSim;

  /// No description provided for @settingsSend.
  ///
  /// In es, this message translates to:
  /// **'Enviar al equipo'**
  String get settingsSend;

  /// No description provided for @settingsSent.
  ///
  /// In es, this message translates to:
  /// **'Configuración enviada'**
  String get settingsSent;

  /// No description provided for @settingsFirmware.
  ///
  /// In es, this message translates to:
  /// **'Actualizar firmware'**
  String get settingsFirmware;

  /// No description provided for @settingsForget.
  ///
  /// In es, this message translates to:
  /// **'Olvidar equipo'**
  String get settingsForget;

  /// No description provided for @settingsForgetConfirm.
  ///
  /// In es, this message translates to:
  /// **'Se desconectará y tendrás que vincularlo de nuevo. En iPhone, borra también «LogBox» en Ajustes → Bluetooth.'**
  String get settingsForgetConfirm;

  /// No description provided for @settingsReboot.
  ///
  /// In es, this message translates to:
  /// **'Reiniciar equipo'**
  String get settingsReboot;

  /// No description provided for @settingsSync.
  ///
  /// In es, this message translates to:
  /// **'Descargar registro'**
  String get settingsSync;

  /// No description provided for @settingsSynced.
  ///
  /// In es, this message translates to:
  /// **'{n} registros descargados'**
  String settingsSynced(int n);

  /// No description provided for @settingsInfo.
  ///
  /// In es, this message translates to:
  /// **'Información'**
  String get settingsInfo;

  /// No description provided for @settingsFw.
  ///
  /// In es, this message translates to:
  /// **'Firmware'**
  String get settingsFw;

  /// No description provided for @settingsProtocol.
  ///
  /// In es, this message translates to:
  /// **'Protocolo OBD'**
  String get settingsProtocol;

  /// No description provided for @settingsExport.
  ///
  /// In es, this message translates to:
  /// **'Exportar datos (CSV)'**
  String get settingsExport;

  /// No description provided for @otaPick.
  ///
  /// In es, this message translates to:
  /// **'Elegir archivo .lbfw'**
  String get otaPick;

  /// No description provided for @otaInvalid.
  ///
  /// In es, this message translates to:
  /// **'Archivo de firmware no válido'**
  String get otaInvalid;

  /// No description provided for @otaProgress.
  ///
  /// In es, this message translates to:
  /// **'Enviando… {pct} %'**
  String otaProgress(String pct);

  /// No description provided for @otaDone.
  ///
  /// In es, this message translates to:
  /// **'Firmware enviado. El equipo se reiniciará y confirmará la versión.'**
  String get otaDone;

  /// No description provided for @otaWarning.
  ///
  /// In es, this message translates to:
  /// **'No apagues el vehículo ni te alejes del equipo durante la actualización.'**
  String get otaWarning;

  /// No description provided for @errorGeneric.
  ///
  /// In es, this message translates to:
  /// **'Algo salió mal: {msg}'**
  String errorGeneric(String msg);

  /// No description provided for @notConnected.
  ///
  /// In es, this message translates to:
  /// **'Conecta el equipo para hacer esto.'**
  String get notConnected;

  /// No description provided for @notifChannel.
  ///
  /// In es, this message translates to:
  /// **'Alertas del vehículo'**
  String get notifChannel;

  /// No description provided for @bgTitle.
  ///
  /// In es, this message translates to:
  /// **'LogBox conectado'**
  String get bgTitle;

  /// No description provided for @bgText.
  ///
  /// In es, this message translates to:
  /// **'Registrando datos del vehículo'**
  String get bgText;

  /// No description provided for @settingsObdProtocol.
  ///
  /// In es, this message translates to:
  /// **'Protocolo OBD'**
  String get settingsObdProtocol;

  /// No description provided for @settingsObdProtocolHelp.
  ///
  /// In es, this message translates to:
  /// **'Automático detecta y guarda el protocolo. Si el panel muestra «Motor apagado» con el motor en marcha, elige el de tu vehículo (RAV4 anteriores a 2008: ISO 9141-2 o KWP2000).'**
  String get settingsObdProtocolHelp;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
