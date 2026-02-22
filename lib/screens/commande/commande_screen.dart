
import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../config/app_routes.dart';
import '../../models/commande_model.dart';
import '../../services/sqlite_service.dart';

class CommandeScreen extends StatefulWidget {
  const CommandeScreen({super.key});

  @override
  State<CommandeScreen> createState() => _CommandeScreenState();
}

class _CommandeScreenState extends State<CommandeScreen> {
  final _formKey = GlobalKey<FormState>();

  String _typeCommande = 'Repas';
  String _modeLivraison = 'Standard';

  final TextEditingController _departController = TextEditingController();
  final TextEditingController _destinationController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  bool _isSubmitting = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text('Nouvelle commande'),
        centerTitle: true,
        elevation: 0,
      ),
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              
              const Text(
                'Type de commande',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              _buildDropdown(
                value: _typeCommande,
                items: const ['Repas', 'Colis', 'Courses'],
                onChanged: (v) => setState(() => _typeCommande = v),
              ),

              const SizedBox(height: 20),

              
              _buildTextField(
                controller: _departController,
                label: 'Adresse de départ',
                icon: Icons.location_on_outlined,
              ),

              const SizedBox(height: 16),

              
              _buildTextField(
                controller: _destinationController,
                label: 'Adresse de destination',
                icon: Icons.flag_outlined,
              ),

              const SizedBox(height: 16),

              
              
              _buildTextField(
                controller: _descriptionController,
                label: 'Description (facultatif)',
                icon: Icons.description_outlined,
                maxLines: 3,
              ),

              const SizedBox(height: 20),

              
              const Text(
                'Mode de livraison',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              _buildDropdown(
                value: _modeLivraison,
                items: const ['Standard', 'Rapide', 'Économique'],
                onChanged: (v) => setState(() => _modeLivraison = v),
              ),

              const SizedBox(height: 30),

             
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: _isSubmitting ? null : _submitCommande,
                  icon: _isSubmitting
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.check_circle_outline,
                          color: Colors.white),
                  label: Text(
                    _isSubmitting
                        ? 'Enregistrement...'
                        : 'Confirmer ma commande',
                    style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  
  
  Future<void> _submitCommande() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    try {
      final commande = CommandeModel(
        clientId: 'CLIENT_001', 
        
        livreurId: '',
        typeCommande: _typeCommande,
        depart: _departController.text.trim(),
        destination: _destinationController.text.trim(),
        description: _descriptionController.text.trim(),
        modeLivraison: _modeLivraison,
        statut: 'en cours',
        dateCreation: DateTime.now().toIso8601String(),
      );

      await SQLiteService().addCommande(commande);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColors.primary,
          content: const Text(' Commande enregistrée avec succès'),
        ),
      );

      Navigator.pushReplacementNamed(context, AppRoutes.tracking);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('❌ Erreur : $e'),
        ),
      );
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  Widget _buildDropdown({
    required String value,
    required List<String> items,
    required Function(String) onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: _boxDecoration(),
      child: DropdownButtonFormField<String>(
        value: value,
        items: items
            .map((e) => DropdownMenuItem(value: e, child: Text(e)))
            .toList(),
        onChanged: (v) => onChanged(v!),
        decoration: const InputDecoration(border: InputBorder.none),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    int maxLines = 1,
  }) {
    return Container(
      decoration: _boxDecoration(),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        validator: (v) =>
            v == null || v.isEmpty ? 'Champ obligatoire' : null,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: AppColors.primary),
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }

  BoxDecoration _boxDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: const [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 6,
          offset: Offset(0, 3),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _departController.dispose();
    _destinationController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }
}

