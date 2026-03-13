import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/planilla.dart';
import '../bloc/planillas_bloc.dart';
import '../bloc/planillas_event.dart';

class GeneratorPage extends StatefulWidget {
  const GeneratorPage({super.key});

  @override
  State<GeneratorPage> createState() => _GeneratorPageState();
}

class _GeneratorPageState extends State<GeneratorPage> {
  int _selectedTipoIndex = 0;
  int _selectedPlomeriaSection = 0;
  int _selectedElectricidadSection = 0;

  final _nombreObraCtrl = TextEditingController();
  final _clienteCtrl = TextEditingController();
  final _direccionCtrl = TextEditingController();
  final _telefonoCtrl = TextEditingController();
  final _manoObraCtrl = TextEditingController(text: '0');
  final _cantidadBanosCtrl = TextEditingController(text: '1');

  final List<MaterialItem> _materialesSeleccionados = [];

  List<MaterialItem> _catalogoPlomeria() => const [
        // Sección Baño - basado en tu planilla de cuaderno
        MaterialItem(
          id: 'bano_codo_tigre_4',
          nombre: 'Codo PVC Tigre 4"',
          precioUnitario: 10,
          categoria: 'Baño',
          medida: '4"',
          cantidad: 0,
        ),
        MaterialItem(
          id: 'bano_codo_tigre_3',
          nombre: 'Codo PVC Tigre 3"',
          precioUnitario: 8,
          categoria: 'Baño',
          medida: '3"',
          cantidad: 0,
        ),
        MaterialItem(
          id: 'bano_codo_tigre_2',
          nombre: 'Codo PVC Tigre 2"',
          precioUnitario: 6,
          categoria: 'Baño',
          medida: '2"',
          cantidad: 0,
        ),
        MaterialItem(
          id: 'bano_codo_tigre_1_1_2',
          nombre: 'Codo PVC Tigre 1 1/2"',
          precioUnitario: 5,
          categoria: 'Baño',
          medida: '1 1/2"',
          cantidad: 0,
        ),
        MaterialItem(
          id: 'bano_semicodo_tigre_4',
          nombre: 'Semicodo PVC Tigre 4"',
          precioUnitario: 9,
          categoria: 'Baño',
          medida: '4"',
          cantidad: 0,
        ),
        MaterialItem(
          id: 'bano_semicodo_tigre_3',
          nombre: 'Semicodo PVC Tigre 3"',
          precioUnitario: 7,
          categoria: 'Baño',
          medida: '3"',
          cantidad: 0,
        ),
        MaterialItem(
          id: 'bano_semicodo_tigre_2',
          nombre: 'Semicodo PVC Tigre 2"',
          precioUnitario: 5.5,
          categoria: 'Baño',
          medida: '2"',
          cantidad: 0,
        ),
        MaterialItem(
          id: 'bano_semicodo_tigre_1_1_2',
          nombre: 'Semicodo PVC Tigre 1 1/2"',
          precioUnitario: 4.5,
          categoria: 'Baño',
          medida: '1 1/2"',
          cantidad: 0,
        ),
        MaterialItem(
          id: 'bano_tee_tigre_4',
          nombre: 'Tee PVC Tigre 4"',
          precioUnitario: 11,
          categoria: 'Baño',
          medida: '4"',
          cantidad: 0,
        ),
        MaterialItem(
          id: 'bano_tee_tigre_3',
          nombre: 'Tee PVC Tigre 3"',
          precioUnitario: 9,
          categoria: 'Baño',
          medida: '3"',
          cantidad: 0,
        ),
        MaterialItem(
          id: 'bano_tee_tigre_2',
          nombre: 'Tee PVC Tigre 2"',
          precioUnitario: 7,
          categoria: 'Baño',
          medida: '2"',
          cantidad: 0,
        ),
        MaterialItem(
          id: 'bano_tee_tigre_1_1_2',
          nombre: 'Tee PVC Tigre 1 1/2"',
          precioUnitario: 6,
          categoria: 'Baño',
          medida: '1 1/2"',
          cantidad: 0,
        ),
        MaterialItem(
          id: 'bano_yee_tigre_4',
          nombre: 'Yee PVC Tigre 4"',
          precioUnitario: 11,
          categoria: 'Baño',
          medida: '4"',
          cantidad: 0,
        ),
        MaterialItem(
          id: 'bano_yee_tigre_3',
          nombre: 'Yee PVC Tigre 3"',
          precioUnitario: 9,
          categoria: 'Baño',
          medida: '3"',
          cantidad: 0,
        ),
        MaterialItem(
          id: 'bano_yee_tigre_2',
          nombre: 'Yee PVC Tigre 2"',
          precioUnitario: 7,
          categoria: 'Baño',
          medida: '2"',
          cantidad: 0,
        ),
        MaterialItem(
          id: 'bano_yee_tigre_1_1_2',
          nombre: 'Yee PVC Tigre 1 1/2"',
          precioUnitario: 6,
          categoria: 'Baño',
          medida: '1 1/2"',
          cantidad: 0,
        ),
        MaterialItem(
          id: 'bano_caja_escuadra_4',
          nombre: 'Caja de escuadra 4"',
          precioUnitario: 12,
          categoria: 'Baño',
          medida: '4"',
          cantidad: 0,
        ),
        MaterialItem(
          id: 'bano_caja_escuadra_3',
          nombre: 'Caja de escuadra 3"',
          precioUnitario: 10,
          categoria: 'Baño',
          medida: '3"',
          cantidad: 0,
        ),
        MaterialItem(
          id: 'bano_caja_escuadra_2',
          nombre: 'Caja de escuadra 2"',
          precioUnitario: 8,
          categoria: 'Baño',
          medida: '2"',
          cantidad: 0,
        ),
        // Cierres de agua (frío / caliente)
        MaterialItem(
          id: 'bano_cierre_agua_frio_1_1_2',
          nombre: 'Cierre de agua frío 1 1/2"',
          precioUnitario: 7,
          categoria: 'Baño',
          medida: '1 1/2"',
          cantidad: 0,
        ),
        MaterialItem(
          id: 'bano_cierre_agua_caliente_1_1_2',
          nombre: 'Cierre de agua caliente 1 1/2"',
          precioUnitario: 7,
          categoria: 'Baño',
          medida: '1 1/2"',
          cantidad: 0,
        ),
        // Accesorios
        MaterialItem(
          id: 'bano_llave_paso_italy_3_4',
          nombre: 'Llave de paso Italy 3/4"',
          precioUnitario: 9,
          categoria: 'Accesorios',
          medida: '3/4"',
          cantidad: 0,
        ),
        MaterialItem(
          id: 'bano_codo_terminal_tupy_3_4',
          nombre: 'Codo terminal Tupy 3/4"',
          precioUnitario: 4,
          categoria: 'Accesorios',
          medida: '3/4"',
          cantidad: 0,
        ),
        MaterialItem(
          id: 'bano_codo_terminal_tupy_1_2',
          nombre: 'Codo terminal Tupy 1/2"',
          precioUnitario: 3.5,
          categoria: 'Accesorios',
          medida: '1/2"',
          cantidad: 0,
        ),
        MaterialItem(
          id: 'bano_tapon_codo_terminal_3_4',
          nombre: 'Tapón para codo terminal 3/4"',
          precioUnitario: 2.5,
          categoria: 'Accesorios',
          medida: '3/4"',
          cantidad: 0,
        ),
        MaterialItem(
          id: 'bano_tapon_codo_terminal_1_2',
          nombre: 'Tapón para codo terminal 1/2"',
          precioUnitario: 2,
          categoria: 'Accesorios',
          medida: '1/2"',
          cantidad: 0,
        ),
        // Otros ejemplos existentes de plomería
        MaterialItem(
          id: 'tubo_pvc_drenaje_2',
          nombre: 'Tubo PVC Drenaje',
          precioUnitario: 55,
          categoria: 'Drenaje',
          medida: '2"',
          cantidad: 0,
        ),
        MaterialItem(
          id: 'codo_45_drenaje_3',
          nombre: 'Codo 45° Drenaje',
          precioUnitario: 15,
          categoria: 'Drenaje',
          medida: '3"',
          cantidad: 0,
        ),
        MaterialItem(
          id: 'codo_90_drenaje_3',
          nombre: 'Codo 90° Drenaje',
          precioUnitario: 18,
          categoria: 'Fluviales',
          medida: '3"',
          cantidad: 0,
        ),
        MaterialItem(
          id: 'tuberia_piscina_pvc',
          nombre: 'Tubería PVC Piscina',
          precioUnitario: 80,
          categoria: 'Piscina',
          medida: 'm',
          cantidad: 0,
        ),
      ];

