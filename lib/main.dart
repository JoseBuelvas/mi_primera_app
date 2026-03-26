import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const VocesAncestalesApp());
}

class AppColors {
  static const tierra     = Color(0xFF3d1f0a);
  static const barro      = Color(0xFF7a3b1e);
  static const ocre       = Color(0xFFc4762a);
  static const dorado     = Color(0xFFe8a83e);
  static const oroClaro   = Color(0xFFf5d17a);
  static const crema      = Color(0xFFf7eed8);
  static const fondo      = Color(0xFF1a0e05);
  static const fondoCard  = Color(0xFF2a1608);
  static const verdeSelva = Color(0xFF2d4a2a);
  static const azul       = Color(0xFF4a7fa5);
}

class SoundModel {
  final String id, name, emoji, context, duration;
  final String significado, contextoUso, instrumento;
  final List<String> tags;
  const SoundModel({
    required this.id, required this.name, required this.emoji,
    required this.context, required this.duration,
    required this.significado, required this.contextoUso,
    required this.instrumento, required this.tags,
  });
}

class CommunityModel {
  final String id, name, emoji, location, desc;
  final List<SoundModel> sounds;
  const CommunityModel({
    required this.id, required this.name, required this.emoji,
    required this.location, required this.desc, required this.sounds,
  });
}

class RegionModel {
  final String id, label, emoji;
  final Color color;
  final List<CommunityModel> communities;
  const RegionModel({
    required this.id, required this.label, required this.emoji,
    required this.color, required this.communities,
  });
}

