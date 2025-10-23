import 'package:flutter/material.dart';

class ProResponsivePage extends StatelessWidget {
  const ProResponsivePage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTablet = screenWidth > 600;
    final isDesktop = screenWidth > 900;

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        title: const Text('🚀 Diseño Responsivo'),
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: isDesktop ? 64 : (isTablet ? 32 : 16),
            vertical: 16,
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: isDesktop ? 1200 : double.infinity,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildHeroSection(context, isTablet, isDesktop),
                const SizedBox(height: 32),
                _buildContentSection(context, isTablet, isDesktop),
                const SizedBox(height: 32),
                _buildFeatureGrid(context, isTablet, isDesktop),
                const SizedBox(height: 32),
                _buildActionSection(context, isTablet, isDesktop),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeroSection(
    BuildContext context,
    bool isTablet,
    bool isDesktop,
  ) {
    return FractionallySizedBox(
      widthFactor: 1.0,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Theme.of(context).primaryColor,
              Theme.of(context).colorScheme.secondary,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(isTablet ? 24 : 16),
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).primaryColor.withValues(alpha: 0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        padding: EdgeInsets.all(isDesktop ? 48 : (isTablet ? 32 : 24)),
        child: Column(
          children: [
            // Título principal con tamaño responsivo
            FractionallySizedBox(
              widthFactor: isTablet ? 0.8 : 0.95,
              child: Text(
                '🚀 Interfaz Responsiva PRO',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: isDesktop ? 40 : (isTablet ? 32 : 24),
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  height: 1.2,
                ),
              ),
            ),
            SizedBox(height: isTablet ? 24 : 16),
            // Subtítulo
            FractionallySizedBox(
              widthFactor: isTablet ? 0.85 : 0.9,
              child: Text(
                'Diseño adaptativo que se ve perfecto en cualquier dispositivo usando FractionallySizedBox y Flexible con técnicas responsivas avanzadas',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: isDesktop ? 18 : (isTablet ? 16 : 14),
                  color: Colors.white.withValues(alpha: 0.9),
                  height: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContentSection(
    BuildContext context,
    bool isTablet,
    bool isDesktop,
  ) {
    if (isTablet) {
      // Layout horizontal para tablet y desktop
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Flexible(
            flex: 3,
            child: _buildTextContent(context, isTablet, isDesktop),
          ),
          const SizedBox(width: 24),
          Flexible(
            flex: 2,
            child: _buildImageContent(context, isTablet, isDesktop),
          ),
        ],
      );
    } else {
      // Layout vertical para móvil
      return Column(
        children: [
          _buildImageContent(context, isTablet, isDesktop),
          const SizedBox(height: 24),
          _buildTextContent(context, isTablet, isDesktop),
        ],
      );
    }
  }

  Widget _buildTextContent(
    BuildContext context,
    bool isTablet,
    bool isDesktop,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Theme.of(
                context,
              ).colorScheme.secondary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.auto_awesome,
              color: Theme.of(context).colorScheme.secondary,
              size: isTablet ? 32 : 28,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Diseño Adaptativo Inteligente',
            style: TextStyle(
              fontSize: isDesktop ? 28 : (isTablet ? 24 : 20),
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Nuestro sistema utiliza técnicas avanzadas de diseño responsivo:'
            '\n\n• MediaQuery para información del dispositivo'
            '\n• FractionallySizedBox para dimensiones proporcionales'
            '\n• Flexible widgets para distribución inteligente'
            '\n• Adaptive layouts según el tamaño de pantalla'
            '\n• Tipografía escalable y espaciado dinámico'
            '\n• Breakpoints personalizados para cada dispositivo',
            style: TextStyle(
              fontSize: isDesktop ? 16 : (isTablet ? 15 : 14),
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.7),
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageContent(
    BuildContext context,
    bool isTablet,
    bool isDesktop,
  ) {
    return FractionallySizedBox(
      widthFactor: 1.0,
      child: Container(
        height: isDesktop ? 300 : (isTablet ? 250 : 200),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              Theme.of(context).colorScheme.secondary,
              Theme.of(context).colorScheme.secondary.withValues(alpha: 0.7),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Theme.of(
                context,
              ).colorScheme.secondary.withValues(alpha: 0.3),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Theme.of(context).colorScheme.secondary,
                      Theme.of(context).primaryColor,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.devices,
                        size: isTablet ? 80 : 60,
                        color: Colors.white,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Multi-Device',
                        style: TextStyle(
                          fontSize: isTablet ? 22 : 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Responsive Design',
                        style: TextStyle(
                          fontSize: isTablet ? 16 : 14,
                          color: Colors.white.withValues(alpha: 0.8),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureGrid(
    BuildContext context,
    bool isTablet,
    bool isDesktop,
  ) {
    final crossAxisCount = isDesktop ? 3 : (isTablet ? 2 : 1);

    return FractionallySizedBox(
      widthFactor: 1.0,
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text(
              'Características Responsive',
              style: TextStyle(
                fontSize: isDesktop ? 30 : (isTablet ? 26 : 22),
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 24),

            if (crossAxisCount == 1) ...[
              // Layout vertical para móvil
              _buildFeatureCard(
                context,
                Icons.smartphone,
                'Mobile First',
                'Optimizado para dispositivos móviles',
                Colors.blue,
                isTablet,
                isDesktop,
              ),
              const SizedBox(height: 16),
              _buildFeatureCard(
                context,
                Icons.tablet,
                'Tablet Ready',
                'Adaptado para tablets',
                Colors.green,
                isTablet,
                isDesktop,
              ),
              const SizedBox(height: 16),
              _buildFeatureCard(
                context,
                Icons.desktop_windows,
                'Desktop Pro',
                'Experiencia desktop completa',
                Colors.orange,
                isTablet,
                isDesktop,
              ),
            ] else ...[
              // Layout grid para tablet y desktop
              Wrap(
                spacing: 16,
                runSpacing: 16,
                children: [
                  SizedBox(
                    width:
                        (MediaQuery.of(context).size.width - 64 - 32) /
                        crossAxisCount,
                    child: _buildFeatureCard(
                      context,
                      Icons.smartphone,
                      'Mobile First',
                      'Optimizado para dispositivos móviles',
                      Colors.blue,
                      isTablet,
                      isDesktop,
                    ),
                  ),
                  SizedBox(
                    width:
                        (MediaQuery.of(context).size.width - 64 - 32) /
                        crossAxisCount,
                    child: _buildFeatureCard(
                      context,
                      Icons.tablet,
                      'Tablet Ready',
                      'Adaptado para tablets',
                      Colors.green,
                      isTablet,
                      isDesktop,
                    ),
                  ),
                  SizedBox(
                    width:
                        (MediaQuery.of(context).size.width - 64 - 32) /
                        crossAxisCount,
                    child: _buildFeatureCard(
                      context,
                      Icons.desktop_windows,
                      'Desktop Pro',
                      'Experiencia desktop completa',
                      Colors.orange,
                      isTablet,
                      isDesktop,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureCard(
    BuildContext context,
    IconData icon,
    String title,
    String description,
    Color color,
    bool isTablet,
    bool isDesktop,
  ) {
    return Container(
      padding: EdgeInsets.all(isTablet ? 20 : 16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: isTablet ? 28 : 24),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: TextStyle(
              fontSize: isTablet ? 18 : 16,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: TextStyle(
              fontSize: isTablet ? 15 : 14,
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.7),
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionSection(
    BuildContext context,
    bool isTablet,
    bool isDesktop,
  ) {
    return FractionallySizedBox(
      widthFactor: isDesktop ? 0.6 : (isTablet ? 0.8 : 1.0),
      child: Column(
        children: [
          // Botón principal
          SizedBox(
            height: isTablet ? 64 : 56,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('🎉 ¡Diseño responsivo en acción!'),
                    backgroundColor: Theme.of(context).colorScheme.secondary,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                );
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.rocket_launch, size: 24),
                  const SizedBox(width: 12),
                  Text(
                    'Probar Responsive Design',
                    style: TextStyle(
                      fontSize: isTablet ? 18 : 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Botones secundarios
          if (isTablet) ...[
            // Layout horizontal para tablet y desktop
            Row(
              children: [
                Flexible(
                  flex: 1,
                  child: SizedBox(
                    height: 48,
                    child: OutlinedButton(
                      onPressed: () => _showBreakpointInfo(context),
                      child: const Text('Info Breakpoints'),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Flexible(
                  flex: 1,
                  child: SizedBox(
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () => _showDeviceInfo(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                      ),
                      child: const Text('Info Dispositivo'),
                    ),
                  ),
                ),
              ],
            ),
          ] else ...[
            // Layout vertical para móvil
            SizedBox(
              height: 48,
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => _showBreakpointInfo(context),
                child: const Text('Ver Info Breakpoints'),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 48,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => _showDeviceInfo(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).primaryColor,
                ),
                child: const Text('Ver Info Dispositivo'),
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _showBreakpointInfo(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    String currentBreakpoint;

    if (screenWidth <= 600) {
      currentBreakpoint = 'MOBILE';
    } else if (screenWidth <= 900) {
      currentBreakpoint = 'TABLET';
    } else {
      currentBreakpoint = 'DESKTOP';
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('📱 Información de Breakpoints'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Breakpoint actual: $currentBreakpoint'),
            Text('Ancho actual: ${screenWidth.toInt()}px'),
            const SizedBox(height: 16),
            const Text('Breakpoints definidos:'),
            const Text('📱 MOBILE: 0 - 600px'),
            const Text('📱 TABLET: 601 - 900px'),
            const Text('💻 DESKTOP: 901px+'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showDeviceInfo(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final devicePixelRatio = MediaQuery.of(context).devicePixelRatio;
    final orientation = MediaQuery.of(context).orientation;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('📱 Información del Dispositivo'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Ancho: ${size.width.toInt()}px'),
            Text('Alto: ${size.height.toInt()}px'),
            Text('Orientación: ${orientation.name}'),
            Text('Pixel Ratio: ${devicePixelRatio.toStringAsFixed(1)}x'),
            Text('Ancho físico: ${(size.width * devicePixelRatio).toInt()}px'),
            Text('Alto físico: ${(size.height * devicePixelRatio).toInt()}px'),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Theme.of(
                  context,
                ).colorScheme.secondary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'Usando técnicas de MediaQuery y FractionallySizedBox para adaptación automática',
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.secondary,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