  List<MaterialItem> _catalogoElectricidad() => const [
        MaterialItem(
          id: 'cable_thw_12',
          nombre: 'Cable THW #12',
          precioUnitario: 10,
          categoria: 'Cuartos',
          medida: 'm',
          cantidad: 0,
        ),
        MaterialItem(
          id: 'toma_simple',
          nombre: 'Toma corriente simple',
          precioUnitario: 3,
          categoria: 'Cuartos',
          medida: 'pieza',
          cantidad: 0,
        ),
        MaterialItem(
          id: 'reflector_led',
          nombre: 'Reflector LED exterior',
          precioUnitario: 45,
          categoria: 'Iluminación',
          medida: 'pieza',
          cantidad: 0,
        ),
        MaterialItem(
          id: 'breaker_fuerza',
          nombre: 'Breaker 2x30A fuerza',
          precioUnitario: 25,
          categoria: 'Fuerza',
          medida: 'pieza',
          cantidad: 0,
        ),
        MaterialItem(
          id: 'toma_especial_220',
          nombre: 'Toma especial 220V',
          precioUnitario: 18,
          categoria: 'Especiales',
          medida: 'pieza',
          cantidad: 0,
        ),
      ];

  void _agregarMaterial(MaterialItem base) {
    final existente =
        _materialesSeleccionados.where((m) => m.id == base.id).toList();
    if (existente.isEmpty) {
      setState(() {
        _materialesSeleccionados.add(base.copyWith(cantidad: 1));
      });
    } else {
      final actual = existente.first;
      final nuevo = actual.copyWith(cantidad: actual.cantidad + 1);
      setState(() {
        final idx = _materialesSeleccionados.indexOf(actual);
        _materialesSeleccionados[idx] = nuevo;
      });
    }
  }

