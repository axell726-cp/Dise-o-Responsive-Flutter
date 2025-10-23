import 'package:app_ventas/src/presentation/widgets/CustomText.dart';
import 'package:flutter/material.dart';

class MediaQueryPage extends StatelessWidget {
  const MediaQueryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final isWide = width > 600;
    return Scaffold(
      backgroundColor: isWide ? Colors.blueGrey[900] : Colors.deepPurple[900],
      appBar: AppBar(
        title: const Text('Ejemplo MediaQuery'),
        backgroundColor: isWide ? Colors.blueGrey : Colors.deepPurple,
      ),
      body: Center(
        child: Container(
          width: width * (isWide ? 0.6 : 0.9),
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.05,
            vertical: height * 0.04,
          ),
          decoration: BoxDecoration(
            color: isWide ? Colors.blueGrey[800] : Colors.deepPurple[800],
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                isWide ? 'Pantalla Ancha' : 'Pantalla Estrecha',
                style: TextStyle(
                  fontSize: width * (isWide ? 0.04 : 0.06),
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: height * 0.03),
              Image.asset(
                'assets/img/fondito.jpeg',
                width: width * (isWide ? 0.3 : 0.5),
                height: height * (isWide ? 0.2 : 0.15),
                fit: BoxFit.cover,
              ),
              SizedBox(height: height * 0.03),
              FractionallySizedBox(
                widthFactor: isWide ? 0.5 : 0.8,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isWide
                        ? Colors.blueGrey
                        : Colors.deepPurple,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.04,
                      vertical: height * 0.02,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          isWide
                              ? '¡Estás en modo escritorio!'
                              : '¡Estás en modo móvil!',
                        ),
                        backgroundColor: isWide
                            ? Colors.blueGrey
                            : Colors.deepPurple,
                      ),
                    );
                  },
                  child: Text(
                    isWide ? 'Modo Escritorio' : 'Modo Móvil',
                    style: TextStyle(fontSize: width * 0.04),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
