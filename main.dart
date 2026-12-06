import 'package:flutter/material.dart';

void main() {
  runApp(const CstTechNovaApp());
}

class CstTechNovaApp extends StatelessWidget {
  const CstTechNovaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF14B8A6),
      brightness: Brightness.dark,
    );

    return MaterialApp(
      title: 'CST TechNova 2026',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: const Color(0xFF091114),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF101E22),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: colorScheme.primary.withValues(alpha: 0.28),
            ),
          ),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

/// Reusable dark gradient background decoration
BoxDecoration _darkGradientBackground() {
  return const BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFF0A171B), Color(0xFF0F2929), Color(0xFF081014)],
    ),
  );
}

/// Data model passed from the Registration Form to the Summary Screen
class RegistrationData {
  final String fullName;
  final String email;
  final String studentNumber;
  final String program;
  final String session;
  final String workshopTrack;
  final bool receiveUpdates;
  final double interestLevel;

  const RegistrationData({
    required this.fullName,
    required this.email,
    required this.studentNumber,
    required this.program,
    required this.session,
    required this.workshopTrack,
    required this.receiveUpdates,
    required this.interestLevel,
  });
}

// ============================================================================
// 1. HOME / WELCOME SCREEN
// ============================================================================
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  bool _showAnnouncement = true;

  late final AnimationController _logoController;
  late final Animation<double> _logoScale;
  late final Animation<double> _logoTurns;

  @override
  void initState() {
    super.initState();
    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );

    _logoScale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(
          begin: 1.0,
          end: 1.16,
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 35,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 1.16,
          end: 1.0,
        ).chain(CurveTween(curve: Curves.elasticOut)),
        weight: 65,
      ),
    ]).animate(_logoController);

    _logoTurns = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.easeInOutBack),
    );
  }

  @override
  void dispose() {
    _logoController.dispose();
    super.dispose();
  }

  void _triggerLogoMotion() {
    _logoController.forward(from: 0.0);
  }

  void _openRegistration() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const RegistrationScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'CST TechNova 2026',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: _darkGradientBackground(),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Dismissible Announcement Card
                  if (_showAnnouncement)
                    Dismissible(
                      key: const ValueKey('event_announcement_card'),
                      direction: DismissDirection.horizontal,
                      background: Container(
                        alignment: Alignment.centerLeft,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecoration(
                          color: colorScheme.errorContainer,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(
                          Icons.delete_outline,
                          color: colorScheme.onErrorContainer,
                        ),
                      ),
                      secondaryBackground: Container(
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecoration(
                          color: colorScheme.errorContainer,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(
                          Icons.delete_outline,
                          color: colorScheme.onErrorContainer,
                        ),
                      ),
                      onDismissed: (direction) {
                        setState(() {
                          _showAnnouncement = false;
                        });

                        final messenger = ScaffoldMessenger.of(context);
                        messenger.clearSnackBars();
                        messenger.showSnackBar(
                          SnackBar(
                            content: const Text('Announcement dismissed'),
                            duration: const Duration(seconds: 3),
                            action: SnackBarAction(
                              label: 'Undo',
                              onPressed: () {
                                setState(() {
                                  _showAnnouncement = true;
                                });
                              },
                            ),
                          ),
                        );

                        Future.delayed(const Duration(seconds: 3), () {
                          if (mounted) {
                            messenger.hideCurrentSnackBar();
                          }
                        });
                      },
                      child: Card(
                        color: const Color(0xFF132A2E),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                          side: BorderSide(
                            color: colorScheme.primary.withValues(alpha: 0.35),
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: colorScheme.primary.withValues(
                                    alpha: 0.18,
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  Icons.campaign_outlined,
                                  color: colorScheme.primary,
                                  size: 24,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Early Bird Perks!',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall
                                          ?.copyWith(
                                            fontWeight: FontWeight.bold,
                                            color: colorScheme.onSurface,
                                          ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'First 100 CST registrants receive a digital badge & event kit. Swipe to dismiss.',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            color: colorScheme.onSurfaceVariant,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              Icon(
                                Icons.swipe_outlined,
                                size: 18,
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                  const SizedBox(height: 20),

                  // Interactive Motion Hero Event Logo (Tap to animate!)
                  Center(
                    child: GestureDetector(
                      onTap: _triggerLogoMotion,
                      child: ScaleTransition(
                        scale: _logoScale,
                        child: RotationTransition(
                          turns: _logoTurns,
                          child: Hero(
                            tag: 'event-hero-badge',
                            child: Container(
                              width: 112,
                              height: 112,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    colorScheme.primary,
                                    const Color(0xFF0D9488),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(30),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.2),
                                  width: 1.5,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: colorScheme.primary.withValues(
                                      alpha: 0.45,
                                    ),
                                    blurRadius: 26,
                                    offset: const Offset(0, 10),
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.memory_rounded,
                                size: 56,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Tap logo to animate',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: colorScheme.onSurfaceVariant.withValues(
                        alpha: 0.7,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Event Title & Description
                  Text(
                    'CST TechNova 2026',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSurface,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'College of Science and Technology',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Join fellow innovators for a full-day student technology summit featuring hands-on AI, mobile, and cybersecurity workshops, live project demos, and tech talks.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Event Highlight Pills
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 8,
                    runSpacing: 8,
                    children: const [
                      _HighlightPill(
                        icon: Icons.bolt_rounded,
                        label: '4 Tracks',
                      ),
                      _HighlightPill(
                        icon: Icons.workspace_premium_outlined,
                        label: 'E-Certificate',
                      ),
                      _HighlightPill(
                        icon: Icons.groups_outlined,
                        label: 'Live Demos',
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Open Registration Button
                  FilledButton.icon(
                    onPressed: _openRegistration,
                    icon: const Icon(Icons.app_registration_rounded),
                    label: const Text('Register for Event'),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HighlightPill extends StatelessWidget {
  final IconData icon;
  final String label;

  const _HighlightPill({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: colorScheme.primary.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colorScheme.primary.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: colorScheme.primary),
          const SizedBox(width: 6),
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// 2. STUDENT REGISTRATION FORM SCREEN
// ============================================================================
class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  // Individual field keys & focus nodes for step-by-step validation
  final _nameFieldKey = GlobalKey<FormFieldState<String>>();
  final _emailFieldKey = GlobalKey<FormFieldState<String>>();
  final _studentNumberFieldKey = GlobalKey<FormFieldState<String>>();

  final _nameFocus = FocusNode();
  final _emailFocus = FocusNode();
  final _studentNumberFocus = FocusNode();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _studentNumberController = TextEditingController();

  String? _selectedProgram;
  String? _programError;
  String _selectedSession = 'Whole Day';
  String _selectedTrack = 'Mobile & Flutter';
  bool _receiveUpdates = true;
  double _interestLevel = 4.0;

  final List<String> _programs = const [
    'Bachelor of Science in Computer Science',
    'Bachelor of Science in Information Technology',
    'Bachelor of Science in Information Systems',
    'Bachelor of Science in Entertainment and Multimedia Computing',
    'Bachelor of Library and Information Science',
  ];

  final List<String> _tracks = const [
    'Mini Robotics & Automation',
    'Agentic AI & RAG Debugging',
    'Edge Computing for Embedded Applications',
    'IoT & Telemetry Prototyping',
  ];

  @override
  void initState() {
    super.initState();

    // Prevent jumping to Email if Full Name is invalid
    _emailFocus.addListener(() {
      if (_emailFocus.hasFocus) {
        final isNameValid = _nameFieldKey.currentState?.validate() ?? false;
        if (!isNameValid) {
          _nameFocus.requestFocus();
        }
      }
    });

    // Prevent jumping to Student Number if Full Name or Email is invalid
    _studentNumberFocus.addListener(() {
      if (_studentNumberFocus.hasFocus) {
        final isNameValid = _nameFieldKey.currentState?.validate() ?? false;
        if (!isNameValid) {
          _nameFocus.requestFocus();
          return;
        }
        final isEmailValid = _emailFieldKey.currentState?.validate() ?? false;
        if (!isEmailValid) {
          _emailFocus.requestFocus();
        }
      }
    });
  }

  @override
  void dispose() {
    _nameFocus.dispose();
    _emailFocus.dispose();
    _studentNumberFocus.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _studentNumberController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    final isFormValid = _formKey.currentState!.validate();
    final isProgramSelected = _selectedProgram != null;

    setState(() {
      _programError = isProgramSelected
          ? null
          : 'Please select your academic program';
    });

    if (!isFormValid || !isProgramSelected) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fix the highlighted errors before submitting.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final registrationData = RegistrationData(
      fullName: _nameController.text.trim(),
      email: _emailController.text.trim(),
      studentNumber: _studentNumberController.text.trim(),
      program: _selectedProgram!,
      session: _selectedSession,
      workshopTrack: _selectedTrack,
      receiveUpdates: _receiveUpdates,
      interestLevel: _interestLevel,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Registration validated! Loading summary...'),
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 2),
      ),
    );

    final updatedUpdates = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => SummaryScreen(data: registrationData),
      ),
    );

    if (updatedUpdates != null && mounted) {
      setState(() {
        _receiveUpdates = updatedUpdates;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Registration'),
        backgroundColor: const Color(0xFF0A171B),
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Hero(
              tag: 'event-hero-badge',
              child: CircleAvatar(
                backgroundColor: colorScheme.primary,
                radius: 16,
                child: const Icon(
                  Icons.memory_rounded,
                  size: 18,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Container(
        decoration: _darkGradientBackground(),
        child: SafeArea(
          child: Column(
            children: [
              // Scrollable Form Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Section 1: Participant Information Card
                        _FormSectionCard(
                          title: 'Participant Information',
                          icon: Icons.person_pin_outlined,
                          child: Column(
                            children: [
                              TextFormField(
                                key: _nameFieldKey,
                                focusNode: _nameFocus,
                                controller: _nameController,
                                textCapitalization: TextCapitalization.words,
                                textInputAction: TextInputAction.next,
                                autovalidateMode:
                                    AutovalidateMode.onUserInteraction,
                                decoration: const InputDecoration(
                                  labelText: 'Full Name',
                                  hintText: 'e.g., Juan Dela Cruz',
                                  prefixIcon: Icon(Icons.person_outline),
                                ),
                                onFieldSubmitted: (_) {
                                  if (_nameFieldKey.currentState?.validate() ??
                                      false) {
                                    _emailFocus.requestFocus();
                                  } else {
                                    _nameFocus.requestFocus();
                                  }
                                },
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return 'Full name is required';
                                  }
                                  if (value.trim().length < 10) {
                                    return 'Please enter your full name';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 14),
                              TextFormField(
                                key: _emailFieldKey,
                                focusNode: _emailFocus,
                                controller: _emailController,
                                keyboardType: TextInputType.emailAddress,
                                textInputAction: TextInputAction.next,
                                autovalidateMode:
                                    AutovalidateMode.onUserInteraction,
                                decoration: const InputDecoration(
                                  labelText: 'Email Address',
                                  hintText: 'e.g., juan.delacruz@cst.edu.ph',
                                  prefixIcon: Icon(Icons.email_outlined),
                                ),
                                onFieldSubmitted: (_) {
                                  if (_emailFieldKey.currentState?.validate() ??
                                      false) {
                                    _studentNumberFocus.requestFocus();
                                  } else {
                                    _emailFocus.requestFocus();
                                  }
                                },
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return 'Email address is required';
                                  }
                                  final emailRegex = RegExp(
                                    r'^[\w\.-]+@[\w\.-]+\.\w{2,}$',
                                  );
                                  if (!emailRegex.hasMatch(value.trim())) {
                                    return 'Enter a valid email address';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 14),
                              TextFormField(
                                key: _studentNumberFieldKey,
                                focusNode: _studentNumberFocus,
                                controller: _studentNumberController,
                                keyboardType: TextInputType.text,
                                textInputAction: TextInputAction.done,
                                autovalidateMode:
                                    AutovalidateMode.onUserInteraction,
                                decoration: const InputDecoration(
                                  labelText: 'Student Number',
                                  hintText: 'e.g., 2024-0-0123',
                                  helperText:
                                      'Format: YYYY-X-XXXX (e.g., 2024-0-0123)',
                                  prefixIcon: Icon(Icons.badge_outlined),
                                ),
                                onFieldSubmitted: (_) {
                                  if (!(_studentNumberFieldKey.currentState
                                          ?.validate() ??
                                      false)) {
                                    _studentNumberFocus.requestFocus();
                                  } else {
                                    FocusScope.of(context).unfocus();
                                  }
                                },
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return 'Student number is required';
                                  }
                                  final studentNoRegex = RegExp(
                                    r'^\d{4}-\d-\d{4}$',
                                  );
                                  if (!studentNoRegex.hasMatch(value.trim())) {
                                    return 'Follow the format YYYY-X-XXXX (e.g., 2024-0-0123)';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 14),
                              DropdownMenu<String>(
                                expandedInsets: EdgeInsets.zero,
                                label: const Text('Academic Program'),
                                leadingIcon: const Icon(Icons.school_outlined),
                                errorText: _programError,
                                initialSelection: _selectedProgram,
                                onSelected: (String? value) {
                                  setState(() {
                                    _selectedProgram = value;
                                    _programError = null;
                                  });
                                },
                                dropdownMenuEntries: _programs
                                    .map(
                                      (program) => DropdownMenuEntry<String>(
                                        value: program,
                                        label: program,
                                      ),
                                    )
                                    .toList(),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 16),

                        // Section 2: Event Preferences Card
                        _FormSectionCard(
                          title: 'Event Preferences',
                          icon: Icons.tune_rounded,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                'Event Session',
                                style: Theme.of(context).textTheme.labelLarge
                                    ?.copyWith(fontWeight: FontWeight.w600),
                              ),
                              const SizedBox(height: 8),
                              SegmentedButton<String>(
                                segments: const [
                                  ButtonSegment(
                                    value: 'Morning',
                                    label: Text('Morning'),
                                    icon: Icon(Icons.wb_sunny_outlined),
                                  ),
                                  ButtonSegment(
                                    value: 'Afternoon',
                                    label: Text('Afternoon'),
                                    icon: Icon(Icons.wb_twilight_outlined),
                                  ),
                                  ButtonSegment(
                                    value: 'Whole Day',
                                    label: Text('Whole Day'),
                                    icon: Icon(Icons.event_available_outlined),
                                  ),
                                ],
                                selected: {_selectedSession},
                                onSelectionChanged: (Set<String> newSelection) {
                                  setState(() {
                                    _selectedSession = newSelection.first;
                                  });
                                },
                              ),
                              const SizedBox(height: 20),
                              Text(
                                'Preferred Workshop Track',
                                style: Theme.of(context).textTheme.labelLarge
                                    ?.copyWith(fontWeight: FontWeight.w600),
                              ),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: _tracks.map((track) {
                                  return ChoiceChip(
                                    label: Text(track),
                                    selected: _selectedTrack == track,
                                    onSelected: (selected) {
                                      if (selected) {
                                        setState(() {
                                          _selectedTrack = track;
                                        });
                                      }
                                    },
                                  );
                                }).toList(),
                              ),
                              const SizedBox(height: 20),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Expected Participation Level',
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelLarge
                                        ?.copyWith(fontWeight: FontWeight.w600),
                                  ),
                                  Chip(
                                    label: Text(
                                      '${_interestLevel.round()} / 5',
                                    ),
                                    backgroundColor: colorScheme.primary
                                        .withValues(alpha: 0.2),
                                    side: BorderSide.none,
                                  ),
                                ],
                              ),
                              Slider(
                                value: _interestLevel,
                                min: 1,
                                max: 5,
                                divisions: 4,
                                label: '${_interestLevel.round()} / 5',
                                onChanged: (value) {
                                  setState(() {
                                    _interestLevel = value;
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Pinned Submit Registration Button at the lower part of the screen
              Container(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                decoration: BoxDecoration(
                  color: const Color(0xFF0A1418),
                  border: Border(
                    top: BorderSide(
                      color: colorScheme.primary.withValues(alpha: 0.2),
                    ),
                  ),
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _submitForm,
                    icon: const Icon(Icons.check_circle_outline),
                    label: const Text('Submit Registration'),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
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

class _FormSectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;

  const _FormSectionCard({
    required this.title,
    required this.icon,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      elevation: 0,
      color: const Color(0xFF0E1D21),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colorScheme.primary.withValues(alpha: 0.22)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(icon, size: 20, color: colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// 3. REGISTRATION SUMMARY SCREEN
// ============================================================================
class SummaryScreen extends StatefulWidget {
  final RegistrationData data;

  const SummaryScreen({super.key, required this.data});

  @override
  State<SummaryScreen> createState() => _SummaryScreenState();
}

class _SummaryScreenState extends State<SummaryScreen> {
  late bool _receiveUpdates;

  @override
  void initState() {
    super.initState();
    _receiveUpdates = widget.data.receiveUpdates;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Registration Summary'),
        backgroundColor: const Color(0xFF0A171B),
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: Container(
        decoration: _darkGradientBackground(),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0.0, end: 1.0),
              duration: const Duration(milliseconds: 550),
              curve: Curves.easeOutCubic,
              builder: (context, value, child) {
                return Opacity(
                  opacity: value,
                  child: Transform.translate(
                    offset: Offset(0, 24 * (1 - value)),
                    child: child,
                  ),
                );
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Confirmation Banner
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF133A3A), Color(0xFF0E2529)],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: colorScheme.primary.withValues(alpha: 0.35),
                      ),
                    ),
                    child: Column(
                      children: [
                        Hero(
                          tag: 'event-hero-badge',
                          child: CircleAvatar(
                            radius: 30,
                            backgroundColor: colorScheme.primary,
                            child: const Icon(
                              Icons.verified_rounded,
                              size: 34,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Registration Confirmed!',
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: colorScheme.onSurface,
                              ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Your spot for CST TechNova 2026 has been recorded.',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(color: colorScheme.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // SEPARATED Event Updates Card right after confirmation
                  Card(
                    elevation: 0,
                    clipBehavior: Clip.antiAlias,
                    color: const Color(0xFF11292C),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: BorderSide(
                        color: colorScheme.primary.withValues(alpha: 0.35),
                      ),
                    ),
                    child: SwitchListTile(
                      secondary: CircleAvatar(
                        backgroundColor: colorScheme.primary.withValues(
                          alpha: 0.18,
                        ),
                        child: Icon(
                          Icons.notifications_active_outlined,
                          color: colorScheme.primary,
                        ),
                      ),
                      title: const Text(
                        'Receive E-Certificate & Event Updates',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(
                        _receiveUpdates
                            ? 'Enabled • Sent to ${widget.data.email}'
                            : 'Disabled • Tap to enable email updates',
                      ),
                      value: _receiveUpdates,
                      onChanged: (value) {
                        setState(() {
                          _receiveUpdates = value;
                        });
                      },
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Participant Information Card
                  Text(
                    'Participant Information',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Card(
                    elevation: 0,
                    color: const Color(0xFF0E1D21),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: BorderSide(
                        color: colorScheme.primary.withValues(alpha: 0.22),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          _DetailRow(
                            icon: Icons.person_outline,
                            label: 'Full Name',
                            value: widget.data.fullName,
                          ),
                          const Divider(),
                          _DetailRow(
                            icon: Icons.email_outlined,
                            label: 'Email Address',
                            value: widget.data.email,
                          ),
                          const Divider(),
                          _DetailRow(
                            icon: Icons.badge_outlined,
                            label: 'Student Number',
                            value: widget.data.studentNumber,
                          ),
                          const Divider(),
                          _DetailRow(
                            icon: Icons.school_outlined,
                            label: 'Academic Program',
                            value: widget.data.program,
                          ),
                          const Divider(),
                          _DetailRow(
                            icon: Icons.schedule_outlined,
                            label: 'Event Session',
                            value: widget.data.session,
                          ),
                          const Divider(),
                          _DetailRow(
                            icon: Icons.interests_outlined,
                            label: 'Workshop Track',
                            value: widget.data.workshopTrack,
                          ),
                          const Divider(),
                          _DetailRow(
                            icon: Icons.speed_outlined,
                            label: 'Participation Level',
                            value:
                                '${widget.data.interestLevel.round()} out of 5',
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Edit and Back Buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            // Returns to the Registration Form with existing values intact
                            Navigator.pop(context, _receiveUpdates);
                          },
                          icon: const Icon(Icons.edit_outlined),
                          label: const Text('Edit'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: () {
                            // Returns directly to the Home Screen
                            Navigator.popUntil(
                              context,
                              (route) => route.isFirst,
                            );
                          },
                          icon: const Icon(Icons.home_outlined),
                          label: const Text('Back to Home'),
                          style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: colorScheme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.labelMedium
                      ?.copyWith(color: colorScheme.onSurfaceVariant),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: Theme.of(context).textTheme.bodyLarge
                      ?.copyWith(fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
