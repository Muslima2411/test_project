import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:async';

// Models
abstract class CakeComponent {
  String get name;
  String get emoji;
  Color get color;
  double get priceModifier;
}

class CakeFlavor implements CakeComponent {
  @override
  final String name;
  @override
  final String emoji;
  @override
  final Color color;
  @override
  final double priceModifier;

  const CakeFlavor({
    required this.name,
    required this.emoji,
    required this.color,
    required this.priceModifier,
  });
}

class CreamType implements CakeComponent {
  @override
  final String name;
  @override
  final String emoji;
  @override
  final Color color;
  @override
  final double priceModifier;

  const CreamType({
    required this.name,
    required this.emoji,
    required this.color,
    required this.priceModifier,
  });
}

class Topping implements CakeComponent {
  @override
  final String name;
  @override
  final String emoji;
  @override
  final Color color;
  @override
  final double priceModifier;

  const Topping({
    required this.name,
    required this.emoji,
    required this.color,
    required this.priceModifier,
  });
}

enum CakeSize {
  small(name: 'Small', multiplier: 0.8),
  medium(name: 'Medium', multiplier: 1.0),
  large(name: 'Large', multiplier: 1.5),
  xlParty(name: 'XL Party Size', multiplier: 2.0);

  const CakeSize({required this.name, required this.multiplier});

  final String name;
  final double multiplier;
}

class CakeOrder {
  final CakeFlavor flavor;
  final CreamType cream;
  final Topping topping;
  final CakeSize size;
  final int layers;

  const CakeOrder({
    required this.flavor,
    required this.cream,
    required this.topping,
    required this.size,
    required this.layers,
  });

  CakeOrder copyWith({
    CakeFlavor? flavor,
    CreamType? cream,
    Topping? topping,
    CakeSize? size,
    int? layers,
  }) {
    return CakeOrder(
      flavor: flavor ?? this.flavor,
      cream: cream ?? this.cream,
      topping: topping ?? this.topping,
      size: size ?? this.size,
      layers: layers ?? this.layers,
    );
  }
}

// Constants
class AppConstants {
  static const double baseCakePrice = 25.0;
  static const double pricePerLayer = 8.0;
  static const int maxLayers = 4;
  static const int minLayers = 1;

  // Animation durations
  static const Duration bounceAnimationDuration = Duration(milliseconds: 800);
  static const Duration fadeAnimationDuration = Duration(milliseconds: 600);
  static const Duration selectionAnimationDuration = Duration(
    milliseconds: 300,
  );
}

// Theme
class AppTheme {
  static const Color primaryPink = Color(0xFFF9C5D1);
  static const Color accentPink = Color(0xFFFFA6B8);
  static const Color backgroundCream = Color(0xFFFFF8F2);
  static const Color cardBackground = Colors.white;
  static const Color textPrimary = Color(0xFF8B3E5D);
  static const Color dropdownBackground = Color(0xFFFCE8D5);
  static const Color actionGreen = Color(0xFFB8E6B8);

  static final LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [backgroundCream, Color(0xFFFCE8D5), primaryPink.withOpacity(0.3)],
  );

  static ThemeData get theme => ThemeData(
    primaryColor: primaryPink,
    scaffoldBackgroundColor: backgroundCream,
    textTheme: GoogleFonts.poppinsTextTheme().copyWith(
      bodyMedium: GoogleFonts.poppins(color: textPrimary),
      titleLarge: GoogleFonts.poppins(
        color: textPrimary,
        fontWeight: FontWeight.bold,
      ),
      titleMedium: GoogleFonts.poppins(
        color: textPrimary,
        fontWeight: FontWeight.w600,
      ),
      titleSmall: GoogleFonts.poppins(
        color: textPrimary,
        fontWeight: FontWeight.w600,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: accentPink,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
        elevation: 8,
        shadowColor: accentPink.withOpacity(0.3),
        textStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600),
      ),
    ),
  );
}

