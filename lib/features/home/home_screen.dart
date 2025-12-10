import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:magicslides_app/core/widget/theme_toggle.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen>{

  final formKey = GlobalKey<FormState>();
  final topicController = TextEditingController();

  // Template selection
  String? selectedTemplateType; // 'default' or 'editable'

  // Options
  int slideCount = 10;
  String language = 'English';
  String template = 'bullet-point1'; // Default template
  bool aiImages = false;
  bool imageOnEachSlide = false;
  bool googleImages = false;
  bool googleText = false;
  String model = 'gpt-4';
  String presentationFor = 'student';

  // Watermark (optional)
  bool showWatermark = false;
  final watermarkWidthController = TextEditingController();
  final watermarkHeightController = TextEditingController();
  final brandURLController = TextEditingController();
  String watermarkPosition = 'bottom-right';
  // Expandable sections
  bool isOptionsExpanded = false; // Start expanded

  // Animation controller
  late AnimationController animationController;
  late Animation<double> fadeAnimation;

  // Default Templates
  final List<String> defaultTemplates = [
    'bullet-point1',
    'bullet-point2',
    'bullet-point4',
    'bullet-point5',
    'bullet-point6',
    'bullet-point7',
    'bullet-point8',
    'bullet-point9',
    'bullet-point10',
    'custom2',
    'custom3',
    'custom4',
    'custom5',
    'custom6',
    'custom7',
    'custom8',
    'custom9',
    'verticalBulletPoint1',
    'verticalCustom1',
  ];

  // Editable Templates
  final List<String> editableTemplates = [
    'ed-bullet-point9',
    'ed-bullet-point7',
    'ed-bullet-point6',
    'ed-bullet-point5',
    'ed-bullet-point2',
    'ed-bullet-point4',
    'ed-bullet-point1',
    'custom gold 1',
    'custom Dark 1',
    'custom sync 1',
    'custom sync 2',
    'custom sync 3',
    'custom sync 4',
    'custom sync 5',
    'custom sync 6',
    'custom-ed-7',
    'custom-ed-8',
    'custom-ed-9',
    'custom-ed-10',
    'custom-ed-11',
    'custom-ed-12',
    'pitchdeckorignal',
    'pitch-deck-2',
    'pitch-deck-3',
  ];

  final List<String> presentationTypes = [
    'student',
    'teacher',
    'business',
    'presentation',
    'marketing',
  ];

  final List<String> watermarkPositions = [
    'top-left',
    'top-right',
    'bottom-left',
    'bottom-right',
    'center',
  ];

  // Get current template list based on selected type
  List<String> get currentTemplates {
    if (selectedTemplateType == 'editable') {
      return editableTemplates;
    } else if (selectedTemplateType == 'default') {
      return defaultTemplates;
    }
    return defaultTemplates; // Default fallback
  }

  @override
  void initState() {
    super.initState();
    // Initialize animation
    // animationController = AnimationController(
    //   vsync: this,
    //   duration: const Duration(milliseconds: 800),
    // );
    fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: animationController, curve: Curves.easeInOut),
    );
    animationController.forward();
  }

  @override
  void dispose() {
    animationController.dispose();
    topicController.dispose();
    watermarkWidthController.dispose();
    watermarkHeightController.dispose();
    brandURLController.dispose();
    super.dispose();
  }

  Future<void> handleGenerate() async {
    if (formKey.currentState!.validate()) {
      if (selectedTemplateType == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select a template type')),
        );
        return;
      }

      // // Prepare data for API
      // final data = {
      //   'topic': _topicController.text.trim(),
      //   'templateType': _selectedTemplateType,
      //   'slideCount': _slideCount,
      //   'language': 'en', // Convert 'English' to 'en' for API
      //   'template': _template,
      //   'aiImages': _aiImages,
      //   'imageOnEachSlide': _imageOnEachSlide,
      //   'googleImages': _googleImages,
      //   'googleText': _googleText,
      //   'model': _model,
      //   'presentationFor': _presentationFor,
      //   if (_showWatermark) ...{
      //     'watermark': {
      //       'width': _watermarkWidthController.text.isNotEmpty
      //           ? int.tryParse(_watermarkWidthController.text)
      //           : null,
      //       'height': _watermarkHeightController.text.isNotEmpty
      //           ? int.tryParse(_watermarkHeightController.text)
      //           : null,
      //       'brandURL': _brandURLController.text.isNotEmpty
      //           ? _brandURLController.text.trim()
      //           : null,
      //       'position': _watermarkPosition,
      //     },
      //   },
      // };

      // print('Generating with data: $data');
      // TODO: Make API call here
      // POST https://api.magicslides.app/public/api/ppt_from_topic
    }
  }

  Future<void> logout() async {
    // Show confirmation dialog
    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Logout'),
          ),
        ],
      ),
    );

    if (shouldLogout == true && mounted) {
      // TODO: Clear Supabase session if needed
      // await Supabase.instance.client.auth.signOut();
      context.go('/login');
    }
  }


  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.slideshow,
              color: Theme.of(context).colorScheme.primary,
              size: 28,
            ),
            const SizedBox(width: 8),
            const Text('MagicSlides'),
          ],
        ),
        actions: [
          const ThemeToggle(),
          IconButton(onPressed: logout, icon: Icon(Icons.logout)),
        ],
      ),
      body: FadeTransition(
        opacity: fadeAnimation,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  child: Card(
                    elevation: isLight ? 3 : 1,
                    color: isLight
                        ? const Color(0xFFFAFBFC)
                        : const Color(0xFF1E293B),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(
                        color: isLight
                            ? const Color(0xFFE5E7EB)
                            : const Color(0xFF334155),
                        width: 1,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Topic',
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurface,
                                ),
                          ),
                          const SizedBox(height: 12),
                          TextFormField(
                            controller: topicController,
                            maxLines: 3,
                            decoration: InputDecoration(
                              hintText: 'Enter your topic here...',

                              filled: true,
                              fillColor: isLight
                                  ? const Color(0xFFF8FAFC)
                                  : const Color(0xFF1E293B),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: isLight
                                      ? const Color(0xFFE2E8F0)
                                      : const Color(0xFF334155),
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: isLight
                                      ? const Color(0xFFE2E8F0)
                                      : const Color(0xFF334155),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: Theme.of(context).colorScheme.primary,
                                  width: 2,
                                ),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: Theme.of(context).colorScheme.error,
                                ),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: Theme.of(context).colorScheme.error,
                                  width: 2,
                                ),
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter a topic';
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  child: Card(
                    elevation: isLight ? 3 : 1,
                    color: isLight
                        ? const Color(0xFFFAFBFC)
                        : const Color(0xFF1E293B),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(
                        color: isLight
                            ? const Color(0xFFE5E7EB)
                            : const Color(0xFF334155),
                        width: 1,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Template Type',
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurface,
                                ),
                          ),
                          const SizedBox(height: 12),
                          Column(
                            children: [
                              RadioListTile<String>(
                                title: Text(
                                  'Default Template',
                                  style: TextStyle(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onSurface,
                                  ),
                                ),
                                value: 'default',
                                groupValue: selectedTemplateType,
                                activeColor: Theme.of(
                                  context,
                                ).colorScheme.primary,
                                onChanged: (value) {
                                  setState(() {
                                    selectedTemplateType = value;
                                    template = defaultTemplates.first;
                                  });
                                },
                              ),
                              RadioListTile<String>(
                                title: Text(
                                  'Editable Template',
                                  style: TextStyle(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onSurface,
                                  ),
                                ),
                                value: 'editable',
                                groupValue: selectedTemplateType,
                                activeColor: Theme.of(
                                  context,
                                ).colorScheme.primary,
                                onChanged: (value) {
                                  setState(() {
                                    selectedTemplateType = value;
                                    template = editableTemplates.first;
                                  });
                                },
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          DropdownButtonFormField<String>(
                            decoration: InputDecoration(
                              labelText: 'Template',
                              filled: true,
                              fillColor: isLight
                                  ? const Color(0xFFF8FAFC)
                                  : const Color(0xFF1E293B),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: isLight
                                      ? const Color(0xFFE2E8F0)
                                      : const Color(0xFF334155),
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: isLight
                                      ? const Color(0xFFE2E8F0)
                                      : const Color(0xFF334155),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide(
                                  color: Theme.of(context).colorScheme.primary,
                                  width: 2,
                                ),
                              ),
                            ),
                            value: currentTemplates.contains(template)
                                ? template
                                : currentTemplates.first,
                            items: currentTemplates.map((template) {
                              return DropdownMenuItem(
                                value: template,
                                child: Text(template),
                              );
                            }).toList(),
                            onChanged: selectedTemplateType == null
                                ? null
                                : (value) {
                                    setState(() => template = value!);
                                  },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // option
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  child: Card(
                    elevation: isLight ? 3 : 1,
                    color: isLight
                        ? const Color(0xFFFAFBFC)
                        : const Color(0xFF1E293B),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(
                        color: isLight
                            ? const Color(0xFFE5E7EB)
                            : const Color(0xFF334155),
                        width: 1,
                      ),
                    ),
                    child: Theme(
                      data: Theme.of(
                        context,
                      ).copyWith(dividerColor: Colors.transparent),
                      child: ExpansionTile(
                        title: Text(
                          'Options',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: Theme.of(context).colorScheme.onSurface,
                              ),
                        ),
                        iconColor: Theme.of(context).colorScheme.primary,
                        collapsedIconColor: Theme.of(
                          context,
                        ).colorScheme.primary,
                        backgroundColor: Colors.transparent,
                        collapsedBackgroundColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        collapsedShape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        tilePadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        childrenPadding: EdgeInsets.zero,
                        initiallyExpanded: isOptionsExpanded,
                        onExpansionChanged: (expanded) {
                          setState(() => isOptionsExpanded = expanded);
                        },
                        children: [
                          Padding(padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: .stretch,
                            children: [
                              //count
                              Row(
children: [
  Expanded(child: Text(
    'Slide Count: $slideCount',
    style: Theme.of(context).textTheme.bodyMedium,
  ),),
  Expanded(child: Slider(value: slideCount.toDouble(), min: 1,max: 50,divisions: 49, 
  label: slideCount.toString(),
  activeColor: Theme.of(context).colorScheme.primary,
  onChanged: (value) {
    setState(() => slideCount = value.toInt(),);
  },))
],
                              ),

const SizedBox(height: 16,),

                                // Language 
                                GestureDetector(
                                  onTap: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          'No more languages found',
                                        ),
                                        duration: Duration(seconds: 2),
                                      ),
                                    );
                                  },
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      DropdownButtonFormField<String>(
                                        decoration: InputDecoration(
                                          labelText: 'Language',
                                          filled: true,
                                          fillColor: isLight
                                              ? const Color(0xFFF8FAFC)
                                              : const Color(0xFF1E293B),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                            borderSide: BorderSide(
                                              color: isLight
                                                  ? const Color(0xFFE2E8F0)
                                                  : const Color(0xFF334155),
                                            ),
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                            borderSide: BorderSide(
                                              color: isLight
                                                  ? const Color(0xFFE2E8F0)
                                                  : const Color(0xFF334155),
                                            ),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                            borderSide: BorderSide(
                                              color: Theme.of(
                                                context,
                                              ).colorScheme.primary,
                                              width: 2,
                                            ),
                                          ),
                                          disabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                            borderSide: BorderSide(
                                              color: isLight
                                                  ? const Color(0xFFE2E8F0)
                                                  : const Color(0xFF334155),
                                            ),
                                          ),
                                        ),
                                        value: language,
                                        items: const [
                                          DropdownMenuItem(
                                            value: 'English',
                                            child: Text('English'),
                                          ),
                                        ],
                                        onChanged:
                                            null, // Disabled - no more languages found
                                      ),
                                      const SizedBox(height: 4),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          left: 12.0,
                                        ),
                                        child: Text(
                                          'No more languages found',
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Theme.of(context)
                                                .colorScheme
                                                .onSurface
                                                .withOpacity(0.6),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 16),

                                // AI Images Toggle
                                SwitchListTile(
                                  title: Text(
                                    'AI Images',
                                    style: TextStyle(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.onSurface,
                                    ),
                                  ),
                                  value: aiImages,
                                  activeColor: Theme.of(
                                    context,
                                  ).colorScheme.primary,
                                  onChanged: (value) {
                                    setState(() => aiImages = value);
                                  },
                                ),
                                // Image on Each Slide Toggle
                                SwitchListTile(
                                  title: Text(
                                    'Image on Each Slide',
                                    style: TextStyle(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.onSurface,
                                    ),
                                  ),
                                  value: imageOnEachSlide,
                                  activeColor: Theme.of(
                                    context,
                                  ).colorScheme.primary,
                                  onChanged: (value) {
                                    setState(() => imageOnEachSlide = value);
                                  },
                                ),

 // Google Images Toggle
                                SwitchListTile(
                                  title: Text(
                                    'Google Images',
                                    style: TextStyle(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.onSurface,
                                    ),
                                  ),
                                  value: googleImages,
                                  activeColor: Theme.of(
                                    context,
                                  ).colorScheme.primary,
                                  onChanged: (value) {
                                    setState(() => googleImages = value);
                                  },
                                ),
 // Google Text Toggle
                                SwitchListTile(
                                  title: Text(
                                    'Google Text',
                                    style: TextStyle(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.onSurface,
                                    ),
                                  ),
                                  value: googleText,
                                  activeColor: Theme.of(
                                    context,
                                  ).colorScheme.primary,
                                  onChanged: (value) {
                                    setState(() => googleText = value);
                                  },
                                ),
                                const SizedBox(height: 16),
                                // Model Selection
                                DropdownButtonFormField<String>(
                                  decoration: InputDecoration(
                                    labelText: 'Model',
                                    filled: true,
                                    fillColor: isLight
                                        ? const Color(0xFFF8FAFC)
                                        : const Color(0xFF1E293B),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(
                                        color: isLight
                                            ? const Color(0xFFE2E8F0)
                                            : const Color(0xFF334155),
                                      ),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(
                                        color: isLight
                                            ? const Color(0xFFE2E8F0)
                                            : const Color(0xFF334155),
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.primary,
                                        width: 2,
                                      ),
                                    ),
                                  ),
                                  value: model,
                                  items: const [
                                    DropdownMenuItem(
                                      value: 'gpt-4',
                                      child: Text('GPT-4'),
                                    ),
                                    DropdownMenuItem(
                                      value: 'gpt-3.5',
                                      child: Text('GPT-3.5'),
                                    ),
                                  ],
                                  onChanged: (value) {
                                    setState(() => model = value!);
                                  },
                                ),
                                const SizedBox(height: 16),

                                // Presentation For
                                DropdownButtonFormField<String>(
                                  decoration: InputDecoration(
                                    labelText: 'Presentation For',
                                    filled: true,
                                    fillColor: isLight
                                        ? const Color(0xFFF8FAFC)
                                        : const Color(0xFF1E293B),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(
                                        color: isLight
                                            ? const Color(0xFFE2E8F0)
                                            : const Color(0xFF334155),
                                      ),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(
                                        color: isLight
                                            ? const Color(0xFFE2E8F0)
                                            : const Color(0xFF334155),
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.primary,
                                        width: 2,
                                      ),
                                    ),
                                  ),
                                  value: presentationFor,
                                  items: presentationTypes.map((type) {
                                    return DropdownMenuItem(
                                      value: type,
                                      child: Text(type),
                                    );
                                  }).toList(),
                                  onChanged: (value) {
                                    setState(() => presentationFor = value!);
                                  },
                                ),
                            ],
                          ),)
                        ],
                      ),
                    ),
                  ),
                ),

                                const SizedBox(height: 16),
                // Watermark Section with Animation
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  child: Card(
                    elevation: isLight ? 3 : 1,
                    color: isLight
                        ? const Color(0xFFFAFBFC)
                        : const Color(0xFF1E293B),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(
                        color: isLight
                            ? const Color(0xFFE5E7EB)
                            : const Color(0xFF334155),
                        width: 1,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Watermark',
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurface,
                                ),
                          ),
                          const SizedBox(height: 12),
                          SwitchListTile(
                            title: Text(
                              'Enable Watermark',
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.onSurface,
                              ),
                            ),
                            value: showWatermark,
                            activeColor: Theme.of(context).colorScheme.primary,
                            onChanged: (value) {
                              setState(() => showWatermark = value);
                            },
                            contentPadding: EdgeInsets.zero,
                          ),
                          if (showWatermark) ...[
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    controller: watermarkWidthController,
                                    keyboardType: TextInputType.number,
                                    decoration: InputDecoration(
                                      labelText: 'Width',
                                      filled: true,
                                      fillColor: isLight
                                          ? const Color(0xFFF8FAFC)
                                          : const Color(0xFF1E293B),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: BorderSide(
                                          color: isLight
                                              ? const Color(0xFFE2E8F0)
                                              : const Color(0xFF334155),
                                        ),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: BorderSide(
                                          color: isLight
                                              ? const Color(0xFFE2E8F0)
                                              : const Color(0xFF334155),
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: BorderSide(
                                          color: Theme.of(
                                            context,
                                          ).colorScheme.primary,
                                          width: 2,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: TextFormField(
                                    controller: watermarkHeightController,
                                    keyboardType: TextInputType.number,
                                    decoration: InputDecoration(
                                      labelText: 'Height',
                                      filled: true,
                                      fillColor: isLight
                                          ? const Color(0xFFF8FAFC)
                                          : const Color(0xFF1E293B),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: BorderSide(
                                          color: isLight
                                              ? const Color(0xFFE2E8F0)
                                              : const Color(0xFF334155),
                                        ),
                                      ),
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: BorderSide(
                                          color: isLight
                                              ? const Color(0xFFE2E8F0)
                                              : const Color(0xFF334155),
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        borderSide: BorderSide(
                                          color: Theme.of(
                                            context,
                                          ).colorScheme.primary,
                                          width: 2,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: brandURLController,
                              decoration: InputDecoration(
                                labelText: 'Brand URL',
                                hintText: 'https://example.com/logo.png',
                                filled: true,
                                fillColor: isLight
                                    ? const Color(0xFFF8FAFC)
                                    : const Color(0xFF1E293B),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: isLight
                                        ? const Color(0xFFE2E8F0)
                                        : const Color(0xFF334155),
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: isLight
                                        ? const Color(0xFFE2E8F0)
                                        : const Color(0xFF334155),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.primary,
                                    width: 2,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            DropdownButtonFormField<String>(
                              decoration: InputDecoration(
                                labelText: 'Position',
                                filled: true,
                                fillColor: isLight
                                    ? const Color(0xFFF8FAFC)
                                    : const Color(0xFF1E293B),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: isLight
                                        ? const Color(0xFFE2E8F0)
                                        : const Color(0xFF334155),
                                  ),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: isLight
                                        ? const Color(0xFFE2E8F0)
                                        : const Color(0xFF334155),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide(
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.primary,
                                    width: 2,
                                  ),
                                ),
                              ),
                              value: watermarkPosition,
                              items: watermarkPositions.map((position) {
                                return DropdownMenuItem(
                                  value: position,
                                  child: Text(position),
                                );
                              }).toList(),
                              onChanged: (value) {
                                setState(() => watermarkPosition = value!);
                              },
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                // Generate Button with Animation
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  child: ElevatedButton(
                    onPressed: handleGenerate,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'Generate',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

              ],
            ),
          ),
        ),
      ),
    );
  }
}