  void _incrementarMaterial(MaterialItem material) {
    _agregarMaterial(material);
  }

  void _disminuirMaterial(MaterialItem material) {
    final idx = _materialesSeleccionados.indexWhere((m) => m.id == material.id);
    if (idx == -1) return;
    final actual = _materialesSeleccionados[idx];
    final nuevaCantidad = actual.cantidad - 1;
    setState(() {
      if (nuevaCantidad <= 0) {
        _materialesSeleccionados.removeAt(idx);
      } else {
        _materialesSeleccionados[idx] =
            actual.copyWith(cantidad: nuevaCantidad);
      }
    });
  }

  void _eliminarMaterial(MaterialItem material) {
    setState(() {
      _materialesSeleccionados.removeWhere((m) => m.id == material.id);
    });
  }

  void _cambiarCantidadMaterial(MaterialItem material, int nuevaCantidad) {
    final idx = _materialesSeleccionados.indexWhere((m) => m.id == material.id);
    if (idx == -1) return;
    setState(() {
      if (nuevaCantidad <= 0) {
        _materialesSeleccionados.removeAt(idx);
      } else {
        _materialesSeleccionados[idx] =
            material.copyWith(cantidad: nuevaCantidad);
      }
    });
  }

  double get _totalMateriales =>
      _materialesSeleccionados.fold(0, (p, m) => p + m.subtotal);

  double get _manoObra =>
      double.tryParse(_manoObraCtrl.text.replaceAll(',', '.')) ?? 0;

  double get _total => _totalMateriales + _manoObra;