final List<RegionModel> regiones = [
  RegionModel(
    id: 'andina', label: 'Región Andina', emoji: '🏔️',
    color: AppColors.azul,
    communities: [
      CommunityModel(
        id: 'muisca', name: 'Pueblo Muisca', emoji: '🌾',
        location: 'Chía y Suba, Cundinamarca',
        desc: 'Comunidad originaria de la Sabana de Bogotá, guardianes de la laguna sagrada de Guatavita.',
        sounds: [
          SoundModel(id:'m1', name:'Canto del Taita', emoji:'🎵', context:'Ritual de sanación', duration:'3:24',
              significado:'Canto entonado por el Taita durante ceremonias de sanación y conexión con los espíritus ancestrales.',
              contextoUso:'Se utiliza en rituales de inicio de estaciones y momentos de comunión colectiva.',
              instrumento:'Voz humana, tambores de cuero y maracas de calabaza.',
              tags:['Ceremonia','Sanación','Espiritual']),
          SoundModel(id:'m2', name:'Bambuco Ancestral', emoji:'🪘', context:'Celebración de cosecha', duration:'2:48',
              significado:'Melodía de agradecimiento a la Pachamama por los frutos recibidos durante la cosecha.',
              contextoUso:'Interpretado al finalizar la temporada de siembra, con toda la comunidad reunida.',
              instrumento:'Flauta de carrizo, tambores de cuero y voz colectiva.',
              tags:['Cosecha','Gratitud','Colectivo']),
          SoundModel(id:'m3', name:'Llamado a los Espíritus', emoji:'🌀', context:'Ritual nocturno', duration:'4:10',
              significado:'Invocación a los espíritus guardianes del territorio muisca para pedir protección.',
              contextoUso:'Solo se realiza en noches de luna llena, liderado por el chaman principal.',
              instrumento:'Churu (caracola), sonajeros de semillas y voz del chaman.',
              tags:['Espiritual','Nocturno','Protección']),
        ],
      ),
      CommunityModel(
        id: 'nasa', name: 'Comunidad Nasa', emoji: '⛰️',
        location: 'Cauca, Colombia',
        desc: 'Pueblo del macizo colombiano, conocidos por su resistencia cultural y la música ritual del Páxalo.',
        sounds: [
          SoundModel(id:'n1', name:'Música del Páxalo', emoji:'🎶', context:'Ritual de sanación Nasa', duration:'5:02',
              significado:'El Páxalo es un instrumento sagrado cuya música convoca a los seres del territorio.',
              contextoUso:'Se toca en rituales de refrescamiento del territorio y en asambleas comunitarias.',
              instrumento:'Páxalo (flauta sagrada Nasa) y tambor ceremonial.',
              tags:['Páxalo','Territorio','Asamblea']),
          SoundModel(id:'n2', name:'Sanjuanito Ritual', emoji:'🌺', context:'Fiesta de San Juan', duration:'3:15',
              significado:'Canto de alegría que honra la vida y los ciclos naturales del territorio Nasa.',
              contextoUso:'Interpretado durante las fiestas comunitarias de San Juan y solsticios.',
              instrumento:'Violín de madera, flauta y voces colectivas.',
              tags:['Fiesta','Alegría','Colectivo']),
        ],
      ),
    ],
  ),
  RegionModel(
    id: 'caribe', label: 'Región Caribe', emoji: '🌊',
    color: AppColors.dorado,
    communities: [
      CommunityModel(
        id: 'wayuu', name: 'Pueblo Wayuu', emoji: '🏜️',
        location: 'La Guajira, Colombia',
        desc: 'Pueblo del desierto de La Guajira, con una rica tradición oral y musical ligada al viento y el mar.',
        sounds: [
          SoundModel(id:'w1', name:'Yonna Ceremonial', emoji:'💃', context:'Danza ritual Wayuu', duration:'4:30',
              significado:'La Yonna es una danza sagrada que celebra la transición a la vida adulta de las jóvenes Wayuu.',
              contextoUso:'Se realiza durante los rituales de pubertad femenina y celebraciones de la comunidad.',
              instrumento:'Tambor kasha y cantos femeninos colectivos.',
              tags:['Yonna','Danza','Femenino']),
          SoundModel(id:'w2', name:'Canto del Viento', emoji:'🌬️', context:'Invocación a Juyá', duration:'3:55',
              significado:'Invocación a Juyá, el ser de la lluvia, en tiempos de sequía para pedir su bendición.',
              contextoUso:'Cantado por las mujeres mayores frente al mar en temporadas de verano extremo.',
              instrumento:'Voz femenina y maracas de totuma.',
              tags:['Juyá','Lluvia','Invocación']),
        ],
      ),
      CommunityModel(
        id: 'kogui', name: 'Pueblo Kogui', emoji: '🏔️',
        location: 'Sierra Nevada de Santa Marta',
        desc: 'Guardianes de la Sierra Nevada, los Kogui mantienen los conocimientos del mundo espiritual.',
        sounds: [
          SoundModel(id:'k1', name:'Canto de la Sierra', emoji:'🌄', context:'Meditación colectiva', duration:'6:12',
              significado:'Canto sagrado que establece la comunicación entre los Mamos y los seres espirituales.',
              contextoUso:'Interpretado en los pagamentos a la Madre Tierra en sitios sagrados de la Sierra.',
              instrumento:'Voz del Mamo y el silencio como instrumento.',
              tags:['Mamo','Pagamento','Sierra']),
        ],
      ),
    ],
  ),
  RegionModel(
    id: 'pacifico', label: 'Región Pacífica', emoji: '🌿',
    color: AppColors.verdeSelva,
    communities: [
      CommunityModel(
        id: 'embera', name: 'Pueblo Embera', emoji: '🦋',
        location: 'Chocó y Risaralda',
        desc: 'Pueblo de la selva húmeda del Pacífico, maestros del río y la selva.',
        sounds: [
          SoundModel(id:'e1', name:'Jaibaná Chamánico', emoji:'🌊', context:'Ritual de curación Embera', duration:'7:30',
              significado:'El Jaibaná conecta con los Jai (espíritus) para curar enfermedades del cuerpo y el alma.',
              contextoUso:'Realizado por el Jaibaná en rituales de sanación que pueden durar toda la noche.',
              instrumento:'Voz del Jaibaná, sonajero de semillas y elementos del bosque.',
              tags:['Jaibaná','Curación','Nocturno']),
          SoundModel(id:'e2', name:'Canto del Río', emoji:'💧', context:'Agradecimiento al agua', duration:'2:45',
              significado:'Melodía que honra a los espíritus del río, esenciales para la vida del pueblo Embera.',
              contextoUso:'Cantado al amanecer antes de salir a pescar, como acto de gratitud al río.',
              instrumento:'Voz masculina y flauta de bambú.',
              tags:['Río','Pesca','Amanecer']),
        ],
      ),
    ],
  ),
  RegionModel(
    id: 'orinoquia', label: 'Región Orinoquía', emoji: '🦜',
    color: AppColors.ocre,
    communities: [
      CommunityModel(
        id: 'sikuani', name: 'Pueblo Sikuani', emoji: '🌾',
        location: 'Meta y Vichada, Colombia',
        desc: 'Pueblo de los llanos orientales, con una tradición musical vinculada al joropo indígena.',
        sounds: [
          SoundModel(id:'s1', name:'Joropo Sikuani', emoji:'🎻', context:'Celebración comunitaria', duration:'4:18',
              significado:'Adaptación sagrada del joropo que narra la historia del pueblo Sikuani y los llanos.',
              contextoUso:'Interpretado en las fiestas de cosecha de chontaduro y celebraciones de unión.',
              instrumento:'Arpa llanera, maracas y voz narrativa.',
              tags:['Joropo','Llanos','Celebración']),
        ],
      ),
    ],
  ),
  RegionModel(
    id: 'amazonia', label: 'Región Amazonía', emoji: '🌳',
    color: Color(0xFF4a6741),
    communities: [
      CommunityModel(
        id: 'tikuna', name: 'Pueblo Tikuna', emoji: '🐍',
        location: 'Amazonas, Colombia',
        desc: 'Pueblo del río Amazonas, con una de las tradiciones ceremoniales más complejas de América del Sur.',
        sounds: [
          SoundModel(id:'t1', name:'Rito de la Pelazón', emoji:'🌺', context:'Ceremonia de pubertad', duration:'8:00',
              significado:'La Pelazón es la ceremonia más sagrada Tikuna, que marca el paso de niña a mujer.',
              contextoUso:'Se celebra cuando una joven tiene su primera menstruación. Dura días enteros.',
              instrumento:'Máscaras sagradas, tambores de agua y cantos de los ancianos.',
              tags:['Pelazón','Pubertad','Colectivo']),
          SoundModel(id:'t2', name:'Canto de la Anaconda', emoji:'🐍', context:'Mito de origen', duration:'5:33',
              significado:'Narración musical del mito de la Gran Anaconda, ser primordial del pueblo Tikuna.',
              contextoUso:'Transmitido por los ancianos durante las noches de luna nueva.',
              instrumento:'Voz anciana y silencio de la selva.',
              tags:['Mito','Origen','Anaconda']),
        ],
      ),
    ],
  ),
];

