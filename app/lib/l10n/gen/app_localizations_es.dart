// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'LogBox';

  @override
  String get navHome => 'Inicio';

  @override
  String get navLive => 'En vivo';

  @override
  String get navTrips => 'Viajes';

  @override
  String get navHealth => 'Salud';

  @override
  String get navMore => 'Más';

  @override
  String get welcomeTitle => 'Bienvenido a LogBox';

  @override
  String get welcomeBody =>
      'LogBox lee los datos de tu vehículo a través del equipo conectado al puerto OBD y te avisa cuando algo no va bien. Solo lee: nunca modifica nada en el vehículo.';

  @override
  String get permBluetooth => 'Bluetooth';

  @override
  String get permBluetoothWhy => 'Para hablar con el equipo LogBox.';

  @override
  String get permLocation => 'Ubicación';

  @override
  String get permLocationWhy => 'Para dibujar la ruta de tus viajes, también en segundo plano.';

  @override
  String get permNotifications => 'Notificaciones';

  @override
  String get permNotificationsWhy => 'Para avisarte de alertas aunque no tengas la app abierta.';

  @override
  String get grant => 'Permitir';

  @override
  String get granted => 'Concedido';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get skip => 'Omitir';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Guardar';

  @override
  String get delete => 'Borrar';

  @override
  String get close => 'Cerrar';

  @override
  String get retry => 'Reintentar';

  @override
  String get edit => 'Editar';

  @override
  String get add => 'Añadir';

  @override
  String get pairTitle => 'Vincular equipo';

  @override
  String get pairScanning => 'Buscando equipos LogBox cercanos…';

  @override
  String get pairNone => 'No se encontró ningún equipo. Comprueba que el equipo tiene corriente y está cerca.';

  @override
  String get pairPasskeyHint =>
      'Al conectar, el teléfono pedirá una clave de 6 dígitos: es la que muestra el equipo por el puerto serie en el primer arranque (o la etiqueta del equipo).';

  @override
  String get pairConnect => 'Conectar';

  @override
  String get pairDemo => 'Probar sin equipo (demostración)';

  @override
  String get pairScanAgain => 'Buscar de nuevo';

  @override
  String get vehicleTitle => 'Tu vehículo';

  @override
  String get vehicleName => 'Nombre';

  @override
  String get vehicleMake => 'Marca';

  @override
  String get vehicleModel => 'Modelo';

  @override
  String get vehicleYear => 'Año';

  @override
  String get vehicleOdometer => 'Kilometraje actual (km)';

  @override
  String get vehicleTank => 'Capacidad del tanque (L)';

  @override
  String get vehicleFuelPrice => 'Precio del combustible (USD/galón)';

  @override
  String get linkConnected => 'Conectado';

  @override
  String get linkConnecting => 'Conectando…';

  @override
  String get linkDisconnected => 'Sin conexión';

  @override
  String get linkDemo => 'Demostración';

  @override
  String get elmOk => 'ELM327 conectado';

  @override
  String get elmMissing => 'El equipo no encuentra el ELM327';

  @override
  String get ecuAsleep => 'Motor apagado';

  @override
  String get homeHealth => 'Salud del vehículo';

  @override
  String get homeAlerts => 'Alertas activas';

  @override
  String get homeNoAlerts => 'Sin alertas. Todo en orden.';

  @override
  String get homeLastTrip => 'Último viaje';

  @override
  String get homeNoTrips => 'Aún no hay viajes.';

  @override
  String get homeDtcs => 'Códigos de avería';

  @override
  String get homeMaintenance => 'Mantenimiento próximo';

  @override
  String get liveNoData => 'Esperando datos del vehículo…';

  @override
  String get liveTripFuel => 'Consumo del viaje';

  @override
  String liveUpdated(String time) {
    return 'Actualizado $time';
  }

  @override
  String get tripsTitle => 'Viajes';

  @override
  String get tripScore => 'Puntuación';

  @override
  String get tripDistance => 'Distancia';

  @override
  String get tripDuration => 'Duración';

  @override
  String get tripMaxSpeed => 'Velocidad máx.';

  @override
  String get tripFuel => 'Combustible';

  @override
  String get tripIdle => 'Ralentí';

  @override
  String get tripMaxCoolant => 'Temp. máx.';

  @override
  String get tripInProgress => 'En curso';

  @override
  String get tripHarshAccel => 'Acelerones';

  @override
  String get tripHarshBrake => 'Frenadas bruscas';

  @override
  String get tripColdRpm => 'Acelerones en frío';

  @override
  String get tripOverspeed => 'Min. sobre el límite';

  @override
  String get tripIdleOver => 'Min. de ralentí de más';

  @override
  String get tripNoRoute => 'Sin ruta GPS para este viaje.';

  @override
  String get tripCost => 'Costo aprox.';

  @override
  String get healthTitle => 'Salud por sistemas';

  @override
  String get healthScore => 'Puntuación';

  @override
  String get healthNoData => 'Sin datos';

  @override
  String get healthOk => 'Bien';

  @override
  String get healthWatch => 'Vigilar';

  @override
  String get healthBad => 'Revisar';

  @override
  String get dtcTitle => 'Códigos de avería';

  @override
  String get dtcRead => 'Leer códigos';

  @override
  String get dtcClear => 'Borrar códigos';

  @override
  String get dtcNone => 'No hay códigos de avería.';

  @override
  String get dtcMilOn => 'Testigo de avería encendido';

  @override
  String get dtcPending => 'Pendiente';

  @override
  String get dtcStored => 'Confirmado';

  @override
  String get dtcPermanent => 'Permanente';

  @override
  String get dtcCauses => 'Causas frecuentes';

  @override
  String get dtcNext => 'Qué hacer';

  @override
  String get dtcFreeze => 'Datos al detectarse';

  @override
  String get dtcHistory => 'Historial';

  @override
  String get dtcClearConfirm =>
      'Borrar los códigos apaga el testigo y reinicia los monitores de emisiones. Si la causa sigue, volverán a aparecer. Hazlo con el motor apagado y el contacto puesto. ¿Continuar?';

  @override
  String get dtcCleared => 'Códigos borrados';

  @override
  String get readinessTitle => 'Monitores de emisiones';

  @override
  String get alertsTitle => 'Alertas';

  @override
  String get alertsOpen => 'Activas';

  @override
  String get alertsHistory => 'Historial';

  @override
  String get alertMeaning => 'Qué significa';

  @override
  String get alertAction => 'Qué hacer';

  @override
  String get alertCanDrive => '¿Puedo conducir?';

  @override
  String get alertSourceDevice => 'Detectada por el equipo';

  @override
  String get alertSourceApp => 'Detectada por la app';

  @override
  String get maintTitle => 'Mantenimiento';

  @override
  String get maintDone => 'Marcar como hecho';

  @override
  String maintKmLeft(String km) {
    return '$km km restantes';
  }

  @override
  String maintDaysLeft(String days) {
    return '$days días';
  }

  @override
  String get maintOverdue => 'Vencido';

  @override
  String get maintDueSoon => 'Pronto';

  @override
  String get maintOk => 'Al día';

  @override
  String get maintUnknown => 'Sin registro';

  @override
  String get maintCost => 'Costo (USD)';

  @override
  String get maintNotes => 'Notas';

  @override
  String get taskOil => 'Cambio de aceite y filtro';

  @override
  String get taskAirFilter => 'Filtro de aire';

  @override
  String get taskSparkPlugs => 'Bujías';

  @override
  String get taskCoolant => 'Refrigerante';

  @override
  String get taskBrakes => 'Frenos';

  @override
  String get taskTimingBelt => 'Banda de distribución';

  @override
  String get costsTitle => 'Combustible y gastos';

  @override
  String get fuelAdd => 'Registrar tanqueo';

  @override
  String get fuelLiters => 'Litros';

  @override
  String get fuelGallons => 'Galones';

  @override
  String get fuelTotal => 'Total pagado (USD)';

  @override
  String get fuelFull => 'Tanque lleno';

  @override
  String get fuelOdometer => 'Kilometraje';

  @override
  String fuelK(String k) {
    return 'Factor de calibración: $k';
  }

  @override
  String get fuelKmPerGal => 'km/galón';

  @override
  String get fuelMonth => 'Este mes';

  @override
  String get fuelCalibrated => 'Calibración actualizada';

  @override
  String get moreTitle => 'Más';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsDevice => 'Equipo';

  @override
  String get settingsElm => 'ELM327';

  @override
  String get settingsElmName => 'Nombre Bluetooth del ELM327';

  @override
  String get settingsElmMac => 'MAC del ELM327 (opcional)';

  @override
  String get settingsElmPin => 'PIN del ELM327';

  @override
  String get settingsThresholds => 'Umbrales';

  @override
  String get settingsTempWarn => 'Temperatura de aviso (°C)';

  @override
  String get settingsTempCrit => 'Temperatura crítica (°C)';

  @override
  String get settingsSpeedLimit => 'Límite de velocidad (km/h)';

  @override
  String get settingsBuzzer => 'Zumbador del equipo';

  @override
  String get settingsSim => 'Escenario del simulador';

  @override
  String get settingsSend => 'Enviar al equipo';

  @override
  String get settingsSent => 'Configuración enviada';

  @override
  String get settingsFirmware => 'Actualizar firmware';

  @override
  String get settingsForget => 'Olvidar equipo';

  @override
  String get settingsForgetConfirm =>
      'Se desconectará y tendrás que vincularlo de nuevo. En iPhone, borra también «LogBox» en Ajustes → Bluetooth.';

  @override
  String get settingsReboot => 'Reiniciar equipo';

  @override
  String get settingsSync => 'Descargar registro';

  @override
  String settingsSynced(int n) {
    return '$n registros descargados';
  }

  @override
  String get settingsInfo => 'Información';

  @override
  String get settingsFw => 'Firmware';

  @override
  String get settingsProtocol => 'Protocolo OBD';

  @override
  String get settingsExport => 'Exportar datos (CSV)';

  @override
  String get otaPick => 'Elegir archivo .lbfw';

  @override
  String get otaInvalid => 'Archivo de firmware no válido';

  @override
  String otaProgress(String pct) {
    return 'Enviando… $pct %';
  }

  @override
  String get otaDone => 'Firmware enviado. El equipo se reiniciará y confirmará la versión.';

  @override
  String get otaWarning => 'No apagues el vehículo ni te alejes del equipo durante la actualización.';

  @override
  String errorGeneric(String msg) {
    return 'Algo salió mal: $msg';
  }

  @override
  String get notConnected => 'Conecta el equipo para hacer esto.';

  @override
  String get notifChannel => 'Alertas del vehículo';

  @override
  String get bgTitle => 'LogBox conectado';

  @override
  String get bgText => 'Registrando datos del vehículo';

  @override
  String get settingsObdProtocol => 'Protocolo OBD';

  @override
  String get settingsObdProtocolHelp =>
      'Automático detecta y guarda el protocolo. Si el panel muestra «Motor apagado» con el motor en marcha, elige el de tu vehículo (RAV4 anteriores a 2008: ISO 9141-2 o KWP2000).';
}
