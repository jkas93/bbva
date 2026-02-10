import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:firebase_core/firebase_core.dart';
import 'services/contact_service.dart';

// ==========================================
// Configuración y Tema
// ==========================================
const Color kBbvaNavy = Color(0xFF001391); // Azul oscuro institucional
const Color kBbvaBlue = Color(0xFF001391); // Azul primario
const Color kBbvaCyan = Color(0xFF8AE1EA); // Turquesa (Botones acción)
const Color kBbvaWhite = Colors.white;
const Color kTextDark = Color(0xFF121212);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp();
  } catch (e) {
    print("Error inicializando Firebase: $e");
    // En web, si no hay opciones, fallará.
  }
  runApp(const BBVAProtoApp());
}

class BBVAProtoApp extends StatelessWidget {
  const BBVAProtoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Prototipo BBVA',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Benton',
        primaryColor: kBbvaNavy,
        scaffoldBackgroundColor: Colors.white,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kBbvaBlue,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}

// ==========================================
// 1. Splash Screen (Carga Inicial)
// ==========================================
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 5), () {
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (_) => const HomeScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBbvaNavy,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(40.0),
          child: Image.asset(
            'assets/images/logo_bbva.png',
            width: 200,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}

// ==========================================
// 2. Home Screen
// ==========================================
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const String bgImage =
        "https://images.unsplash.com/photo-1507525428034-b723cf961d3e?q=80&w=2073&auto=format&fit=crop";

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.network(
              bgImage,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(color: kBbvaBlue);
              },
              errorBuilder: (context, error, stackTrace) =>
                  Container(color: kBbvaBlue),
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.black.withOpacity(0.3), Colors.transparent],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20.0,
                    vertical: 15,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'BBVA',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Column(
                        children: [
                          GestureDetector(
                            onTap: () => _showMenu(context),
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: kBbvaNavy.withOpacity(0.6),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.menu,
                                color: Colors.white,
                                size: 24,
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Menú',
                            style: TextStyle(color: Colors.white, fontSize: 10),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEBF5FB),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            '¡Ya estás en tu\napp!',
                            style: TextStyle(
                              color: Color(0xFF070e44),
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'TiemposRegular',
                              height: 1.2,
                            ),
                          ),
                          CircleAvatar(
                            backgroundColor: Color(0xFFAEDEE4),
                            child: Text(
                              'JK',
                              style: TextStyle(
                                color: Color(0xFF001391),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: kBbvaNavy,
                          ),
                          child: const Text('Ir a mis productos'),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                  ),
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Pagos al toque',
                        style: TextStyle(
                          color: Color(0xFF070e44),
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'TiemposRegular',
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              border: Border.all(color: kBbvaNavy),
                              shape: BoxShape.circle,
                            ),
                            child: const Text(
                              'plin',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: kBbvaNavy,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Plinea fácil, sin efectivo y a todo el Perú',
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      GestureDetector(
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            backgroundColor: Colors.transparent,
                            // FONDO OSCURO EN EL PRIMER MODAL
                            barrierColor: const Color(
                              0xFF001391,
                            ).withOpacity(0.85),
                            builder: (context) => const TransferFormSheet(),
                          );
                        },
                        child: Column(
                          children: [
                            Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.grey.shade300),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black12,
                                    blurRadius: 4,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.person_add_alt_outlined,
                                color: kBbvaBlue,
                                size: 28,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Otro número',
                              style: TextStyle(
                                color: kBbvaBlue,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.person_add, color: kBbvaNavy),
              title: const Text(
                'Agregar Contacto',
                style: TextStyle(color: kBbvaNavy),
              ),
              onTap: () {
                Navigator.pop(context);
                _showAddContactDialog(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showAddContactDialog(BuildContext context) {
    final phoneController = TextEditingController();
    final nameController = TextEditingController();
    final contactService = ContactService();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(
          'Agregar Contacto',
          style: TextStyle(color: kBbvaNavy),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'Celular'),
            ),
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Nombre'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (phoneController.text.isNotEmpty &&
                  nameController.text.isNotEmpty) {
                await contactService.saveContact(
                  phoneController.text,
                  nameController.text,
                );
                if (context.mounted) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Contacto guardado')),
                  );
                }
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: kBbvaBlue),
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// 3. Formulario Modal (MODIFICADO: Sin campo Nombre)
// ==========================================
class TransferFormSheet extends StatefulWidget {
  final String? initialPhone;
  final String? initialAmount;
  final String? initialName; // Concept or Name
  final String? initialWallet;

  const TransferFormSheet({
    super.key,
    this.initialPhone,
    this.initialAmount,
    this.initialName,
    this.initialWallet,
  });

  @override
  State<TransferFormSheet> createState() => _TransferFormSheetState();
}

class _TransferFormSheetState extends State<TransferFormSheet> {
  final _phoneController = TextEditingController();
  final _amountController = TextEditingController();
  // CAMBIO: Usamos este controlador para el Concepto, que actuará como Nombre
  final _conceptController = TextEditingController();
  final ContactService _contactService = ContactService();

  String _selectedWallet = 'Plin'; // Default
  bool _isLoadingContact = false;
  String? _foundContactName;

  bool _isButtonEnabled = false;

  void _validate() {
    setState(() {
      // Si encontramos contacto, el nombre (concepto) puede estar vacío (se usará el del contacto)
      // Si NO encontramos, el concepto es OBLIGATORIO.
      bool hasName =
          _foundContactName != null || _conceptController.text.isNotEmpty;
      _isButtonEnabled =
          _phoneController.text.isNotEmpty &&
          _amountController.text.isNotEmpty &&
          hasName;
    });
  }

  Future<void> _checkContact(String phone) async {
    if (phone.length >= 9) {
      setState(() => _isLoadingContact = true);
      String? name = await _contactService.getContactName(phone);
      setState(() {
        _isLoadingContact = false;
        _foundContactName = name;
        if (name != null) {
          _conceptController.text = name; // Auto-fill for UX
        }
      });
      _validate();
    } else {
      setState(() {
        _foundContactName = null;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    if (widget.initialPhone != null)
      _phoneController.text = widget.initialPhone!;
    if (widget.initialAmount != null)
      _amountController.text = widget.initialAmount!;
    if (widget.initialName != null)
      _conceptController.text = widget.initialName!;
    if (widget.initialWallet != null) _selectedWallet = widget.initialWallet!;

    _phoneController.addListener(() {
      _validate();
      _checkContact(_phoneController.text);
    });
    _amountController.addListener(_validate);
    _conceptController.addListener(_validate);

    // Validate initially if data is present
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.initialPhone != null) _checkContact(widget.initialPhone!);
      _validate();
    });
  }

  InputDecoration getBbvaDecoration({required String label, String? prefix}) {
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(color: Colors.grey[600], fontSize: 12),
      floatingLabelStyle: const TextStyle(
        color: kBbvaNavy,
        fontWeight: FontWeight.bold,
      ),
      prefixText: prefix,
      prefixStyle: const TextStyle(
        color: kBbvaNavy,
        fontSize: 12,
        fontWeight: FontWeight.bold,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: kBbvaNavy, width: 1.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: const BorderSide(color: kBbvaBlue, width: 2.0),
      ),
      fillColor: Colors.white,
      filled: true,
    );
  }

  Widget _buildHelper(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0, bottom: 24.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline, size: 16, color: kBbvaNavy),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 13, color: kBbvaNavy),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      height: MediaQuery.of(context).size.height * 0.65 + bottomInset,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      child: Stack(
        children: [
          Column(
            children: [
              Center(
                child: Container(
                  margin: const EdgeInsets.only(top: 12),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: Text(
                        'Pagar con $_selectedWallet',
                        style: TextStyle(
                          color: kBbvaNavy,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: IconButton(
                        icon: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.grey[100],
                          ),
                          child: const Icon(
                            Icons.close,
                            size: 20,
                            color: kBbvaNavy,
                          ),
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Ingresar número',
                        style: TextStyle(
                          color: kBbvaNavy,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        style: const TextStyle(fontSize: 12, color: kBbvaNavy),
                        decoration: getBbvaDecoration(
                          label: 'Número de celular',
                          prefix: _isLoadingContact ? 'Buscando... ' : null,
                        ),
                      ),

                      const SizedBox(height: 10),
                      // Wallet Selector
                      Row(
                        children: [
                          Expanded(
                            child: RadioListTile<String>(
                              title: const Text(
                                'Plin',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: kBbvaNavy,
                                ),
                              ),
                              value: 'Plin',
                              groupValue: _selectedWallet,
                              onChanged: (v) =>
                                  setState(() => _selectedWallet = v!),
                              activeColor: kBbvaBlue,
                              contentPadding: EdgeInsets.zero,
                              dense: true,
                            ),
                          ),
                          Expanded(
                            child: RadioListTile<String>(
                              title: const Text(
                                'Yape',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: kBbvaNavy,
                                ),
                              ),
                              value: 'Yape',
                              groupValue: _selectedWallet,
                              onChanged: (v) =>
                                  setState(() => _selectedWallet = v!),
                              activeColor: kBbvaBlue,
                              contentPadding: EdgeInsets.zero,
                              dense: true,
                            ),
                          ),
                        ],
                      ),

                      // CAMBIO: SE ELIMINÓ EL INPUT DE NOMBRE AQUÍ
                      const SizedBox(height: 25),
                      TextFormField(
                        controller: _amountController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        style: const TextStyle(fontSize: 12, color: kBbvaNavy),
                        decoration: getBbvaDecoration(
                          label: 'Importe a enviar',
                          prefix: 'S/ ',
                        ),
                      ),
                      _buildHelper("Ingresa desde S/ 1.00 hasta S/ 500.00"),

                      // CAMBIO: AHORA ESTE INPUT TIENE CONTROLADOR
                      TextFormField(
                        controller: _conceptController,
                        style: const TextStyle(fontSize: 12, color: kBbvaNavy),
                        decoration: getBbvaDecoration(
                          label: _foundContactName != null
                              ? 'Nombre (Detectado)'
                              : 'Concepto / Nombre',
                        ),
                        readOnly:
                            _foundContactName !=
                            null, // Lock if found? Or allow edit? Let's lock for now based on requirement "assign name".
                      ),
                      _buildHelper("Puedes ingresar hasta 35 caracteres."),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(24, 0, 24, 24 + bottomInset),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isButtonEnabled
                        ? () async {
                            final phone = _phoneController.text;
                            final amount = _amountController.text;
                            final nameOrConcept = _conceptController.text;
                            final wallet = _selectedWallet;

                            Navigator.pop(context); // Close Form

                            final result = await showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              backgroundColor: Colors.transparent,
                              // Si quieres opacidad aquí también, descomenta esto:
                              // barrierColor: const Color(0xFF001391).withOpacity(0.85),
                              builder: (context) => ConfirmationSheet(
                                phone: phone,
                                name: _foundContactName ?? nameOrConcept,
                                amount: amount,
                                walletType: wallet,
                              ),
                            );

                            if (result == 'modify' && context.mounted) {
                              showModalBottomSheet(
                                context: context,
                                isScrollControlled: true,
                                backgroundColor: Colors.transparent,
                                barrierColor: const Color(
                                  0xFF001391,
                                ).withOpacity(0.85),
                                builder: (context) => TransferFormSheet(
                                  initialPhone: phone,
                                  initialAmount: amount,
                                  initialName: nameOrConcept,
                                  initialWallet: wallet,
                                ),
                              );
                            }
                          }
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _isButtonEnabled
                          ? kBbvaBlue
                          : Colors.grey[300],
                      disabledBackgroundColor: Colors.grey[300],
                    ),
                    child: const Text('Continuar'),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ==========================================
// 4. Confirmación Modal
// ==========================================
class ConfirmationSheet extends StatelessWidget {
  final String phone;
  final String name; // Aquí recibiremos el "Concepto" or Contact Name
  final String amount;
  final String walletType;

  const ConfirmationSheet({
    super.key,
    required this.phone,
    required this.name,
    required this.amount,
    required this.walletType,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.75,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      child: Column(
        children: [
          Center(
            child: Container(
              margin: const EdgeInsets.only(top: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Align(
                  alignment: Alignment.center,
                  child: Text(
                    'Pagar con $walletType',
                    style: TextStyle(
                      color: kBbvaNavy,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: IconButton(
                    icon: const Icon(Icons.close, color: kBbvaNavy),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFF001391),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Datos de la operación',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            GestureDetector(
                              onTap: () => Navigator.pop(context, 'modify'),
                              child: Text(
                                'Modificar',
                                style: TextStyle(
                                  color: kBbvaCyan,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              radius: 24,
                              backgroundColor: kBbvaCyan,
                              child: Text(
                                // Validación simple por si el concepto está vacío
                                name.isNotEmpty
                                    ? name.substring(0, 1).toUpperCase()
                                    : '?',
                                style: const TextStyle(
                                  color: kBbvaNavy,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    name.isNotEmpty ? name : 'Sin nombre',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    phone,
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Billetera de destino',
                              style: TextStyle(color: Colors.white70),
                            ),
                            Text(
                              walletType,
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Importe a enviar',
                              style: TextStyle(color: Colors.white70),
                            ),
                            Text(
                              'S/ ${double.parse(amount).toStringAsFixed(2)}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  const Text(
                    'Importe total',
                    style: TextStyle(color: Colors.grey),
                  ),
                  Text(
                    'S/ ${double.parse(amount).toStringAsFixed(2)}',
                    style: const TextStyle(
                      color: kBbvaNavy,
                      fontSize: 36,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ProcessingScreen(
                              amount: amount,
                              name: name,
                              walletType: walletType,
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2B7BF4),
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Confirmar'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// 5. Pantalla de Carga
// ==========================================
class ProcessingScreen extends StatefulWidget {
  final String amount;
  final String name;
  final String walletType;
  const ProcessingScreen({
    super.key,
    required this.amount,
    required this.name,
    required this.walletType,
  });

  @override
  State<ProcessingScreen> createState() => _ProcessingScreenState();
}

class _ProcessingScreenState extends State<ProcessingScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => SuccessScreen(
            amount: widget.amount,
            name: widget.name,
            walletType: widget.walletType,
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            CircularProgressIndicator(color: kBbvaNavy),
            SizedBox(height: 24),
            Text(
              'Procesando operación...',
              style: TextStyle(
                color: kBbvaNavy,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 6. Comprobante Final
// ==========================================
class SuccessScreen extends StatelessWidget {
  final String amount;
  final String name;
  final String walletType;
  const SuccessScreen({
    super.key,
    required this.amount,
    required this.name,
    required this.walletType,
  });

  @override
  Widget build(BuildContext context) {
    String formattedDate = DateFormat(
      'dd MMM. yyyy, HH:mm',
    ).format(DateTime.now());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'Enviar con QR $walletType',
          style: TextStyle(
            color: Color(0xFF070e44),
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.close, color: kBbvaNavy),
            onPressed: () =>
                Navigator.of(context).popUntil((route) => route.isFirst),
          ),
        ],
        leading: Container(),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 32,
                  horizontal: 24,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFeafff0),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: const BoxDecoration(
                        color: Color(0xFF014700),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 40,
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: Text(
                        'Pago\nrealizado',
                        textAlign: TextAlign.left,
                        style: TextStyle(
                          color: Color(0xFF070e44),
                          fontSize: 36,
                          height: 1.1,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'TiemposRegular',
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Importe pagado',
                      style: TextStyle(color: Color(0xFF070e44), fontSize: 14),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'S/ ${double.parse(amount).toStringAsFixed(2)}',
                      style: const TextStyle(
                        color: Color(0xFF070e44),
                        fontSize: 40,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFf7f9f8),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    _row('Fecha y hora', formattedDate),
                    _row('Número de\noperación', '47C12D99E41F'),
                    _row('Nombre de\ndestinatario', name),
                    _row('Billetera de destino', walletType),
                    _row('Origen', '$walletType •5294'),
                    _row('Comisión', 'S/ 0.00'),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        side: BorderSide(color: kBbvaBlue),
                      ),
                      child: Text(
                        'Compartir',
                        style: TextStyle(
                          color: kBbvaBlue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.of(
                        context,
                      ).popUntil((route) => route.isFirst),
                      child: Text('Salir'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(color: Color(0xFF555555), fontSize: 15),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                color: Color(0xFF070e44),
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