// ══════════════════════════════════════
// APP
// ══════════════════════════════════════
class VocesAncestalesApp extends StatelessWidget {
  const VocesAncestalesApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Voces Ancestrales',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.fondo,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.ocre,
          secondary: AppColors.dorado,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.fondo,
          elevation: 0,
          iconTheme: IconThemeData(color: AppColors.dorado),
          titleTextStyle: TextStyle(
            color: AppColors.crema, fontSize: 18, fontWeight: FontWeight.bold,
          ),
        ),
      ),
      home: const InicioScreen(),
    );
  }
}

// ══════════════════════════════════════
// SCREEN 1: INICIO
// ══════════════════════════════════════
class InicioScreen extends StatefulWidget {
  const InicioScreen({super.key});
  @override
  State<InicioScreen> createState() => _InicioScreenState();
}

class _InicioScreenState extends State<InicioScreen> with TickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _rotate;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 20))..repeat();
    _rotate = Tween<double>(begin: 0, end: 1).animate(_ctrl);
    _fade = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: AnimationController(vsync: this, duration: const Duration(milliseconds: 800))..forward(), curve: Curves.easeIn));
    _slide = Tween<Offset>(begin: const Offset(0, .15), end: Offset.zero).animate(
        CurvedAnimation(parent: AnimationController(vsync: this, duration: const Duration(milliseconds: 800))..forward(), curve: Curves.easeOut));
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft, end: Alignment.bottomRight,
            colors: [Color(0xFF1a0e05), Color(0xFF2d1508), Color(0xFF0d1a08)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(children: [
              const SizedBox(height: 32),
              Text('PATRIMONIO SONORO · COLOMBIA',
                  style: TextStyle(fontSize: 10, letterSpacing: 3,
                      color: AppColors.ocre.withOpacity(.8), fontWeight: FontWeight.w500)),
              const SizedBox(height: 12),
              RichText(
                textAlign: TextAlign.center,
                text: const TextSpan(
                  style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, height: 1.1),
                  children: [
                    TextSpan(text: 'Voces\n', style: TextStyle(color: AppColors.crema)),
                    TextSpan(text: 'Ancestrales', style: TextStyle(color: AppColors.dorado, fontStyle: FontStyle.italic)),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Text('Sonidos sagrados de las comunidades\nindígenas de Colombia',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13, color: AppColors.crema.withOpacity(.5), height: 1.6)),
              Expanded(
                child: Center(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      RotationTransition(
                        turns: _rotate,
                        child: SizedBox(width: 220, height: 220,
                            child: CustomPaint(painter: MandalaPainter())),
                      ),
                      const Text('🪘', style: TextStyle(fontSize: 48)),
                    ],
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: const [
                  _StatWidget(num: '5',  label: 'Regiones'),
                  _StatWidget(num: '12', label: 'Comunidades'),
                  _StatWidget(num: '48', label: 'Sonidos'),
                ],
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const RegionesScreen())),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.ocre,
                    foregroundColor: AppColors.tierra,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    elevation: 8,
                    shadowColor: AppColors.ocre.withOpacity(.4),
                  ),
                  child: const Text('Explorar Sonidos',
                      style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, letterSpacing: .5)),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const AcercaDeScreen())),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.ocre,
                    side: BorderSide(color: AppColors.ocre.withOpacity(.4)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  child: const Text('Acerca del Proyecto',
                      style: TextStyle(fontSize: 15, letterSpacing: .5)),
                ),
              ),
              const SizedBox(height: 32),
            ]),
          ),
        ),
      ),
    );
  }
}

