import 'package:flutter/material.dart';

void main() {
  runApp(const DietasApp());
}

class DietasApp extends StatelessWidget {
  const DietasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Healthy Diet App',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color.fromARGB(
          255,
          29,
          28,
          28,
        ), // Gris casi negro profundo
        colorScheme: const ColorScheme.dark().copyWith(
          secondary: Colors.limeAccent,
          primary: const Color(0xFF1E1E1E),
        ),
      ),
      home: const DietGridScreen(),
    );
  }
}

class DietGridScreen extends StatelessWidget {
  const DietGridScreen({super.key});

  // 👇 ESTA ES LA LISTA QUE DEBES MODIFICAR 👇
  // He asignado una imagen específica y profesional a cada dieta.
  // Simplemente cambia la URL en 'imageUrl' por la que tú quieras.
  final List<Map<String, dynamic>> dietas = const [
    {
      'title': 'Keto Pro',
      'rating': 5.0,
      'cal': '1200 kcal',
      'imageUrl':
          'https://raw.githubusercontent.com/LuisABC08/Imagenes-Luis-Cazares/refs/heads/main/platillo11.jpg', // Plato keto con aguacate
    },
    {
      'title': 'Ayuno Intermitente',
      'rating': 4.5,
      'cal': '1500 kcal',
      'imageUrl':
          'https://raw.githubusercontent.com/LuisABC08/Imagenes-Luis-Cazares/refs/heads/main/platillo12.jpg', // Gran bowl de ensalada
    },
    {
      'title': 'Vegana Balance',
      'rating': 4.0,
      'cal': '1800 kcal',
      'imageUrl':
          'https://raw.githubusercontent.com/LuisABC08/Imagenes-Luis-Cazares/refs/heads/main/imagen9.jpg', // Bowl vegano colorido
    },
    {
      'title': 'Mediterránea',
      'rating': 5.0,
      'cal': '2000 kcal',
      'imageUrl':
          'https://raw.githubusercontent.com/LuisABC08/Imagenes-Luis-Cazares/refs/heads/main/imagen1.jpg', // Pasta y pescado mediterráneo
    },
    {
      'title': 'Paleo Orgánica',
      'rating': 4.5,
      'cal': '1600 kcal',
      'imageUrl':
          'https://raw.githubusercontent.com/LuisABC08/Imagenes-Luis-Cazares/refs/heads/main/imagen10.jpg', // Carne y verduras paleo
    },
    {
      'title': 'Hiperproteica',
      'rating': 4.0,
      'cal': '2200 kcal',
      'imageUrl':
          'https://raw.githubusercontent.com/LuisABC08/Imagenes-Luis-Cazares/refs/heads/main/imagen2.jpg', // Pechuga de pollo asada
    },
    {
      'title': 'Detox Verde',
      'rating': 3.5,
      'cal': '1000 kcal',
      'imageUrl':
          'https://raw.githubusercontent.com/LuisABC08/Imagenes-Luis-Cazares/refs/heads/main/imagen3.jpg', // Zumo verde detox
    },
    {
      'title': 'Baja en Carbos',
      'rating': 4.5,
      'cal': '1400 kcal',
      'imageUrl':
          'https://raw.githubusercontent.com/LuisABC08/Imagenes-Luis-Cazares/refs/heads/main/imagen4.jpg', // Pescado con verduras
    },
    {
      'title': 'Plan Musculación',
      'rating': 5.0,
      'cal': '2800 kcal',
      'imageUrl':
          'https://raw.githubusercontent.com/LuisABC08/Imagenes-Luis-Cazares/refs/heads/main/imagen5.jpg', // Plato con arroz y carne
    },
    {
      'title': 'Dieta DASH',
      'rating': 4.0,
      'cal': '1900 kcal',
      'imageUrl':
          'https://raw.githubusercontent.com/LuisABC08/Imagenes-Luis-Cazares/refs/heads/main/imagen6.jpg', // Variedad de alimentos saludables
    },
    {
      'title': 'Bowl Energético',
      'rating': 4.5,
      'cal': '1750 kcal',
      'imageUrl':
          'https://raw.githubusercontent.com/LuisABC08/Imagenes-Luis-Cazares/refs/heads/main/imagen7.jpg', // Bowl de açaí con frutas
    },
    {
      'title': 'Sirtfood Diet',
      'rating': 3.5,
      'cal': '1300 kcal',
      'imageUrl':
          'https://raw.githubusercontent.com/LuisABC08/Imagenes-Luis-Cazares/refs/heads/main/imagen8.jpg', // Plato con pollo y fresas
    },
    {
      'title': 'Anti-Inflamatoria',
      'rating': 4.0,
      'cal': '1650 kcal',
      'imageUrl':
          'https://raw.githubusercontent.com/LuisABC08/Imagenes-Luis-Cazares/refs/heads/main/imagen9.jpg', // Salmón y espárragos
    },
    {
      'title': 'Flexitariana',
      'rating': 4.5,
      'cal': '1850 kcal',
      'imageUrl':
          'https://raw.githubusercontent.com/LuisABC08/Imagenes-Luis-Cazares/refs/heads/main/platillo13.jpg', // Plato mixto con verduras y proteína
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        title: const Padding(
          padding: EdgeInsets.only(left: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hola, NutriApp',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              Text(
                'Planes de Hoy',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
        actions: [
          IconButton(
            icon: const CircleAvatar(
              backgroundColor: Color(0xFF2C2C2C),
              child: Icon(Icons.person, color: Colors.limeAccent, size: 20),
            ),
            onPressed: () {},
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        itemCount: dietas.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.75, // Proporción elegante
        ),
        itemBuilder: (context, index) {
          final dieta = dietas[index];
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Stack(
                children: [
                  // Imagen de fondo (específica para cada contenedor)
                  Positioned.fill(
                    child: Image.network(
                      dieta['imageUrl']!, // ✅ Usamos la URL específica de la lista
                      fit: BoxFit.cover,
                      // Muestra un indicador de carga mientras baja la foto
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return const Center(
                          child: CircularProgressIndicator(
                            color: Colors.limeAccent,
                          ),
                        );
                      },
                      // Muestra un icono de error si la URL no funciona
                      errorBuilder: (context, error, stackTrace) =>
                          const Center(
                            child: Icon(
                              Icons.broken_image,
                              size: 40,
                              color: Colors.grey,
                            ),
                          ),
                    ),
                  ),
                  // Degradado para legibilidad del texto
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.1),
                            Colors.black.withOpacity(0.9),
                          ],
                        ),
                      ),
                    ),
                  ),
                  // Contenido de texto
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          dieta['cal']!,
                          style: const TextStyle(
                            color: Colors.limeAccent,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          dieta['title']!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        // Estrellas
                        Row(
                          children: List.generate(5, (starIndex) {
                            return Icon(
                              starIndex < dieta['rating']!.floor()
                                  ? Icons.star
                                  : Icons.star_border,
                              size: 14,
                              color: Colors.limeAccent,
                            );
                          }),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
