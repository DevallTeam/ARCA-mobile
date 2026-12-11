// GENERADO por tool/generate_catalog.py. No editar a mano.
import 'package:register_help_app/core/catalog/option.dart';

const siNoOptions = <Option>[Option('si', 'Sí'), Option('no', 'No')];

const dupOptions = <Option>[
  Option(
    'actualiza',
    'Es la misma persona: actualizo sus datos (queda marcado para revisión)',
  ),
  Option(
    'otra_familia',
    'Ahora vive en otro hogar (queda marcado para revisión)',
  ),
  Option('corregir', 'Me equivoqué al escribir la cédula'),
];

const eventoOptions = <Option>[
  Option('inundacion', 'Inundación'),
  Option('deslizamiento', 'Deslizamiento / aluvión'),
  Option('oleaje', 'Oleaje / aguaje'),
  Option('vendaval', 'Vendaval'),
  Option('colapso', 'Colapso estructural'),
  Option('socavamiento', 'Socavamiento / hundimiento'),
  Option('sequia', 'Sequía'),
  Option('otro', 'Otro'),
];

const puntoOptions = <Option>[
  Option('vivienda', 'En la vivienda afectada'),
  Option('comunidad', 'En la comunidad (mesa / brigada)'),
  Option('albergue', 'Alojamiento temporal (albergue)'),
  Option('punto', 'Punto de atención / registro del GAD'),
];

const docOptions = <Option>[
  Option('cedula', 'Cédula'),
  Option('otro_doc', 'Pasaporte / documento extranjero'),
  Option('sin_doc', 'No tiene / no la recuerda'),
];

const sexoOptions = <Option>[
  Option('hombre', 'Hombre'),
  Option('mujer', 'Mujer'),
];

const condOptions = <Option>[
  Option('ninguna', 'Ninguna'),
  Option('embarazada', 'Embarazada'),
  Option('lactante', 'En período de lactancia'),
  Option('discapacidad', 'Discapacidad'),
  Option(
    'enf_cronica',
    'Enfermedad crónica / catastrófica o medicación permanente',
  ),
  Option('herido', 'Herido/a o enfermo/a por el evento'),
  Option('emocional', 'Afectación emocional fuerte'),
];

const estadoOptions = <Option>[
  Option('presente', 'Ubicado/a'),
  Option('desaparecido', 'Desaparecido/a'),
  Option('fallecido', 'Fallecido/a'),
];

const danoVivOptions = <Option>[
  Option('sin_dano', 'Sin daño'),
  Option('parcial', 'Daño parcial, se puede habitar'),
  Option('no_hab_temp', 'No habitable por ahora (lodo, agua, riesgo)'),
  Option('total', 'Destruida / daño total'),
];

const tenenciaOptions = <Option>[
  Option('propia', 'Propia'),
  Option('arrendada', 'Arrendada'),
  Option('prestada', 'Prestada / familiar'),
];

const ubicOptions = <Option>[
  Option('vivienda', 'En su vivienda'),
  Option('acogida', 'Con familiares o amigos'),
  Option('albergue', 'Alojamiento temporal (albergue)'),
  Option('otro', 'Otro (carpa, intemperie, etc.)'),
];

const bienesOptions = <Option>[
  Option('ninguno', 'Ninguno'),
  Option('dormir', 'Para dormir (cama, colchón, frazadas)'),
  Option('cocina', 'Cocina y menaje'),
  Option('ropa', 'Ropa y calzado'),
  Option('alimentos', 'Alimentos almacenados'),
  Option('electro', 'Electrodomésticos'),
  Option('documentos', 'Documentos de identidad'),
];

const medioOptions = <Option>[
  Option('agricultura', 'Agricultura'),
  Option('ganaderia', 'Ganadería / animales menores'),
  Option('pesca', 'Pesca / acuacultura'),
  Option('comercio', 'Comercio / tienda / negocio'),
  Option('alimentos', 'Preparación de alimentos / turismo'),
  Option('oficio', 'Oficio por cuenta propia (albañil, mecánico, etc.)'),
  Option('jornal', 'Jornalero / trabajo eventual'),
  Option('sueldo', 'Empleo con sueldo fijo'),
  Option('hogar', 'Quehaceres domésticos'),
  Option('bono', 'Bono / pensión / remesas'),
  Option('otro', 'Otro'),
  Option('ninguno', 'Sin actividad'),
];