class _StatWidget extends StatelessWidget {
  final String num, label;
  const _StatWidget({required this.num, required this.label});
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Text(num, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.dorado)),
      const SizedBox(height: 2),
      Text(label, style: TextStyle(fontSize: 9, letterSpacing: 1.5, color: AppColors.crema.withOpacity(.4))),
    ]);
  }
}

class MandalaPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final paint = Paint()..style = PaintingStyle.stroke;

    void circle(double r, double opacity, double width) {
      paint.color = AppColors.ocre.withOpacity(opacity);
      paint.strokeWidth = width;
      canvas.drawCircle(Offset(cx, cy), r, paint);
    }

    void hexagon(double r, double opacity) {
      paint.color = AppColors.ocre.withOpacity(opacity);
      paint.strokeWidth = 1;
      final path = Path();
      for (int i = 0; i < 6; i++) {
        final angle = (i * 60 - 30) * 3.14159 / 180;
        final x = cx + r * 0.9 * cos(angle);
        final y = cy + r * 0.9 * sin(angle);
        if (i == 0) path.moveTo(x, y); else path.lineTo(x, y);
      }
      path.close();
      canvas.drawPath(path, paint);
    }

    circle(95, .15, 1); circle(75, .12, 1); circle(50, .2, 1.5);
    circle(22, .25, 1.5); circle(12, .15, 1);
    hexagon(95, .25); hexagon(70, .18);

    paint.color = AppColors.dorado.withOpacity(.25);
    paint.strokeWidth = 1;
    for (int i = 0; i < 8; i++) {
      final angle = (i * 45) * 3.14159 / 180;
      canvas.drawLine(
          Offset(cx + 25 * cos(angle), cy + 25 * sin(angle)),
          Offset(cx + 92 * cos(angle), cy + 92 * sin(angle)), paint);
    }

    paint.style = PaintingStyle.fill;
    paint.color = AppColors.dorado.withOpacity(.5);
    for (int i = 0; i < 8; i++) {
      final angle = (i * 45) * 3.14159 / 180;
      canvas.drawCircle(Offset(cx + 94 * cos(angle), cy + 94 * sin(angle)), 2.5, paint);
    }
  }

  double cos(double angle) => (angle == 0) ? 1 : _cos(angle);
  double sin(double angle) => _sin(angle);

  double _cos(double x) {
    double result = 1, term = 1;
    for (int i = 1; i <= 10; i++) { term *= -x * x / ((2*i-1) * (2*i)); result += term; }
    return result;
  }

  double _sin(double x) {
    double result = x, term = x;
    for (int i = 1; i <= 10; i++) { term *= -x * x / ((2*i) * (2*i+1)); result += term; }
    return result;
  }

  @override
  bool shouldRepaint(_) => false;
}

