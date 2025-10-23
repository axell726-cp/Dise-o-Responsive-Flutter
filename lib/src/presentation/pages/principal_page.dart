import 'package:app_ventas/src/presentation/widgets/CustomText.dart';
import 'package:flutter/material.dart';

class PrincipalPage extends StatelessWidget {
  const PrincipalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: const Text('Flutter Responsive PRO'),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Center(
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 600),
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Header mejorado
                        Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Theme.of(context).primaryColor,
                                Theme.of(context).colorScheme.secondary,
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Theme.of(
                                  context,
                                ).primaryColor.withOpacity(0.3),
                                blurRadius: 15,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              const Icon(
                                Icons.devices,
                                size: 48,
                                color: Colors.white,
                              ),
                              const SizedBox(height: 16),
                              CustomText(
                                text: '📱 Responsiveness in Flutter',
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Explora técnicas avanzadas de diseño responsivo',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.white.withOpacity(0.9),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 40),

                        // Botón PRO destacado
                        Container(
                          width: double.infinity,
                          height: 70,
                          margin: const EdgeInsets.only(bottom: 24),
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.pushNamed(context, 'pro-responsive');
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFED8936),
                              foregroundColor: Colors.white,
                              elevation: 12,
                              shadowColor: const Color(
                                0xFFED8936,
                              ).withOpacity(0.4),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.auto_awesome, size: 28),
                                const SizedBox(width: 12),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      '🚀 DISEÑO RESPONSIVO PRO',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      'Con Responsive Framework',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),

                        // Separador
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: Row(
                            children: [
                              Expanded(
                                child: Divider(color: Colors.grey.shade300),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                ),
                                child: Text(
                                  'Técnicas Básicas',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Theme.of(context).primaryColor,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Divider(color: Colors.grey.shade300),
                              ),
                            ],
                          ),
                        ),

                        // Grid de botones mejorado
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final isWide = constraints.maxWidth > 400;
                            return Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              children: [
                                _buildResponsiveButton(
                                  context: context,
                                  title: 'MediaQuery',
                                  subtitle: 'Información del dispositivo',
                                  icon: Icons.phone_android,
                                  color: const Color(0xFF4299E1),
                                  route: 'mediaQuery',
                                  isWide: isWide,
                                ),
                                _buildResponsiveButton(
                                  context: context,
                                  title: 'LayoutBuilder',
                                  subtitle: 'Construcción adaptativa',
                                  icon: Icons.build,
                                  color: const Color(0xFF48BB78),
                                  route: 'layoutBuilder',
                                  isWide: isWide,
                                ),
                                _buildResponsiveButton(
                                  context: context,
                                  title: 'OrientationBuilder',
                                  subtitle: 'Orientación de pantalla',
                                  icon: Icons.screen_rotation,
                                  color: const Color(0xFFED8936),
                                  route: 'orientation',
                                  isWide: isWide,
                                ),
                                _buildResponsiveButton(
                                  context: context,
                                  title: 'Expanded & Flexible',
                                  subtitle: 'Distribución de espacio',
                                  icon: Icons.expand,
                                  color: const Color(0xFF9F7AEA),
                                  route: 'expanded',
                                  isWide: isWide,
                                ),
                                _buildResponsiveButton(
                                  context: context,
                                  title: 'FractionallySizedBox',
                                  subtitle: 'Tamaños proporcionales',
                                  icon: Icons.crop_free,
                                  color: const Color(0xFF38B2AC),
                                  route: 'fractionally',
                                  isWide: isWide,
                                ),
                                _buildResponsiveButton(
                                  context: context,
                                  title: 'AspectRatio',
                                  subtitle: 'Proporciones de imagen',
                                  icon: Icons.aspect_ratio,
                                  color: const Color(0xFFEF4444),
                                  route: 'aspect',
                                  isWide: isWide,
                                ),
                                _buildResponsiveButton(
                                  context: context,
                                  title: 'Responsive Interface',
                                  subtitle: 'Interfaz completa',
                                  icon: Icons.web,
                                  color: const Color(0xFF8B5CF6),
                                  route: 'responsive-interface',
                                  isWide: isWide,
                                ),
                              ],
                            );
                          },
                        ),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildResponsiveButton({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required String route,
    required bool isWide,
  }) {
    final width = isWide
        ? (MediaQuery.of(context).size.width - 80) / 2
        : double.infinity;

    return SizedBox(
      width: width,
      height: 85,
      child: ElevatedButton(
        onPressed: () {
          Navigator.pushNamed(context, route);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          elevation: 8,
          shadowColor: color.withOpacity(0.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.all(12),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, size: 24, color: Colors.white),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.white.withOpacity(0.8),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
