import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../models/post_model.dart';
import '../services/app_state.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  PostType _selectedType = PostType.missing;
  UrgencyLevel _selectedUrgency = UrgencyLevel.high;
  AssistanceCategory _selectedCategory = AssistanceCategory.food;

  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final _locationController = TextEditingController();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _lastSeenDateController = TextEditingController();
  final _lastSeenLocationController = TextEditingController();
  final _physicalDescController = TextEditingController();
  final _phoneController = TextEditingController();
  final _assistanceNeedsController = TextEditingController();

  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      setState(() {
        _selectedType = _tabController.index == 0
            ? PostType.missing
            : PostType.assistance;
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _titleController.dispose();
    _descController.dispose();
    _locationController.dispose();
    _nameController.dispose();
    _ageController.dispose();
    _lastSeenDateController.dispose();
    _lastSeenLocationController.dispose();
    _physicalDescController.dispose();
    _phoneController.dispose();
    _assistanceNeedsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F5F2),
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Create Alert',
          style: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 18),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ElevatedButton(
              onPressed: _isSubmitting ? null : _submitPost,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE8472A),
                foregroundColor: Colors.white,
                elevation: 0,
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
              ),
              child: _isSubmitting
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.white))
                  : Text('Post',
                      style: GoogleFonts.outfit(fontWeight: FontWeight.w700)),
            ),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: const Color(0xFFE8472A),
          labelColor: const Color(0xFFE8472A),
          unselectedLabelColor: Colors.grey.shade500,
          labelStyle:
              GoogleFonts.outfit(fontWeight: FontWeight.w600, fontSize: 14),
          tabs: const [
            Tab(
              icon: Icon(Icons.person_search_rounded, size: 18),
              text: 'Missing Person',
            ),
            Tab(
              icon: Icon(Icons.volunteer_activism_rounded, size: 18),
              text: 'Needs Assistance',
            ),
          ],
        ),
      ),
      body: Form(
        key: _formKey,
        child: TabBarView(
          controller: _tabController,
          children: [
            _buildMissingForm(),
            _buildAssistanceForm(),
          ],
        ),
      ),
    );
  }

  Widget _buildMissingForm() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildUrgencySelector(),
          const SizedBox(height: 16),
          _buildSection(
            title: 'Basic Information',
            children: [
              _buildTextField(_titleController, 'Post Title *',
                  hint: 'e.g. Missing: John Doe, 15 years old',
                  required: true),
              _buildTextField(_descController, 'Description *',
                  hint: 'Provide details about the person and circumstances...',
                  maxLines: 4,
                  required: true),
              _buildTextField(_locationController, 'Your Location *',
                  hint: 'City, District', required: true),
            ],
          ),
          const SizedBox(height: 16),
          _buildSection(
            title: 'Person Details',
            children: [
              _buildTextField(_nameController, 'Full Name *',
                  hint: 'Full name of missing person', required: true),
              _buildTextField(_ageController, 'Age',
                  hint: 'Age in years', keyboardType: TextInputType.number),
              _buildTextField(_lastSeenDateController, 'Last Seen Date & Time',
                  hint: 'e.g. Today at 3:00 PM'),
              _buildTextField(
                  _lastSeenLocationController, 'Last Seen Location',
                  hint: 'Specific location where last seen'),
              _buildTextField(
                  _physicalDescController, 'Physical Description',
                  hint:
                      'Height, build, hair, clothing, distinguishing features...',
                  maxLines: 3),
            ],
          ),
          const SizedBox(height: 16),
          _buildSection(
            title: 'Contact',
            children: [
              _buildTextField(_phoneController, 'Contact Phone Number',
                  hint: '+225 XX XX XX XX',
                  keyboardType: TextInputType.phone),
            ],
          ),
          const SizedBox(height: 16),
          _buildPhotoUploadSection(),
          const SizedBox(height: 24),
          _buildEmergencyNote(),
        ],
      ),
    );
  }

  Widget _buildAssistanceForm() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildUrgencySelector(),
          const SizedBox(height: 16),
          _buildCategorySelector(),
          const SizedBox(height: 16),
          _buildSection(
            title: 'Basic Information',
            children: [
              _buildTextField(_titleController, 'Post Title *',
                  hint: 'e.g. Family needs food and shelter',
                  required: true),
              _buildTextField(_descController, 'Description *',
                  hint: 'Explain the situation and what kind of help is needed...',
                  maxLines: 4,
                  required: true),
              _buildTextField(_locationController, 'Location *',
                  hint: 'City, District', required: true),
            ],
          ),
          const SizedBox(height: 16),
          _buildSection(
            title: 'Assistance Needed',
            children: [
              _buildTextField(_assistanceNeedsController, 'Specific Needs',
                  hint: 'List specific items or services needed...',
                  maxLines: 3),
              _buildTextField(_phoneController, 'Contact Phone',
                  hint: '+225 XX XX XX XX',
                  keyboardType: TextInputType.phone),
            ],
          ),
          const SizedBox(height: 16),
          _buildPhotoUploadSection(),
        ],
      ),
    );
  }

  Widget _buildUrgencySelector() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Urgency Level',
            style: GoogleFonts.outfit(
                fontWeight: FontWeight.w700,
                fontSize: 14,
                color: const Color(0xFF1A1A2E)),
          ),
          const SizedBox(height: 12),
          Row(
            children: UrgencyLevel.values.map((level) {
              final isSelected = _selectedUrgency == level;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _selectedUrgency = level),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? level.color
                          : level.color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      level.label,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.outfit(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: isSelected ? Colors.white : level.color,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildCategorySelector() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Category of Assistance',
            style: GoogleFonts.outfit(
                fontWeight: FontWeight.w700,
                fontSize: 14,
                color: const Color(0xFF1A1A2E)),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: AssistanceCategory.values.map((cat) {
              final isSelected = _selectedCategory == cat;
              return GestureDetector(
                onTap: () => setState(() => _selectedCategory = cat),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFF2563EB)
                        : const Color(0xFF2563EB).withOpacity(0.08),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(cat.icon,
                          size: 14,
                          color: isSelected
                              ? Colors.white
                              : const Color(0xFF2563EB)),
                      const SizedBox(width: 5),
                      Text(
                        cat.label,
                        style: GoogleFonts.outfit(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: isSelected
                              ? Colors.white
                              : const Color(0xFF2563EB),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(
      {required String title, required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.outfit(
                fontWeight: FontWeight.w700,
                fontSize: 14,
                color: const Color(0xFF1A1A2E)),
          ),
          const SizedBox(height: 14),
          ...children,
        ],
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label, {
    String? hint,
    int maxLines = 1,
    bool required = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.outfit(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade700),
          ),
          const SizedBox(height: 6),
          TextFormField(
            controller: controller,
            maxLines: maxLines,
            keyboardType: keyboardType,
            style: GoogleFonts.outfit(fontSize: 14),
            validator: required
                ? (v) => (v == null || v.trim().isEmpty)
                    ? 'This field is required'
                    : null
                : null,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle:
                  GoogleFonts.outfit(color: Colors.grey.shade400, fontSize: 13),
              filled: true,
              fillColor: const Color(0xFFF7F5F2),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFFE8472A), width: 1.5),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide:
                    const BorderSide(color: Color(0xFFDC2626), width: 1),
              ),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPhotoUploadSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Photo (Optional)',
            style: GoogleFonts.outfit(
                fontWeight: FontWeight.w700,
                fontSize: 14,
                color: const Color(0xFF1A1A2E)),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () {},
            child: Container(
              width: double.infinity,
              height: 100,
              decoration: BoxDecoration(
                color: const Color(0xFFF7F5F2),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                    color: Colors.grey.shade300,
                    style: BorderStyle.solid,
                    width: 1.5),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add_photo_alternate_rounded,
                      size: 32, color: Colors.grey.shade400),
                  const SizedBox(height: 6),
                  Text(
                    'Tap to add photo',
                    style: GoogleFonts.outfit(
                        color: Colors.grey.shade400, fontSize: 13),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmergencyNote() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF5F5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE8472A).withOpacity(0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline_rounded,
              color: Color(0xFFE8472A), size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'For immediate emergencies, call 110 (Police) or 15 (Medical Emergency)',
              style: GoogleFonts.outfit(
                  fontSize: 12,
                  color: const Color(0xFFE8472A),
                  height: 1.4),
            ),
          ),
        ],
      ),
    );
  }

  void _submitPost() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    await Future.delayed(const Duration(milliseconds: 800));

    final post = Post(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      type: _selectedType,
      title: _titleController.text.trim(),
      description: _descController.text.trim(),
      authorName: 'You',
      authorAvatar: 'Y',
      location: _locationController.text.trim(),
      createdAt: DateTime.now(),
      urgency: _selectedUrgency,
      personName: _selectedType == PostType.missing
          ? _nameController.text.trim()
          : null,
      personAge: _selectedType == PostType.missing &&
              _ageController.text.isNotEmpty
          ? int.tryParse(_ageController.text)
          : null,
      lastSeenDate: _lastSeenDateController.text.trim().isNotEmpty
          ? _lastSeenDateController.text.trim()
          : null,
      lastSeenLocation: _lastSeenLocationController.text.trim().isNotEmpty
          ? _lastSeenLocationController.text.trim()
          : null,
      physicalDescription: _physicalDescController.text.trim().isNotEmpty
          ? _physicalDescController.text.trim()
          : null,
      contactPhone: _phoneController.text.trim().isNotEmpty
          ? _phoneController.text.trim()
          : null,
      assistanceCategory:
          _selectedType == PostType.assistance ? _selectedCategory : null,
      assistanceNeeds: _assistanceNeedsController.text.trim().isNotEmpty
          ? _assistanceNeedsController.text.trim()
          : null,
    );

    if (mounted) {
      context.read<AppState>().addPost(post);
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Alert posted successfully!',
              style: GoogleFonts.outfit()),
          backgroundColor: const Color(0xFF16A34A),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }
}