  void _guardarPlanilla() {
    if (_nombreObraCtrl.text.isEmpty || _clienteCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Nombre de la obra y cliente son obligatorios'),
        ),
      );
      return;
    }

    if (_materialesSeleccionados.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content:
              Text('Agrega al menos un material antes de guardar la planilla'),
        ),
      );
      return;
    }

    final tipo = _selectedTipoIndex == 0
        ? TipoPlanilla.plomeria
        : TipoPlanilla.electricidad;

    final parsedBanos = int.tryParse(_cantidadBanosCtrl.text.trim());
    final planilla = Planilla(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      nombreObra: _nombreObraCtrl.text,
      cliente: _clienteCtrl.text,
      direccion: _direccionCtrl.text,
      telefono: _telefonoCtrl.text,
      fecha: DateTime.now(),
      tipo: tipo,
      // Importante: usamos una copia para no vaciar la planilla
      // cuando limpiamos la lista local después de guardar.
      materiales: List<MaterialItem>.from(_materialesSeleccionados),
      manoDeObra: _manoObra,
      cantidadBanos: (parsedBanos == null || parsedBanos <= 0) ? 1 : parsedBanos,
    );

    context.read<PlanillasBloc>().add(GuardarPlanillaEvent(planilla));

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Planilla guardada')),
    );

    setState(() {
      _materialesSeleccionados.clear();
      _manoObraCtrl.text = '0';
    });
  }

  @override
  Widget build(BuildContext context) {
    final isSmallWidth = MediaQuery.of(context).size.width < 600;
    final isPlomeria = _selectedTipoIndex == 0;
    final catalogoBase =
        isPlomeria ? _catalogoPlomeria() : _catalogoElectricidad();
    final seccionesPlomeria = ['Baño', 'Drenaje', 'Fluviales', 'Piscina'];
    final seccionesElectricidad = ['Cuartos', 'Iluminación', 'Fuerza', 'Especiales'];
    final seccionActual = isPlomeria
        ? seccionesPlomeria[_selectedPlomeriaSection]
        : seccionesElectricidad[_selectedElectricidadSection];
    final catalogo = catalogoBase
        .where((m) => m.categoria == seccionActual)
        .toList();

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Banner superior para anuncios
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: AppColors.primary,
            ),
            child: Row(
              children: const [
                Text(
                  'Herramientas Pro',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Spacer(),
                Text(
                  'Comprar ya',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Icon(Icons.description_outlined,
                  size: 26, color: AppColors.primary),
              SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Generador de Planillas',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Selecciona el tipo de trabajo y crea presupuestos profesionales',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _TipoCard(
                  title: 'Planillas de Plomería',
                  icon: Icons.opacity,
                  selected: isPlomeria,
                  onTap: () => setState(() => _selectedTipoIndex = 0),
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _TipoCard(
                  title: 'Planillas de Electricidad',
                  icon: Icons.bolt,
                  selected: !isPlomeria,
                  onTap: () => setState(() => _selectedTipoIndex = 1),
                  color: AppColors.accent,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Expanded(
            child: isSmallWidth
                ? ListView(
                    children: [
                      Card(
                        elevation: 1,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Datos de la Obra',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 12),
                              _ColoredField(
                                controller: _nombreObraCtrl,
                                label: 'Nombre de la Obra *',
                                hint: 'Ej: Instalación plomería casa',
                              ),
                              const SizedBox(height: 10),
                              _ColoredField(
                                controller: _clienteCtrl,
                                label: 'Cliente *',
                              ),
                              const SizedBox(height: 10),
                              _ColoredField(
                                controller: _direccionCtrl,
                                label: 'Dirección',
                              ),
                              const SizedBox(height: 10),
                              _ColoredField(
                                controller: _telefonoCtrl,
                                label: 'Teléfono',
                              ),
                              const SizedBox(height: 10),
                              _ColoredField(
                                controller: _cantidadBanosCtrl,
                                label: 'Cantidad de baños en la obra',
                                hint: 'Ej: 2',
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      _SeccionSelector(
                        isPlomeria: isPlomeria,
                        seccionesPlomeria: seccionesPlomeria,
                        seccionesElectricidad: seccionesElectricidad,
                        selectedPlomeria: _selectedPlomeriaSection,
                        selectedElectricidad: _selectedElectricidadSection,
                        onChangedPlomeria: (i) =>
                            setState(() => _selectedPlomeriaSection = i),
                        onChangedElectricidad: (i) =>
                            setState(() => _selectedElectricidadSection = i),
                      ),
                      const SizedBox(height: 8),
                      _MaterialesList(
                        catalogo: catalogo,
                        onAgregar: _agregarMaterial,
                      ),
                      const SizedBox(height: 12),
                      _BannerInferior(),
                      const SizedBox(height: 16),
                      _ResumenWidget(
                        manoObraCtrl: _manoObraCtrl,
                        materiales: _materialesSeleccionados,
                        totalMateriales: _totalMateriales,
                        total: _total,
                        onGuardar: _guardarPlanilla,
                        onIncrementar: _incrementarMaterial,
                        onDisminuir: _disminuirMaterial,
                        onEliminar: _eliminarMaterial,
                        onCambiarCantidad: _cambiarCantidadMaterial,
                      ),
                    ],
                  )
                : Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: ListView(
                          children: [
                            Card(
                              elevation: 1,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Datos de la Obra',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    _ColoredField(
                                      controller: _nombreObraCtrl,
                                      label: 'Nombre de la Obra *',
                                      hint: 'Ej: Instalación plomería casa',
                                    ),
                                    const SizedBox(height: 10),
                                    _ColoredField(
                                      controller: _clienteCtrl,
                                      label: 'Cliente *',
                                    ),
                                    const SizedBox(height: 10),
                                    _ColoredField(
                                      controller: _direccionCtrl,
                                      label: 'Dirección',
                                    ),
                                    const SizedBox(height: 10),
                                    _ColoredField(
                                      controller: _telefonoCtrl,
                                      label: 'Teléfono',
                                    ),
                                    const SizedBox(height: 10),
                                    _ColoredField(
                                      controller: _cantidadBanosCtrl,
                                      label: 'Cantidad de baños en la obra',
                                      hint: 'Ej: 2',
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            _SeccionSelector(
                              isPlomeria: isPlomeria,
                              seccionesPlomeria: seccionesPlomeria,
                              seccionesElectricidad: seccionesElectricidad,
                              selectedPlomeria: _selectedPlomeriaSection,
                              selectedElectricidad: _selectedElectricidadSection,
                              onChangedPlomeria: (i) =>
                                  setState(() => _selectedPlomeriaSection = i),
                              onChangedElectricidad: (i) => setState(
                                  () => _selectedElectricidadSection = i),
                            ),
                            const SizedBox(height: 8),
                            _MaterialesList(
                              catalogo: catalogo,
                              onAgregar: _agregarMaterial,
                            ),
                            const SizedBox(height: 80),
                            const SizedBox(height: 12),
                            _BannerInferior(),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _ResumenWidget(
                          manoObraCtrl: _manoObraCtrl,
                          materiales: _materialesSeleccionados,
                          totalMateriales: _totalMateriales,
                          total: _total,
                          onGuardar: _guardarPlanilla,
                          onIncrementar: _incrementarMaterial,
                          onDisminuir: _disminuirMaterial,
                          onEliminar: _eliminarMaterial,
                          onCambiarCantidad: _cambiarCantidadMaterial,
                        ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _ResumenWidget extends StatelessWidget {
  final TextEditingController manoObraCtrl;
  final List<MaterialItem> materiales;
  final double totalMateriales;
  final double total;
  final VoidCallback onGuardar;
  final void Function(MaterialItem) onIncrementar;
  final void Function(MaterialItem) onDisminuir;
  final void Function(MaterialItem) onEliminar;
  final void Function(MaterialItem, int) onCambiarCantidad;

  const _ResumenWidget({
    required this.manoObraCtrl,
    required this.materiales,
    required this.totalMateriales,
    required this.total,
    required this.onGuardar,
    required this.onIncrementar,
    required this.onDisminuir,
    required this.onEliminar,
    required this.onCambiarCantidad,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Resumen del Presupuesto',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: manoObraCtrl,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Mano de Obra',
                prefixText: '\$ ',
              ),
            ),
            const SizedBox(height: 12),
            Text('Materiales: \$${totalMateriales.toStringAsFixed(2)}'),
            const SizedBox(height: 4),
            Text(
              'Total: \$${total.toStringAsFixed(2)}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '${materiales.length} material(es) agregado(s)',
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 260,
              child: materiales.isEmpty
                  ? const Center(
                      child: Text(
                        'No has agregado materiales todavía.',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    )
                  : ListView.separated(
                      itemCount: materiales.length,
                      separatorBuilder: (_, __) =>
                          const Divider(height: 12, thickness: 0.5),
                      itemBuilder: (context, index) {
                        final m = materiales[index];
                        return Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    m.nombre,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${m.medida} • \$${m.precioUnitario.toStringAsFixed(2)}',
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  tooltip: 'Disminuir cantidad',
                                  icon: const Icon(
                                    Icons.remove_circle_outline,
                                    size: 20,
                                  ),
                                  onPressed: () => onDisminuir(m),
                                ),
                                SizedBox(
                                  width: 44,
                                  child: TextField(
                                    key: ValueKey('qty_${m.id}'),
                                    textAlign: TextAlign.center,
                                    keyboardType:
                                        const TextInputType.numberWithOptions(
                                      decimal: false,
                                      signed: false,
                                    ),
                                    decoration: const InputDecoration(
                                      isDense: true,
                                      contentPadding:
                                          EdgeInsets.symmetric(vertical: 4),
                                      border: UnderlineInputBorder(),
                                    ),
                                    controller: TextEditingController(
                                      text: m.cantidad.toString(),
                                    ),
                                    onSubmitted: (value) {
                                      final parsed =
                                          int.tryParse(value.trim()) ?? 0;
                                      onCambiarCantidad(m, parsed);
                                    },
                                  ),
                                ),
                                IconButton(
                                  tooltip: 'Aumentar cantidad',
                                  icon: const Icon(
                                    Icons.add_circle_outline,
                                    size: 20,
                                  ),
                                  onPressed: () => onIncrementar(m),
                                ),
                                IconButton(
                                  tooltip: 'Eliminar material',
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    color: Colors.red,
                                    size: 20,
                                  ),
                                  onPressed: () => onEliminar(m),
                                ),
                              ],
                            ),
                          ],
                        );
                      },
                    ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: AppColors.neonBlue.withOpacity(0.05),
              ),
              child: Row(
                children: const [
                  Icon(Icons.star, color: AppColors.accent, size: 20),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Hazte Premium y guarda planillas ilimitadas con tu logo y PDF profesional.',
                      style: TextStyle(fontSize: 11),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onGuardar,
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.save_outlined, size: 20),
                    SizedBox(width: 8),
                    Text('Guardar Planilla'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SeccionSelector extends StatelessWidget {
  final bool isPlomeria;
  final List<String> seccionesPlomeria;
  final List<String> seccionesElectricidad;
  final int selectedPlomeria;
  final int selectedElectricidad;
  final ValueChanged<int> onChangedPlomeria;
  final ValueChanged<int> onChangedElectricidad;

  const _SeccionSelector({
    required this.isPlomeria,
    required this.seccionesPlomeria,
    required this.seccionesElectricidad,
    required this.selectedPlomeria,
    required this.selectedElectricidad,
    required this.onChangedPlomeria,
    required this.onChangedElectricidad,
  });

  @override
  Widget build(BuildContext context) {
    final secciones = isPlomeria ? seccionesPlomeria : seccionesElectricidad;
    final selectedIndex =
        isPlomeria ? selectedPlomeria : selectedElectricidad;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          isPlomeria ? 'Sección de Plomería' : 'Sección de Electricidad',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            for (var i = 0; i < secciones.length; i++)
              ChoiceChip(
                label: Text(secciones[i]),
                selected: i == selectedIndex,
                onSelected: (_) {
                  if (isPlomeria) {
                    onChangedPlomeria(i);
                  } else {
                    onChangedElectricidad(i);
                  }
                },
              ),
          ],
        ),
      ],
    );
  }
}

class _MaterialesList extends StatelessWidget {
  final List<MaterialItem> catalogo;
  final void Function(MaterialItem) onAgregar;

  const _MaterialesList({
    required this.catalogo,
    required this.onAgregar,
  });

  @override
  Widget build(BuildContext context) {
    if (catalogo.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 24),
        child: Text(
          'No hay materiales definidos para esta sección todavía.',
          style: TextStyle(color: Colors.grey),
        ),
      );
    }
    return Column(
      children: catalogo
          .map(
            (m) => Card(
              margin: const EdgeInsets.symmetric(vertical: 4),
              child: ListTile(
                title: Text(m.nombre),
                subtitle: Text(
                  '\$${m.precioUnitario.toStringAsFixed(2)} por ${m.medida} • ${m.categoria}',
                ),
                trailing: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                  ),
                  onPressed: () => onAgregar(m),
                  child: const Text('+ Agregar'),
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

class _BannerInferior extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: AppColors.primary,
      ),
      child: Row(
        children: const [
          Text(
            'Herramientas Pro',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          Spacer(),
          Text(
            'Ver catálogo',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _TipoCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;
  final Color color;

  const _TipoCard({
    required this.title,
    required this.icon,
    required this.selected,
    required this.onTap,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: selected ? color : Colors.white,
        boxShadow: [
          if (selected)
            BoxShadow(
              color: color.withOpacity(0.35),
              blurRadius: 18,
              offset: const Offset(0, 10),
            ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 14),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icon,
                  size: 28,
                  color: selected ? Colors.white : Colors.black54,
                ),
                const SizedBox(height: 8),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: selected ? Colors.white : Colors.black87,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ColoredField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String? hint;

  const _ColoredField({
    required this.controller,
    required this.label,
    this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withOpacity(0.4), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
        color: Colors.white,
      ),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
      ),
    );
  }
}


