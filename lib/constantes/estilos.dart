import 'package:flutter/material.dart';
import 'colores.dart';

// estilos de texto para rreutilizar
const TextStyle estiloTitulo = TextStyle(
  fontSize: 22,
  fontWeight: FontWeight.bold,
  color: colorTexto,
);

const TextStyle estiloSubtitulo = TextStyle(
  fontSize: 16,
  fontWeight: FontWeight.w600,
  color: colorTexto,
);

const TextStyle estiloCuerpo = TextStyle(fontSize: 14, color: colorTexto);

const TextStyle estiloSuave = TextStyle(fontSize: 13, color: colorTextoSuave);

// Decoracion general  texto
InputDecoration decoracionCampo(String etiqueta, {String? pista}) {
  return InputDecoration(
    labelText: etiqueta,
    hintText: pista,
    labelStyle: const TextStyle(color: colorTextoSuave),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: colorBorde),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: colorBorde),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: colorPrimario),
    ),
    filled: true,
    fillColor: colorTarjeta,
  );
}
