import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/errores.dart';
import '../data/modelos/coleccion.dart';
import '../data/modelos/tipo_coleccion.dart';
import '../providers/coleccion_providers.dart';
import '../theme/app_theme.dart';
import '../utils/validadores.dart';
import '../widgets/campos.dart';
import '../widgets/selector_chips.dart';

/// Formulario para crear (HU-01) o modificar (HU-03) una colección.
class ColeccionFormPantalla extends StatefulWidget {
  const ColeccionFormPantalla({super.key, this.original});

  /// Colección que se edita; null si se está creando una nueva.
  final Coleccion? original;

  @override
  State<ColeccionFormPantalla> createState() => _ColeccionFormPantallaState();
}

class _ColeccionFormPantallaState extends State<ColeccionFormPantalla> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nombre;
  late String _tipo;
  late int _color;
  bool _guardando = false;

  @override
  void initState() {
    super.initState();
    final o = widget.original;
    _nombre = TextEditingController(text: o?.nombre ?? '');
    _tipo = o?.tipo ?? TipoColeccion.cartas;
    _color = o?.color ?? ColoresColeccion.porDefecto;
  }

  @override
  void dispose() {
    _nombre.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _guardando = true);
    final proveedor = context.read<ColeccionProvider>();
    final mensajero = ScaffoldMessenger.of(context);
    final navegador = Navigator.of(context);
    final original = widget.original;
    try {
      await proveedor.guardar(
        Coleccion(
          id: original?.id,
          nombre: _nombre.text.trim(),
          tipo: _tipo,
          color: _color,
          creadoEn: original?.creadoEn ?? DateTime.now(),
        ),
      );
      navegador.pop();
      mensajero.showSnackBar(
        SnackBar(content: Text(original == null ? 'Colección creada' : 'Colección actualizada')),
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
    final esNueva = widget.original == null;
    return Scaffold(
      appBar: AppBar(
        title: Text(esNueva ? 'Nueva colección' : 'Editar colección'),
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
              maxLength: 60,
              decoration: decoracionCampo(context, etiqueta: 'Nombre *', ayuda: 'Ej.: Pokémon TCG'),
              validator: (v) => Validadores.nombre(v, max: 60),
            ),
            const TituloSeccion('Tipo'),
            SelectorChips<String>(
              opciones: TipoColeccion.todos,
              seleccionada: _tipo,
              etiqueta: (t) => t,
              icono: TipoColeccion.icono,
              alCambiar: (t) => setState(() => _tipo = t),
            ),
            const TituloSeccion('Color'),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final c in ColoresColeccion.todos)
                  Semantics(
                    button: true,
                    selected: c == _color,
                    label: 'Color de la colección',
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () => setState(() => _color = c),
                      child: Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: Color(c),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: c == _color ? p.texto : Colors.transparent,
                            width: 3,
                          ),
                        ),
                        child: c == _color ? const Icon(Icons.check, color: Colors.white) : null,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 32),
            FilledButton(
              onPressed: _guardando ? null : _guardar,
              style: FilledButton.styleFrom(
                backgroundColor: p.primario,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(52),
              ),
              child: Text(esNueva ? 'Crear colección' : 'Guardar cambios'),
            ),
          ],
        ),
      ),
    );
  }
}