// ══════════════════════════════════════
// SCREEN 2: REGIONES
// ══════════════════════════════════════
class RegionesScreen extends StatelessWidget {
  const RegionesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Seleccionar Región')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            height: 120,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                  colors: [AppColors.verdeSelva.withOpacity(.3), AppColors.verdeSelva.withOpacity(.1)]),
              border: Border.all(color: AppColors.verdeSelva.withOpacity(.3)),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Center(
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Text('🇨🇴', style: TextStyle(fontSize: 40)),
                SizedBox(height: 6),
                Text('COLOMBIA · 5 REGIONES',
                    style: TextStyle(fontSize: 9, letterSpacing: 3, color: AppColors.ocre)),
              ]),
            ),
          ),
          const SizedBox(height: 24),
          Text('REGIONES DEL PAÍS',
              style: TextStyle(fontSize: 10, letterSpacing: 3, color: AppColors.ocre.withOpacity(.7))),
          const SizedBox(height: 12),
          ...regiones.map((r) => _RegionCard(region: r)),
        ],
      ),
    );
  }
}

class _RegionCard extends StatelessWidget {
  final RegionModel region;
  const _RegionCard({required this.region});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => ComunidadesScreen(region: region))),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.fondoCard,
          border: Border(left: BorderSide(color: region.color, width: 3)),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(children: [
          Container(
            width: 52, height: 52,
            decoration: BoxDecoration(
              color: region.color.withOpacity(.15),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(child: Text(region.emoji, style: const TextStyle(fontSize: 26))),
          ),
          const SizedBox(width: 16),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(region.label,
                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: AppColors.crema)),
            const SizedBox(height: 3),
            Text('${region.communities.length} comunidades',
                style: TextStyle(fontSize: 12, color: AppColors.crema.withOpacity(.4))),
          ])),
          Text('${region.communities.length} pueblos',
              style: TextStyle(fontSize: 12, color: region.color.withOpacity(.7))),
          const SizedBox(width: 8),
          Icon(Icons.chevron_right, color: AppColors.ocre.withOpacity(.4)),
        ]),
      ),
    );
  }
}

// ══════════════════════════════════════
// SCREEN 3: COMUNIDADES
// ══════════════════════════════════════
class ComunidadesScreen extends StatelessWidget {
  final RegionModel region;
  const ComunidadesScreen({super.key, required this.region});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(region.label)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            height: 100,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                  colors: [region.color.withOpacity(.2), Colors.transparent]),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Text(region.emoji, style: const TextStyle(fontSize: 40)),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: region.color.withOpacity(.2),
                  border: Border.all(color: region.color.withOpacity(.3)),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(region.label,
                    style: TextStyle(fontSize: 10, letterSpacing: 2, color: region.color)),
              ),
            ])),
          ),
          const SizedBox(height: 20),
          ...region.communities.map((c) => _CommunityCard(community: c, regionColor: region.color)),
        ],
      ),
    );
  }
}

class _CommunityCard extends StatelessWidget {
  final CommunityModel community;
  final Color regionColor;
  const _CommunityCard({required this.community, required this.regionColor});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => SonidosScreen(community: community))),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.fondoCard,
          border: Border.all(color: AppColors.ocre.withOpacity(.1)),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Text(community.emoji, style: const TextStyle(fontSize: 32)),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(community.name,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.crema)),
              const SizedBox(height: 2),
              Row(children: [
                Icon(Icons.location_on, size: 11, color: AppColors.ocre.withOpacity(.7)),
                const SizedBox(width: 3),
                Text(community.location,
                    style: TextStyle(fontSize: 11, color: AppColors.ocre.withOpacity(.7))),
              ]),
            ])),
          ]),
          const SizedBox(height: 12),
          Text(community.desc,
              style: TextStyle(fontSize: 13, color: AppColors.crema.withOpacity(.45), height: 1.5)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6, runSpacing: 6,
            children: community.sounds.take(3).map((s) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.ocre.withOpacity(.1),
                border: Border.all(color: AppColors.ocre.withOpacity(.2)),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text('${s.emoji} ${s.name}',
                  style: TextStyle(fontSize: 10, color: AppColors.crema.withOpacity(.6))),
            )).toList(),
          ),
        ]),
      ),
    );
  }
}