// Data Repository
class CakeRepository {
  static const List<CakeFlavor> flavors = [
    CakeFlavor(
      name: 'Vanilla',
      emoji: '🍰',
      color: Color(0xFFFFF9E6),
      priceModifier: 0.0,
    ),
    CakeFlavor(
      name: 'Chocolate',
      emoji: '🎂',
      color: Color(0xFFD4A574),
      priceModifier: 2.0,
    ),
    CakeFlavor(
      name: 'Red Velvet',
      emoji: '❤️',
      color: Color(0xFFE8A5A5),
      priceModifier: 5.0,
    ),
    CakeFlavor(
      name: 'Strawberry',
      emoji: '🍓',
      color: Color(0xFFFFC1CC),
      priceModifier: 3.0,
    ),
    CakeFlavor(
      name: 'Lemon',
      emoji: '🍋',
      color: Color(0xFFFFF8DC),
      priceModifier: 5.0,
    ),
  ];

  static const List<CreamType> creams = [
    CreamType(
      name: 'Whipped Cream',
      emoji: '',
      color: Color(0xFFFFFFF0),
      priceModifier: 0.0,
    ),
    CreamType(
      name: 'Buttercream',
      emoji: '',
      color: Color(0xFFFFF8DC),
      priceModifier: 2.0,
    ),
    CreamType(
      name: 'Fondant',
      emoji: '',
      color: Color(0xFFFFE4E1),
      priceModifier: 8.0,
    ),
    CreamType(
      name: 'Chocolate Ganache',
      emoji: '',
      color: Color(0xFFD2B48C),
      priceModifier: 6.0,
    ),
  ];

  static const List<Topping> toppings = [
    Topping(
      name: 'Rainbow Sprinkles',
      emoji: '',
      color: Colors.transparent,
      priceModifier: 3.0,
    ),
    Topping(
      name: 'Fresh Berries',
      emoji: '',
      color: Colors.transparent,
      priceModifier: 5.0,
    ),
    Topping(
      name: 'Chocolate Chips',
      emoji: '',
      color: Colors.transparent,
      priceModifier: 3.0,
    ),
    Topping(
      name: 'Edible Flowers',
      emoji: '',
      color: Colors.transparent,
      priceModifier: 12.0,
    ),
    Topping(
      name: 'Gold Dust',
      emoji: '',
      color: Colors.transparent,
      priceModifier: 15.0,
    ),
    Topping(
      name: 'Mini Macarons',
      emoji: '',
      color: Colors.transparent,
      priceModifier: 10.0,
    ),
  ];
}

// Services
abstract class IPriceCalculator {
  double calculatePrice(CakeOrder order);
}

class PriceCalculatorService implements IPriceCalculator {
  @override
  double calculatePrice(CakeOrder order) {
    final basePrice = AppConstants.baseCakePrice;
    final layerPrice = order.layers * AppConstants.pricePerLayer;
    final flavorPrice = order.flavor.priceModifier;
    final creamPrice = order.cream.priceModifier;
    final toppingPrice = order.topping.priceModifier;

    final subtotal =
        basePrice + layerPrice + flavorPrice + creamPrice + toppingPrice;
    return subtotal * order.size.multiplier;
  }
}

// State Management
class CakeCustomizerNotifier extends ValueNotifier<CakeOrder> {
  static final CakeCustomizerNotifier _instance =
  CakeCustomizerNotifier._internal();
  factory CakeCustomizerNotifier() => _instance;

  CakeCustomizerNotifier._internal()
      : super(
    CakeOrder(
      flavor: CakeRepository.flavors.first,
      cream: CakeRepository.creams.first,
      topping: CakeRepository.toppings.first,
      size: CakeSize.medium,
      layers: 2,
    ),
  );

  void updateFlavor(CakeFlavor flavor) {
    value = value.copyWith(flavor: flavor);
  }

  void updateCream(CreamType cream) {
    value = value.copyWith(cream: cream);
  }

  void updateTopping(Topping topping) {
    value = value.copyWith(topping: topping);
  }

  void updateSize(CakeSize size) {
    value = value.copyWith(size: size);
  }

  void updateLayers(int layers) {
    if (layers >= AppConstants.minLayers && layers <= AppConstants.maxLayers) {
      value = value.copyWith(layers: layers);
    }
  }
}

// Widgets
class AnimatedCakePreview extends StatefulWidget {
  final CakeOrder order;

  const AnimatedCakePreview({super.key, required this.order});

  @override
  State<AnimatedCakePreview> createState() => _AnimatedCakePreviewState();
}

