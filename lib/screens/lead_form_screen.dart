import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../utils/constants.dart';
import '../utils/static_data.dart';
import '../utils/validators.dart';
import '../widgets/custom_text_field.dart';
import '../models/lead.dart';

class LeadFormScreen extends StatefulWidget {
  final String? preSelectedService;

  const LeadFormScreen({super.key, this.preSelectedService});

  @override
  State<LeadFormScreen> createState() => _LeadFormScreenState();
}

class _LeadFormScreenState extends State<LeadFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _businessNameController = TextEditingController();
  final _contactNumberController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();

  String? _selectedBusinessType;
  String? _selectedBudget;
  List<String> _selectedServices = [];
  bool _isSubmitting = false;
  bool _agreedToTerms = false;

  @override
  void initState() {
    super.initState();
    if (widget.preSelectedService != null) {
      _selectedServices = [widget.preSelectedService!];
    }
  }

  @override
  void dispose() {
    _businessNameController.dispose();
    _contactNumberController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Get a Quote'),
        elevation: 0,
        backgroundColor: AppColors.backgroundColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: AnimationLimiter(
              child: Padding(
                padding: const EdgeInsets.all(AppSizes.paddingLarge),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(),
                    const SizedBox(height: AppSizes.paddingLarge),
                    _buildFormFields(),
                    const SizedBox(height: AppSizes.paddingLarge),
                    _buildTermsAndSubmit(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return AnimationConfiguration.staggeredList(
      position: 0,
      duration: const Duration(milliseconds: 600),
      child: SlideAnimation(
        verticalOffset: 50.0,
        child: FadeInAnimation(
          child: Container(
            padding: const EdgeInsets.all(AppSizes.paddingLarge),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.primaryColor.withOpacity(0.1),
                  AppColors.primaryColor.withOpacity(0.05),
                ],
              ),
              borderRadius: BorderRadius.circular(AppSizes.borderRadius),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.contact_mail,
                  size: 40,
                  color: AppColors.primaryColor,
                ),
                const SizedBox(height: AppSizes.paddingMedium),
                Text(
                  'Tell us about your project',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: AppSizes.paddingSmall),
                Text(
                  'Fill out the form below and we\'ll get back to you within 24 hours with a customized solution.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFormFields() {
    return Column(
      children: [
        AnimationConfiguration.staggeredList(
          position: 1,
          duration: const Duration(milliseconds: 600),
          child: SlideAnimation(
            verticalOffset: 50.0,
            child: FadeInAnimation(
              child: CustomTextField(
                label: 'Business/Client Name *',
                controller: _businessNameController,
                validator: Validators.validateName,
                prefixIcon: const Icon(Icons.business, color: AppColors.textSecondary),
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSizes.paddingLarge),
        AnimationConfiguration.staggeredList(
          position: 2,
          duration: const Duration(milliseconds: 600),
          child: SlideAnimation(
            verticalOffset: 50.0,
            child: FadeInAnimation(
              child: CustomTextField(
                label: 'Contact Number *',
                controller: _contactNumberController,
                validator: Validators.validatePhone,
                keyboardType: TextInputType.phone,
                prefixIcon: const Icon(Icons.phone, color: AppColors.textSecondary),
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSizes.paddingLarge),
        AnimationConfiguration.staggeredList(
          position: 3,
          duration: const Duration(milliseconds: 600),
          child: SlideAnimation(
            verticalOffset: 50.0,
            child: FadeInAnimation(
              child: CustomTextField(
                label: 'Email Address *',
                controller: _emailController,
                validator: Validators.validateEmail,
                keyboardType: TextInputType.emailAddress,
                prefixIcon: const Icon(Icons.email, color: AppColors.textSecondary),
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSizes.paddingLarge),
        AnimationConfiguration.staggeredList(
          position: 4,
          duration: const Duration(milliseconds: 600),
          child: SlideAnimation(
            verticalOffset: 50.0,
            child: FadeInAnimation(
              child: CustomDropdownField(
                label: 'Business Type *',
                value: _selectedBusinessType,
                items: StaticData.businessTypes,
                validator: Validators.validateBusinessType,
                onChanged: (value) {
                  setState(() {
                    _selectedBusinessType = value;
                  });
                },
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSizes.paddingLarge),
        AnimationConfiguration.staggeredList(
          position: 5,
          duration: const Duration(milliseconds: 600),
          child: SlideAnimation(
            verticalOffset: 50.0,
            child: FadeInAnimation(
              child: _buildServicesSelection(),
            ),
          ),
        ),
        const SizedBox(height: AppSizes.paddingLarge),
        AnimationConfiguration.staggeredList(
          position: 6,
          duration: const Duration(milliseconds: 600),
          child: SlideAnimation(
            verticalOffset: 50.0,
            child: FadeInAnimation(
              child: CustomDropdownField(
                label: 'Monthly Budget (Optional)',
                value: _selectedBudget,
                items: StaticData.budgetRanges,
                validator: Validators.validateBudget,
                onChanged: (value) {
                  setState(() {
                    _selectedBudget = value;
                  });
                },
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSizes.paddingLarge),
        AnimationConfiguration.staggeredList(
          position: 7,
          duration: const Duration(milliseconds: 600),
          child: SlideAnimation(
            verticalOffset: 50.0,
            child: FadeInAnimation(
              child: CustomTextField(
                label: 'Message/Requirements *',
                controller: _messageController,
                validator: Validators.validateMessage,
                maxLines: 4,
                hint: 'Please describe your project requirements, goals, and any specific needs...',
                prefixIcon: const Icon(Icons.message, color: AppColors.textSecondary),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildServicesSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Required Services *',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(AppSizes.paddingMedium),
          decoration: BoxDecoration(
            color: AppColors.surfaceColor,
            borderRadius: BorderRadius.circular(AppSizes.borderRadius),
            border: Border.all(
              color: _selectedServices.isEmpty
                  ? AppColors.errorColor
                  : AppColors.textSecondary.withOpacity(0.3),
              width: 1,
            ),
          ),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: StaticData.services.map((service) {
              final isSelected = _selectedServices.contains(service.title);
              return FilterChip(
                label: Text(
                  service.title,
                  style: TextStyle(
                    color: isSelected ? Colors.white : AppColors.textPrimary,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
                selected: isSelected,
                onSelected: (selected) {
                  setState(() {
                    if (selected) {
                      _selectedServices.add(service.title);
                    } else {
                      _selectedServices.remove(service.title);
                    }
                  });
                },
                backgroundColor: AppColors.cardColor,
                selectedColor: AppColors.primaryColor,
                checkmarkColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(
                    color: isSelected
                        ? AppColors.primaryColor
                        : AppColors.textSecondary.withOpacity(0.3),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        if (_selectedServices.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              'Please select at least one service',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.errorColor,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildTermsAndSubmit() {
    return Column(
      children: [
        AnimationConfiguration.staggeredList(
          position: 8,
          duration: const Duration(milliseconds: 600),
          child: SlideAnimation(
            verticalOffset: 50.0,
            child: FadeInAnimation(
              child: CheckboxListTile(
                value: _agreedToTerms,
                onChanged: (value) {
                  setState(() {
                    _agreedToTerms = value ?? false;
                  });
                },
                title: Text(
                  'I agree to the Terms & Conditions and Privacy Policy',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                controlAffinity: ListTileControlAffinity.leading,
                activeColor: AppColors.primaryColor,
                contentPadding: EdgeInsets.zero,
                dense: true,
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSizes.paddingLarge),
        AnimationConfiguration.staggeredList(
          position: 9,
          duration: const Duration(milliseconds: 600),
          child: SlideAnimation(
            verticalOffset: 50.0,
            child: FadeInAnimation(
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isSubmitting || !_agreedToTerms ? null : _submitForm,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: AppColors.primaryColor,
                  ),
                  child: _isSubmitting
                      ? const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            ),
                            SizedBox(width: 12),
                            Text('Submitting...'),
                          ],
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.send),
                            const SizedBox(width: 8),
                            Text(AppStrings.submitForm),
                          ],
                        ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _submitForm() async {
    if (!_formKey.currentState!.validate() || _selectedServices.isEmpty) {
      _showSnackBar(
        'Please fill all required fields correctly',
        AppColors.errorColor,
      );
      return;
    }

    if (!_agreedToTerms) {
      _showSnackBar(
        'Please agree to the Terms & Conditions',
        AppColors.errorColor,
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Create lead object
      final lead = Lead(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        businessName: _businessNameController.text.trim(),
        contactNumber: _contactNumberController.text.trim(),
        emailAddress: _emailController.text.trim(),
        businessType: _selectedBusinessType!,
        requiredServices: _selectedServices,
        monthlyBudget: _selectedBudget,
        message: _messageController.text.trim(),
        createdAt: DateTime.now(),
      );

      // Simulate successful submission
      _showSuccessDialog();
    } catch (e) {
      _showSnackBar(
        'Failed to submit enquiry. Please try again.',
        AppColors.errorColor,
      );
    } finally {
      setState(() {
        _isSubmitting = false;
      });
    }
  }

  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.borderRadius),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppColors.accentColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle,
                color: AppColors.accentColor,
                size: 50,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Thank You!',
              style: Theme.of(context).textTheme.headlineMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              'Your enquiry has been submitted successfully. We\'ll get back to you within 24 hours.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Close dialog
                  Navigator.of(context).pop(); // Go back to previous screen
                },
                child: const Text('Done'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}