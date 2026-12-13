import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/errores.dart';
import '../data/modelos/estado_objeto.dart';
import '../data/modelos/objeto.dart';
import '../providers/coleccion_providers.dart';
import '../providers/objeto_providers.dart';
import '../theme/app_theme.dart';
import '../utils/formato.dart';
import '../utils/validadores.dart';
import '../widgets/campos.dart';
import '../widgets/selector_chips.dart';

/// Formulario para añadir (HU-05, 06 y 07) o modificar (HU-10) un objeto.
class ObjetoFormPantalla extends StatefulWidget {
  const ObjetoFormPantalla({super.key, required this.coleccionId, this.original});

  final int coleccionId;

  /// Objeto que se edita; null si se está añadiendo uno nuevo.
  final Objeto? original;

  @override
  State<ObjetoFormPantalla> createState() => _ObjetoFormPantallaState();
}

class _ObjetoFormPantallaState extends State<ObjetoFormPantalla> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nombre;
  late final TextEditingController _descripcion;
  late final TextEditingController _precio;
  late final TextEditingController _lugar;
  late int _cantidad;
  late EstadoObjeto _estado;
  DateTime? _fecha;
  bool _guardando = false;

  @override
  void initState() {
    super.initState();
    final o = widget.original;
    _nombre = TextEditingController(text: o?.nombre ?? '');
    _descripcion = TextEditingController(text: o?.descripcion ?? '');
    _precio = TextEditingController(
      text: o?.precioCompraCent == null ? '' : Formato.centimosATexto(o!.precioCompraCent!),
    );
    _lugar = TextEditingController(text: o?.lugarCompra ?? '');
    _cantidad = o?.cantidad ?? 1;
    _estado = o?.estado ?? EstadoObjeto.excelente;
    _fecha = o?.fechaCompra;
  }

  @override
  void dispose() {
    _nombre.dispose();
    _descripcion.dispose();
    _precio.dispose();
    _lugar.dispose();
    super.dispose();
  }

  Future<void> _elegirFecha() async {
    final hoy = DateTime.now();
    final elegida = await showDatePicker(
      context: context,
      initialDate: _fecha ?? hoy,
      firstDate: DateTime(1950),
      lastDate: hoy, // no se puede comprar algo en el futuro
      helpText: 'Fecha de compra',
    );
    if (elegida != null) setState(() => _fecha = elegida);
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _guardando = true);
    final objetos = context.read<ObjetoProvider>();
    final colecciones = context.read<ColeccionProvider>();
    final mensajero = ScaffoldMessenger.of(context);
    final navegador = Navigator.of(context);
    final original = widget.original;
    try {
      final descripcion = _descripcion.text.trim();
      final lugar = _lugar.text.trim();
      await objetos.guardar(
        Objeto(
          id: original?.id,
          coleccionId: widget.coleccionId,
          nombre: _nombre.text.trim(),
          descripcion: descripcion.isEmpty ? null : descripcion,
          cantidad: _cantidad,
          precioCompraCent: Formato.aCentimos(_precio.text),
          fechaCompra: _fecha,
          lugarCompra: lugar.isEmpty ? null : lugar,
          estado: _estado,
          creadoEn: original?.creadoEn ?? DateTime.now(),
        ),
      );
      // Se recarga la lista de colecciones para que se actualicen sus totales.
      await colecciones.cargar();
      navegador.pop();
      mensajero.showSnackBar(
        SnackBar(content: Text(original == null ? 'Objeto añadido' : 'Objeto actualizado')),
      );
    } on ErrorValidacion catch (e) {
      if (!mounted) return;
      setState(() => _guardando = false);
      mensajero.showSnackBar(SnackBar(content: Text(e.mensaje)));
    } catch (_) {
      if (!mounted) return;
      setState(() => _guardando = false);
      mensajero.showSnackBar(const SnackBar(content: Text('No se pudo guardar. Inténtalo de nuevo.')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = AppPaleta.de(context);
    final esNuevo = widget.original == null;
    return Scaffold(
      appBar: AppBar(
        title: Text(esNuevo ? 'Añadir objeto' : 'Editar objeto'),
        backgroundColor: Colors.transparent,
        scrolledUnderElevation: 0,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          children: [
            TextFormField(
              controller: _nombre,
              textCapitalization: TextCapitalization.sentences,
              maxLength: 80,
              decoration: decoracionCampo(context, etiqueta: 'Nombre *', ayuda: 'Ej.: Charizard ex'),
              validator: (v) => Validadores.nombre(v, max: 80),
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _descripcion,
              textCapitalization: TextCapitalization.sentences,
              maxLength: 500,
              maxLines: 3,
              decoration: decoracionCampo(context, etiqueta: 'Descripción', ayuda: 'Edición, número, detalles...'),
              validator: (v) => Validadores.descripcion(v),
            ),
            const SizedBox(height: 8),
            _selectorCantidad(p),
            const TituloSeccion('Estado de conservación'),
            SelectorChips<EstadoObjeto>(
              opciones: EstadoObjeto.values,
              seleccionada: _estado,
              etiqueta: (e) => e.etiqueta,
              alCambiar: (e) => setState(() => _estado = e),
            ),
            const TituloSeccion('Datos de compra'),
            TextFormField(
              controller: _precio,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: decoracionCampo(
                context,
                etiqueta: 'Precio por unidad (€)',
                ayuda: 'Ej.: 30,00',
              ),
              validator: Validadores.precio,
            ),
            const SizedBox(height: 16),
            InkWell(
              onTap: _elegirFecha,
              borderRadius: BorderRadius.circular(14),
              child: InputDecorator(
                decoration: decoracionCampo(
                  context,
                  etiqueta: 'Fecha de compra',
                  sufijo: _fecha == null
                      ? const Icon(Icons.calendar_today_outlined)
                      : IconButton(
                          tooltip: 'Quitar fecha',
                          icon: const Icon(Icons.close),
                          onPressed: () => setState(() => _fecha = null),
                        ),
                ),
                child: Text(
                  _fecha == null ? 'Sin fecha' : Formato.fecha(_fecha!),
                  style: TextStyle(color: _fecha == null ? p.textoSuave : p.texto, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _lugar,
              textCapitalization: TextCapitalization.sentences,
              maxLength: 80,
              decoration: decoracionCampo(context, etiqueta: 'Lugar de compra', ayuda: 'Tienda, web, evento...'),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _guardando ? null : _guardar,
              style: FilledButton.styleFrom(
                backgroundColor: p.primario,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(52),
              ),
              child: Text(esNuevo ? 'Añadir objeto' : 'Guardar cambios'),
            ),
          ],
        ),
      ),
    );
  }

  /// Selector de cantidad con botones de restar y sumar (mínimo 1).
  Widget _selectorCantidad(AppPaleta p) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: p.superficie,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: p.borde),
      ),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Text('Cantidad', style: TextStyle(color: p.textoSuave, fontSize: 16)),
            ),
          ),
          IconButton(
            tooltip: 'Quitar una unidad',
            onPressed: _cantidad > 1 ? () => setState(() => _cantidad--) : null,
            icon: const Icon(Icons.remove_circle_outline),
          ),
          SizedBox(
            width: 44,
            child: Text(
              '$_cantidad',
              textAlign: TextAlign.center,
              style: TextStyle(color: p.texto, fontSize: 18, fontWeight: FontWeight.w800),
            ),
          ),
          IconButton(
            tooltip: 'Añadir una unidad',
            onPressed: _cantidad < 999 ? () => setState(() => _cantidad++) : null,
            icon: const Icon(Icons.add_circle_outline),
          ),
        ],
      ),
    );
  }
}