const afMvOptions = <Option>[
  Option('ninguna', 'Ninguna'),
  Option('parcial', 'Parcial'),
  Option('total', 'Total'),
];

const perdOptions = <Option>[
  Option('cultivos', 'Cultivos'),
  Option('animales', 'Animales'),
  Option('equipos', 'Herramientas / equipos'),
  Option('local', 'Local / mercadería'),
  Option('pesca', 'Embarcación / artes de pesca'),
  Option('vehiculo', 'Vehículo de trabajo'),
  Option('ninguna', 'Ninguna'),
];

const necOptions = <Option>[
  Option('alimentos', 'Alimentos'),
  Option('agua', 'Agua segura'),
  Option('alojamiento', 'Alojamiento temporal'),
  Option('dormir', 'Colchones / frazadas'),
  Option('ropa', 'Ropa y calzado'),
  Option('higiene', 'Kit de higiene'),
  Option('medica', 'Atención médica'),
  Option('medicinas', 'Medicinas'),
  Option('psico', 'Apoyo emocional'),
  Option('ayudas_tec', 'Ayudas técnicas (silla de ruedas, muletas)'),
  Option('limpieza', 'Limpieza / retiro de lodo'),
  Option('bebes', 'Pañales / leche para bebés'),
  Option('seguridad', 'Seguridad'),
  Option('ninguna', 'Ninguna'),
];

const cantonOptions = <Option>[
  Option('1316', '24 De Mayo'),
  Option('1302', 'Bolívar'),
  Option('1303', 'Chone'),
  Option('1304', 'El Carmen'),
  Option('1305', 'Flavio Alfaro'),
  Option('1320', 'Jama'),
  Option('1321', 'Jaramijó'),
  Option('1306', 'Jipijapa'),
  Option('1307', 'Junín'),
  Option('1308', 'Manta'),
  Option('1309', 'Montecristi'),
  Option('1318', 'Olmedo'),
  Option('1310', 'Paján'),
  Option('1317', 'Pedernales'),
  Option('1311', 'Pichincha'),
  Option('1301', 'Portoviejo'),
  Option('1319', 'Puerto López'),
  Option('1312', 'Rocafuerte'),
  Option('1322', 'San Vicente'),
  Option('1313', 'Santa Ana'),
  Option('1314', 'Sucre'),
  Option('1315', 'Tosagua'),
];