class _AnimatedCakePreviewState extends State<AnimatedCakePreview>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: AppConstants.bounceAnimationDuration,
      vsync: this,
    );
    _animation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));
    _controller.forward();
  }

  @override
  void didUpdateWidget(AnimatedCakePreview oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.order != widget.order) {
      _controller.reset();
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.scale(
          scale: _animation.value,
          child: Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppTheme.cardBackground,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryPink.withOpacity(0.3),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: _buildCakeVisualization(),
          ),
        );
      },
    );
  }

  Widget _buildCakeVisualization() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Your Dream Cake',
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        _buildCakeLayers(),
        const SizedBox(height: 12),
        Text(
          '${widget.order.size.name} ${widget.order.flavor.name} Cake',
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppTheme.textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildCakeLayers() {
    return Expanded(
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // Cake layers - all same size, stacked vertically
          ...List.generate(widget.order.layers, (index) {
            return Positioned(
              bottom: index * 22.0, // Stack layers on top of each other
              child: Container(
                width: 100.0, // Same width for all layers
                height: 25.0, // Same height for all layers
                decoration: BoxDecoration(
                  color: widget.order.flavor.color,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: widget.order.cream.color, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Center(
                  child: Container(
                    width: 80.0,
                    height: 3.0,
                    decoration: BoxDecoration(
                      color: widget.order.cream.color,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ),
            );
          }),

          // Cake base plate
          Positioned(
            bottom: -5,
            child: Container(
              width: 120.0,
              height: 8.0,
              decoration: BoxDecoration(
                color: AppTheme.textPrimary.withOpacity(0.3),
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),

          // Topping indicator on the very top
          if (widget.order.topping.name.isNotEmpty)
            Positioned(
              bottom: (widget.order.layers * 22.0) + 5, // Above the top layer
              child: Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: _getToppingColor(widget.order.topping.name),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: _getToppingColor(widget.order.topping.name).withOpacity(0.3),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(
                  _getToppingIcon(widget.order.topping.name),
                  size: 14,
                  color: Colors.white,
                ),
              ),
            ),

        ],
      ),
    );



  }

  Color _getToppingColor(String topping) {
    switch (topping.toLowerCase()) {
      case 'cherry':
        return Colors.redAccent;
      case 'strawberry':
        return Colors.pink;
      case 'chocolate':
        return Colors.brown;
      case 'blueberry':
        return Colors.blueAccent;
      default:
        return Colors.grey;
    }
  }

  IconData _getToppingIcon(String topping) {
    switch (topping.toLowerCase()) {
      case 'cherry':
        return Icons.circle;
      case 'strawberry':
        return Icons.favorite; // heart for strawberry
      case 'chocolate':
        return Icons.stop_circle_outlined;
      case 'blueberry':
        return Icons.blur_circular;
      default:
        return Icons.star;
    }
  }

}

class CustomDropdown<T> extends StatelessWidget {
  final String title;
  final T value;
  final List<T> items;
  final ValueChanged<T?> onChanged;
  final String Function(T) getDisplayName;
  final String Function(T) getEmoji;

  const CustomDropdown({
    super.key,
    required this.title,
    required this.value,
    required this.items,
    required this.onChanged,
    required this.getDisplayName,
    required this.getEmoji,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppTheme.dropdownBackground,
                AppTheme.dropdownBackground.withOpacity(0.7),
              ],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppTheme.primaryPink.withOpacity(0.3)),
          ),
          child: DropdownButton<T>(
            value: items.contains(value) ? value : null,
            onChanged: onChanged,
            isExpanded: true,
            underline: const SizedBox(),
            icon: const Icon(
              Icons.keyboard_arrow_down_rounded,
              color: AppTheme.textPrimary,
            ),
            items: items.map((item) {
              final emoji = getEmoji(item);
              return DropdownMenuItem<T>(
                value: item,
                child: Row(
                  children: [
                    if (emoji.isNotEmpty) ...[
                      Text(emoji, style: const TextStyle(fontSize: 18)),
                      const SizedBox(width: 8),
                    ],
                    Text(
                      getDisplayName(item),
                      style: GoogleFonts.poppins(
                        color: AppTheme.textPrimary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class LayerSelector extends StatelessWidget {
  final int selectedLayers;
  final ValueChanged<int> onLayerChanged;

  const LayerSelector({
    super.key,
    required this.selectedLayers,
    required this.onLayerChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Number of Layers',
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(AppConstants.maxLayers, (index) {
            final layers = index + 1;
            final isSelected = selectedLayers == layers;

            return _LayerButton(
              layers: layers,
              isSelected: isSelected,
              onTap: () => onLayerChanged(layers),
            );
          }),
        ),
      ],
    );
  }
}

class _LayerButton extends StatelessWidget {
  final int layers;
  final bool isSelected;
  final VoidCallback onTap;

  const _LayerButton({
    required this.layers,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppConstants.selectionAnimationDuration,
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.accentPink : AppTheme.dropdownBackground,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: isSelected ? AppTheme.textPrimary : Colors.transparent,
            width: 2,
          ),
          boxShadow: isSelected
              ? [
            BoxShadow(
              color: AppTheme.accentPink.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ]
              : [],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$layers',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.white : AppTheme.textPrimary,
              ),
            ),
            Text(
              'Layer${layers > 1 ? 's' : ''}',
              style: GoogleFonts.poppins(
                fontSize: 10,
                color: isSelected ? Colors.white : AppTheme.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ActionButton extends StatelessWidget {
  final String text;
  final Color color;
  final VoidCallback onPressed;

  const ActionButton({
    super.key,
    required this.text,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          elevation: 0,
        ),
        child: Text(
          text,
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}

// Main App
void main() {
  runApp(const CakeCustomizerApp());
}

// Splash Screen
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _scaleController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _fadeController, curve: Curves.easeIn));

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut),
    );

    // Start animations
    _fadeController.forward();
    _scaleController.forward();

    // Navigate to home after delay
    Timer(const Duration(milliseconds: 3000), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
            const HomePage(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            },
            transitionDuration: const Duration(milliseconds: 800),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
        decoration: BoxDecoration(gradient: AppTheme.backgroundGradient),
    child: Center(
    child: AnimatedBuilder(
    animation: Listenable.merge([_fadeAnimation, _scaleAnimation]),
    builder: (context, child) {
    return FadeTransition(
    opacity: _fadeAnimation,
    child: Transform.scale(
    scale: _scaleAnimation.value,
    child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
    // App Icon/Logo placeholder
    Container(
    width: 120,
    height: 120,
    decoration: BoxDecoration(
    color: AppTheme.cardBackground,
    shape: BoxShape.circle,
    boxShadow: [
    BoxShadow(
    color: AppTheme.primaryPink.withOpacity(0.3),
    blurRadius: 20,
    offset: const Offset(0, 10),
    ),
    ],
    ),
    child: const Icon(
    Icons.cake_rounded,
    size: 60,
    color: AppTheme.accentPink,
    ),
    ),

    const SizedBox(height: 40),

    // App Title
    Text(
    'Dreamy Cake',
    style: GoogleFonts.poppins(
    fontSize: 36,
    fontWeight: FontWeight.bold,
    color: AppTheme.textPrimary,
    letterSpacing: 1.2,
    ),
    ),

    const SizedBox(height: 8),

    Text(
    'Studio',
    style: GoogleFonts.poppins(
    fontSize: 28,
    fontWeight: FontWeight.w300,
    color: AppTheme.textPrimary.withOpacity(0.8),
    letterSpacing: 2.0,
    ),
    ),

    const SizedBox(height: 30),

    // Subtitle
    Text(
    'Create Your Perfect Cake',
    style: GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppTheme.textPrimary.withOpacity(0.7),
    letterSpacing: 0.5,
    ),
    ),

    const SizedBox(height: 60),

      // // Loading indicator
      // SizedBox(
      //   width: 40,
      //   height: 40,
      //   child: CircularProgressIndicator(
      //     valueColor: AlwaysStoppedAnimation<Color>(
      //       AppTheme.accentPink,
      //     ),
      //     strokeWidth: 3,
      //   ),
      // ),
    ],
    ),
    ),
    );
    },
    ),
    ),
        ),
    );
  }
}

class CakeCustomizerApp extends StatelessWidget {
  const CakeCustomizerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dreamy Cake Studio',
      theme: AppTheme.theme,
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late final CakeCustomizerNotifier _notifier;
  late final IPriceCalculator _priceCalculator;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _notifier = CakeCustomizerNotifier();
    _priceCalculator = PriceCalculatorService();

    _fadeController = AnimationController(
      duration: AppConstants.fadeAnimationDuration,
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _fadeController, curve: Curves.easeIn));

    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: AppTheme.backgroundGradient),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: ValueListenableBuilder<CakeOrder>(
                  valueListenable: _notifier,
                  builder: (context, order, child) {
                    return Column(
                      children: [
                        _buildHeader(),
                        const SizedBox(height: 20),
                        AnimatedCakePreview(order: order),
                        const SizedBox(height: 30),
                        _buildCustomizationCard(order),
                        const SizedBox(height: 30),
                        _buildActionButtons(order),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Dreamy Cake Studio',
            style: GoogleFonts.poppins(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomizationCard(CakeOrder order) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.cardBackground,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryPink.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Customize Your Dream',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 20),

          CustomDropdown<CakeFlavor>(
            title: 'Cake Flavor',
            value: order.flavor,
            items: CakeRepository.flavors,
            onChanged: (flavor) => _notifier.updateFlavor(flavor!),
            getDisplayName: (flavor) => flavor.name,
            getEmoji: (flavor) => flavor.emoji,
          ),
          const SizedBox(height: 16),

          CustomDropdown<CreamType>(
            title: 'Cream Type',
            value: order.cream,
            items: CakeRepository.creams,
            onChanged: (cream) => _notifier.updateCream(cream!),
            getDisplayName: (cream) => cream.name,
            getEmoji: (cream) => cream.emoji,
          ),
          const SizedBox(height: 16),

          CustomDropdown<Topping>(
            title: 'Special Topping',
            value: order.topping,
            items: CakeRepository.toppings,
            onChanged: (topping) => _notifier.updateTopping(topping!),
            getDisplayName: (topping) => topping.name,
            getEmoji: (topping) => topping.emoji,
          ),
          const SizedBox(height: 16),

          CustomDropdown<CakeSize>(
            title: 'Size',
            value: order.size,
            items: CakeSize.values,
            onChanged: (size) => _notifier.updateSize(size!),
            getDisplayName: (size) => size.name,
            getEmoji: (size) => '',
          ),
          const SizedBox(height: 20),

          LayerSelector(
            selectedLayers: order.layers,
            onLayerChanged: _notifier.updateLayers,
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(CakeOrder order) {
    return Row(
      children: [
        Expanded(
          child: ActionButton(
            text: 'Preview',
            color: AppTheme.accentPink,
            onPressed: () => _showCakePreview(order),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ActionButton(
            text: 'Order Now',
            color: AppTheme.actionGreen,
            onPressed: () => _orderCake(order),
          ),
        ),
      ],
    );
  }

  void _showCakePreview(CakeOrder order) {
    final price = _priceCalculator.calculatePrice(order);

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppTheme.cardBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          title: Text(
            'Your Dream Cake',
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          content: SizedBox(
            width: double.maxFinite,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppTheme.backgroundCream,
                        AppTheme.dropdownBackground,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    children: [
                      Text(
                        '${order.flavor.name} Cake',
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'with ${order.cream.name}',
                        style: GoogleFonts.poppins(fontSize: 16),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'topped with ${order.topping.name}',
                        style: GoogleFonts.poppins(fontSize: 16),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Size: ${order.size.name}',
                        style: GoogleFonts.poppins(fontSize: 16),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${order.layers} Layer${order.layers > 1 ? 's' : ''}',
                        style: GoogleFonts.poppins(fontSize: 16),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Estimated Price: ${price.toStringAsFixed(2)}',
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'Close',
                style: GoogleFonts.poppins(
                  color: AppTheme.primaryPink,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _orderCake(order);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.accentPink,
              ),
              child: Text(
                'Order Now',
                style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        );
      },
    );
  }

  void _orderCake(CakeOrder order) {
    final price = _priceCalculator.calculatePrice(order);

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: AppTheme.cardBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          title: const Text('🎉 Order Placed! 🎉'),
          content: Text(
            'Your beautiful ${order.flavor.name} cake will be ready for pickup in 2-3 hours!\n\nTotal: ${price.toStringAsFixed(2)} \n\n Thank you for choosing Dreamy Cake Studio! 💕',
            style: const TextStyle(fontSize: 16),
          ),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.actionGreen,
              ),
              child: const Text('Yay! 🎊'),
            ),
          ],
        );
      },
    );
  }
}