// ══════════════════════════════════════
// SCREEN 4: SONIDOS
// ══════════════════════════════════════
class SonidosScreen extends StatelessWidget {
  final CommunityModel community;
  const SonidosScreen({super.key, required this.community});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(community.name)),
      body: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.topLeft, end: Alignment.bottomRight,
                colors: [AppColors.verdeSelva.withOpacity(.3), Colors.transparent]),
            border: Border(bottom: BorderSide(color: AppColors.ocre.withOpacity(.1))),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(community.name,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.crema)),
            const SizedBox(height: 4),
            Text(community.desc,
                style: TextStyle(fontSize: 13, color: AppColors.crema.withOpacity(.45), height: 1.5)),
          ]),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
            itemCount: community.sounds.length,
            itemBuilder: (_, i) => _SoundItem(
                sound: community.sounds[i], community: community,
                allSounds: community.sounds, index: i),
          ),
        ),
      ]),
    );
  }
}

class _SoundItem extends StatelessWidget {
  final SoundModel sound;
  final CommunityModel community;
  final List<SoundModel> allSounds;
  final int index;
  const _SoundItem({required this.sound, required this.community, required this.allSounds, required this.index});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => ReproductorScreen(
              sound: sound, community: community, allSounds: allSounds, initialIndex: index))),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.fondoCard,
          border: Border.all(color: AppColors.ocre.withOpacity(.1)),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(children: [
          Container(
            width: 48, height: 48,
            decoration: BoxDecoration(
              color: AppColors.ocre.withOpacity(.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(child: Text(sound.emoji, style: const TextStyle(fontSize: 22))),
          ),
          const SizedBox(width: 14),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(sound.name,
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.crema)),
            const SizedBox(height: 2),
            Text(sound.context,
                style: TextStyle(fontSize: 11, color: AppColors.crema.withOpacity(.38))),
          ])),
          Text(sound.duration, style: TextStyle(fontSize: 11, color: AppColors.ocre.withOpacity(.5))),
          const SizedBox(width: 10),
          Container(
            width: 32, height: 32,
            decoration: BoxDecoration(
              color: AppColors.ocre.withOpacity(.15),
              border: Border.all(color: AppColors.ocre.withOpacity(.25)),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.play_arrow, color: AppColors.dorado, size: 16),
          ),
        ]),
      ),
    );
  }
}

// ══════════════════════════════════════
// SCREEN 5: REPRODUCTOR
// ══════════════════════════════════════
class ReproductorScreen extends StatefulWidget {
  final SoundModel sound;
  final CommunityModel community;
  final List<SoundModel> allSounds;
  final int initialIndex;
  const ReproductorScreen({super.key, required this.sound, required this.community,
    required this.allSounds, required this.initialIndex});
  @override
  State<ReproductorScreen> createState() => _ReproductorScreenState();
}

