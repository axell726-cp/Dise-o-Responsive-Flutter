import 'package:app_ventas/src/presentation/widgets/CustomText.dart';
import 'package:flutter/material.dart';

class LayoutBuilderPage extends StatelessWidget {
  const LayoutBuilderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.indigo[900],
      appBar: AppBar(
        title: const Text('Ejemplo LayoutBuilder'),
        backgroundColor: Colors.indigo,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 600;
          final width = constraints.maxWidth;
          final height = constraints.maxHeight;
          return Center(
            child: Container(
              width: width * (isWide ? 0.6 : 0.9),
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.05,
                vertical: height * 0.04,
              ),
              decoration: BoxDecoration(
                color: isWide ? Colors.white : Colors.indigo[100],
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: isWide
                  ? Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Layout Horizontal',
                                style: TextStyle(
                                  fontSize: width * 0.04,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: height * 0.02),
                              Text(
                                'Cuando el ancho es mayor a 600px, el contenido se muestra en horizontal.',
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: width * 0.04),
                        Image.asset(
                          'assets/img/fondito.jpeg',
                          width: width * 0.18,
                          height: height * 0.12,
                          fit: BoxFit.cover,
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        Text(
                          'Layout Vertical',
                          style: TextStyle(
                            fontSize: width * 0.06,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: height * 0.02),
                        Image.asset(
                          'assets/img/fondito.jpeg',
                          width: width * 0.5,
                          height: height * 0.15,
                          fit: BoxFit.cover,
                        ),
                        SizedBox(height: height * 0.02),
                        Text(
                          'Cuando el ancho es menor a 600px, el contenido se muestra en vertical.',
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
