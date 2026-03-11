import 'package:flutter/material.dart';

// 1. Definición de la clase Producto
class Producto {
  final String titulo;
  final String subtitulo;
  final String imgUrl;

  Producto({
    required this.titulo,
    required this.subtitulo,
    required this.imgUrl,
  });
}

void main() {
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 2. Lista de "diccionarios" (objetos Producto)
    final List<Producto> listaProductos = [
      Producto(
        titulo: 'Cámara Reflex Professional',
        subtitulo: 'Captura momentos inolvidables.',
        imgUrl:
            'https://raw.githubusercontent.com/SilvaLizet/Imagenes-para-flutter-6J---11-02-2026/refs/heads/main/cliente.jpg',
      ),
      Producto(
        titulo: 'Reloj Inteligente V2',
        subtitulo: 'Tu salud en tu muñeca.',
        imgUrl:
            'https://raw.githubusercontent.com/SilvaLizet/Imagenes-para-flutter-6J---11-02-2026/refs/heads/main/cliente2.jpg',
      ),
      Producto(
        titulo: 'Auriculares Premium',
        subtitulo: 'Sonido envolvente sin cables.',
        imgUrl:
            'https://raw.githubusercontent.com/SilvaLizet/Imagenes-para-flutter-6J---11-02-2026/refs/heads/main/cliente3.jpg',
      ),
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.deepPurple),
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Mi Tienda Digital',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.deepPurple,
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(10.0),
          // 3. Columna Principal
          child: Column(
            children: listaProductos.map((prod) {
              return Card(
                elevation: 5, // Sombreado
                margin: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  // 4. Fila dentro de la Tarjeta
                  child: Row(
                    children: [
                      // Imagen a la izquierda
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          prod.imgUrl,
                          width: 80,
                          height: 80,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 15), // Espaciado
                      // 5. Columna a la derecha con dos filas (textos)
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment
                              .start, // Alineado a la izquierda
                          children: [
                            // Primera fila: Título
                            Text(
                              prod.titulo,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.deepPurple,
                              ),
                            ),
                            const SizedBox(height: 5),
                            // Segunda fila: Subtítulo
                            Text(
                              prod.subtitulo,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[700],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