class _ReproductorScreenState extends State<ReproductorScreen>
    with SingleTickerProviderStateMixin {
  late int currentIndex;
  bool isPlaying = false;
  double progress = 0;
  late AnimationController _waveCtrl;
  final AudioPlayer _player = AudioPlayer();

  SoundModel get current => widget.allSounds[currentIndex];

  @override
  void initState() {
    super.initState();
    currentIndex = widget.initialIndex;
    _waveCtrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
  }

  @override
  void dispose() { _player.dispose(); _waveCtrl.dispose(); super.dispose(); }

  void togglePlay() async {
    if (isPlaying) {
      await _player.pause();
      _waveCtrl.stop();
    } else {
      await _player.play(AssetSource('audio/takirari.mp3'));
      _waveCtrl.repeat(reverse: true);
    }
    setState(() => isPlaying = !isPlaying);
  }

  void skip(int dir) async {
    await _player.stop();
    _waveCtrl.stop();
    setState(() {
      currentIndex = (currentIndex + dir + widget.allSounds.length) % widget.allSounds.length;
      progress = 0;
      isPlaying = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reproduciendo')),
      body: SingleChildScrollView(
        child: Column(children: [
          Container(
            height: 240, width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                  colors: [AppColors.verdeSelva.withOpacity(.3), AppColors.fondo]),
            ),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Text(current.emoji, style: const TextStyle(fontSize: 72)),
              const SizedBox(height: 12),
              Text(current.name,
                  style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: AppColors.crema)),
              const SizedBox(height: 4),
              Text(widget.community.name,
                  style: TextStyle(fontSize: 13, color: AppColors.ocre.withOpacity(.8))),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.fondoCard,
                  border: Border.all(color: AppColors.ocre.withOpacity(.15)),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(children: [
                  if (isPlaying)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(5, (i) => AnimatedBuilder(
                        animation: _waveCtrl,
                        builder: (_, __) {
                          final heights = [8.0, 14.0, 10.0, 16.0, 6.0];
                          final delays  = [0.0, .15, .3, .45, .6];
                          final h = heights[i] * (0.4 + 0.6 * ((_waveCtrl.value + delays[i]) % 1.0));
                          return Container(
                            width: 3, height: h,
                            margin: const EdgeInsets.symmetric(horizontal: 2),
                            decoration: BoxDecoration(
                                color: AppColors.ocre, borderRadius: BorderRadius.circular(2)),
                          );
                        },
                      )),
                    )
                  else const SizedBox(height: 16),
                  const SizedBox(height: 12),
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: AppColors.ocre,
                      inactiveTrackColor: Colors.white10,
                      thumbColor: AppColors.dorado,
                      thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                      overlayShape: SliderComponentShape.noOverlay,
                      trackHeight: 3,
                    ),
                    child: Slider(value: progress, onChanged: (v) => setState(() => progress = v)),
                  ),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text('0:00', style: TextStyle(fontSize: 11, color: AppColors.crema.withOpacity(.3))),
                    Text(current.duration, style: TextStyle(fontSize: 11, color: AppColors.crema.withOpacity(.3))),
                  ]),
                  const SizedBox(height: 16),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    IconButton(icon: const Icon(Icons.skip_previous),
                        color: AppColors.crema.withOpacity(.5), iconSize: 28, onPressed: () => skip(-1)),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: togglePlay,
                      child: Container(
                        width: 64, height: 64,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(colors: [AppColors.ocre, AppColors.dorado]),
                          shape: BoxShape.circle,
                          boxShadow: [BoxShadow(color: AppColors.ocre.withOpacity(.4), blurRadius: 16, offset: const Offset(0,4))],
                        ),
                        child: Icon(isPlaying ? Icons.pause : Icons.play_arrow,
                            color: AppColors.tierra, size: 32),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(icon: const Icon(Icons.skip_next),
                        color: AppColors.crema.withOpacity(.5), iconSize: 28, onPressed: () => skip(1)),
                  ]),
                ]),
              ),
              const SizedBox(height: 16),
              _InfoSection(title: 'SIGNIFICADO CULTURAL', text: current.significado),
              const SizedBox(height: 12),
              _InfoSection(title: 'CONTEXTO DE USO', text: current.contextoUso, tags: current.tags),
              const SizedBox(height: 12),
              _InfoSection(title: 'INSTRUMENTO', text: current.instrumento),
              const SizedBox(height: 32),
            ]),
          ),
        ]),
      ),
    );
  }
}

class _InfoSection extends StatelessWidget {
  final String title, text;
  final List<String>? tags;
  const _InfoSection({required this.title, required this.text, this.tags});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.fondoCard,
        border: Border.all(color: Colors.white.withOpacity(.06)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: TextStyle(fontSize: 9, letterSpacing: 3, color: AppColors.ocre.withOpacity(.6))),
        const SizedBox(height: 10),
        Text(text, style: TextStyle(fontSize: 14, color: AppColors.crema.withOpacity(.6), height: 1.7)),
        if (tags != null) ...[
          const SizedBox(height: 10),
          Wrap(
            spacing: 6, runSpacing: 6,
            children: tags!.map((t) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.ocre.withOpacity(.1),
                border: Border.all(color: AppColors.ocre.withOpacity(.2)),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(t, style: TextStyle(fontSize: 10, color: AppColors.crema.withOpacity(.5))),
            )).toList(),
          ),
        ],
      ]),
    );
  }
}