const parroquiaOptions = <Option>[
  Option('130151', 'Abdón Calderón', parent: '1301'),
  Option('130152', 'Alhajuela', parent: '1301'),
  Option('130157', 'Chirijos', parent: '1301'),
  Option('130153', 'Crucita', parent: '1301'),
  Option('130150', 'Portoviejo', parent: '1301'),
  Option('130154', 'Pueblo Nuevo', parent: '1301'),
  Option('130155', 'Riochico', parent: '1301'),
  Option('130156', 'San Plácido', parent: '1301'),
  Option('130250', 'Calceta', parent: '1302'),
  Option('130251', 'Membrillo', parent: '1302'),
  Option('130252', 'Quiroga', parent: '1302'),
  Option('130351', 'Boyacá', parent: '1303'),
  Option('130352', 'Canuto', parent: '1303'),
  Option('130354', 'Chibunga', parent: '1303'),
  Option('130350', 'Chone', parent: '1303'),
  Option('130353', 'Convento', parent: '1303'),
  Option('130355', 'Eloy Alfaro', parent: '1303'),
  Option('130356', 'Ricaurte', parent: '1303'),
  Option('130357', 'San Antonio', parent: '1303'),
  Option('130450', 'El Carmen', parent: '1304'),
  Option('130454', 'El Paraíso La 14', parent: '1304'),
  Option('130452', 'San Pedro De Suma', parent: '1304'),
  Option('130453', 'Santa María', parent: '1304'),
  Option('130451', 'Wilfrido Loor Moreira', parent: '1304'),
  Option('130550', 'Flavio Alfaro', parent: '1305'),
  Option('130551', 'San Francisco De Novillo', parent: '1305'),
  Option('130552', 'Zapallo', parent: '1305'),
  Option('130651', 'América', parent: '1306'),
  Option('130652', 'El Anegado', parent: '1306'),
  Option('130650', 'Jipijapa', parent: '1306'),
  Option('130653', 'Julcuy', parent: '1306'),
  Option('130654', 'La Unión', parent: '1306'),
  Option('130656', 'Membrillal', parent: '1306'),
  Option('130657', 'Pedro Pablo Gómez', parent: '1306'),
  Option('130658', 'Puerto Cayo', parent: '1306'),
  Option('130750', 'Junín', parent: '1307'),
  Option('130850', 'Manta', parent: '1308'),
  Option('130851', 'San Lorenzo', parent: '1308'),
  Option('130852', 'Santa Marianita', parent: '1308'),
  Option('130952', 'La Pila', parent: '1309'),
  Option('130950', 'Montecristi', parent: '1309'),
  Option('131051', 'Campozano', parent: '1310'),
  Option('131052', 'Cascol', parent: '1310'),
  Option('131053', 'Guale', parent: '1310'),
  Option('131054', 'Lascano', parent: '1310'),
  Option('131050', 'Paján', parent: '1310'),
  Option('131151', 'Barraganete', parent: '1311'),
  Option('131150', 'Pichincha', parent: '1311'),
  Option('131152', 'San Sebastián', parent: '1311'),
  Option('131250', 'Rocafuerte', parent: '1312'),
  Option('131251', 'Sosote', parent: '1312'),
  Option('131351', 'Ayacucho', parent: '1313'),
  Option('131352', 'Honorato Vásquez', parent: '1313'),
  Option('131353', 'La Unión', parent: '1313'),
  Option('131355', 'San Pablo', parent: '1313'),
  Option('131350', 'Santa Ana De Vuelta Larga', parent: '1313'),
  Option('131450', 'Bahía De Caráquez', parent: '1314'),
  Option('131453', 'Charapotó', parent: '1314'),
  Option('131457', 'San Isidro', parent: '1314'),
  Option('131551', 'Bachillero', parent: '1315'),
  Option('131550', 'Tosagua', parent: '1315'),
  Option('131552', 'Ángel Pedro Giler', parent: '1315'),
  Option('131653', 'Arquitecto Sixto Durán Ballén', parent: '1316'),
  Option('131651', 'Bellavista', parent: '1316'),
  Option('131652', 'Noboa', parent: '1316'),
  Option('131650', 'Sucre', parent: '1316'),
  Option('131753', 'Atahualpa', parent: '1317'),
  Option('131751', 'Cojimíes', parent: '1317'),
  Option('131752', 'Diez De Agosto', parent: '1317'),
  Option('131750', 'Pedernales', parent: '1317'),
  Option('131850', 'Olmedo', parent: '1318'),
  Option('131951', 'Machalilla', parent: '1319'),
  Option('131950', 'Puerto López', parent: '1319'),
  Option('131952', 'Salango', parent: '1319'),
  Option('132050', 'Jama', parent: '1320'),
  Option('132150', 'Jaramijó', parent: '1321'),
  Option('132251', 'Canoa', parent: '1322'),
  Option('132250', 'San Vicente', parent: '1322'),
];

const ayudaOptions = <Option>[
  Option('ninguna', 'No recibió ayuda'),
  Option('alimentos', 'Alimentos'),
  Option('agua', 'Agua segura'),
  Option('alojamiento', 'Alojamiento temporal'),
  Option('dormir', 'Colchones / frazadas'),
  Option('ropa', 'Ropa y calzado'),
  Option('higiene', 'Kit de higiene'),
  Option('limpieza', 'Kit de limpieza'),
  Option('cocina', 'Cocina y menaje'),
  Option('medica', 'Atención médica'),
  Option('medicinas', 'Medicinas'),
  Option('psico', 'Apoyo emocional'),
  Option('ayudas_tec', 'Ayudas técnicas'),
  Option('bebes', 'Pañales / leche para bebés'),
  Option('dinero', 'Bono / apoyo económico'),
  Option('materiales', 'Materiales de construcción'),
  Option('otro', 'Otra ayuda'),
];