// ══════════════════════════════════════
// SCREEN 6: ACERCA DE
// ══════════════════════════════════════
class AcercaDeScreen extends StatelessWidget {
  const AcercaDeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Acerca de')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(children: [
          Container(
            width: 100, height: 100,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [AppColors.ocre, AppColors.dorado]),
              shape: BoxShape.circle,
              boxShadow: [BoxShadow(color: AppColors.ocre.withOpacity(.4), blurRadius: 20, offset: const Offset(0, 6))],
            ),
            child: const Center(child: Text('🪘', style: TextStyle(fontSize: 48))),
          ),
          const SizedBox(height: 16),
          const Text('Voces Ancestrales',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: AppColors.crema)),
          const SizedBox(height: 4),
          Text('Versión 1.0.0', style: TextStyle(fontSize: 12, color: AppColors.ocre.withOpacity(.6))),
          const SizedBox(height: 32),
          const _AcercaCard(icon: '📖', title: 'Sobre el Proyecto',
              content: 'Aplicación móvil orientada a la recopilación, preservación y difusión de sonidos ancestrales de comunidades indígenas de Colombia, tomando como referencia el resguardo indígena del municipio de Chía, Cundinamarca.'),
          const SizedBox(height: 12),
          const _AcercaCard(icon: '👨‍🎓', title: 'Autor',
              content: 'José Eduardo Buelvas Baldovino'),
          const SizedBox(height: 12),
          const _AcercaCard(icon: '🏛️', title: 'Institución',
              content: 'Universidad Militar Nueva Granada\nFacultad de Estudios a Distancia'),
          const SizedBox(height: 12),
          const _AcercaCard(icon: '📚', title: 'Materia',
              content: 'Humanidades I - Antropología'),
          const SizedBox(height: 12),
          const _AcercaCard(icon: '👩‍🏫', title: 'Docente',
              content: 'Dra. Mónica Eliana Velasco Olarte'),
          const SizedBox(height: 12),
          const _AcercaCard(icon: '📅', title: 'Año', content: '2026'),
          const SizedBox(height: 12),
          const _AcercaCard(icon: '🙏', title: 'Agradecimientos',
              content: 'Al resguardo indígena del municipio de Chía por su disposición y apertura para compartir su patrimonio cultural sonoro con las nuevas generaciones.'),
          const SizedBox(height: 12),
          const _AcercaCard(icon: '🌍', title: 'Marco Legal',
              content: 'Este proyecto se enmarca en los principios de la UNESCO (2017) sobre patrimonio cultural inmaterial y el Ministerio de Cultura de Colombia (2018).'),
          const SizedBox(height: 32),
          Text('Hecho con ❤️ por Colombia',
              style: TextStyle(fontSize: 12, color: AppColors.crema.withOpacity(.3))),
          const SizedBox(height: 8),
          Text('© 2026 José Eduardo Buelvas Baldovino',
              style: TextStyle(fontSize: 11, color: AppColors.crema.withOpacity(.2))),
          const SizedBox(height: 32),
        ]),
      ),
    );
  }
}

class _AcercaCard extends StatelessWidget {
  final String icon, title, content;
  const _AcercaCard({required this.icon, required this.title, required this.content});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.fondoCard,
        border: Border.all(color: AppColors.ocre.withOpacity(.1)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(icon, style: const TextStyle(fontSize: 24)),
        const SizedBox(width: 14),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title,
              style: TextStyle(fontSize: 10, letterSpacing: 2, color: AppColors.ocre.withOpacity(.7))),
          const SizedBox(height: 4),
          Text(content,
              style: TextStyle(fontSize: 14, color: AppColors.crema.withOpacity(.7), height: 1.6)),
        ])),
      ]),
    );
  }
}
