import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../core/app_state.dart';
import '../core/l10n.dart';
import '../core/theme.dart';
import '../data/mock_data.dart';
import '../data/models.dart';
import '../widgets/app_page.dart';
import '../widgets/common.dart';
import 'main_shell.dart';

/// 04 Profile setup. Settings opens it again with [editing] set.
class ProfileSetupScreen extends StatefulWidget {
  final bool editing;

  const ProfileSetupScreen({super.key, this.editing = false});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  late final _name = TextEditingController(
      text: widget.editing
          ? appState.name ?? _sample(mockUserName)
          : appState.name);
  late final _city = TextEditingController(
      text:
          widget.editing ? appState.city ?? _sample(mockCity) : appState.city);
  final _email = TextEditingController();
  late final _sports = {...appState.favourites};
  late var _photo = appState.photo;
  bool _error = false;

  String _sample(L text) =>
      appState.locale.languageCode == 'ar' ? text.ar : text.en;

  @override
  void dispose() {
    _name.dispose();
    _city.dispose();
    _email.dispose();
    super.dispose();
  }

  Future<void> _pick(ImageSource source) async {
    try {
      final image = await ImagePicker().pickImage(
          source: source, maxWidth: 600, maxHeight: 600, imageQuality: 85);
      final bytes = await image?.readAsBytes();
      if (bytes != null && mounted) setState(() => _photo = bytes);
    } catch (_) {
      if (mounted) {
        context.snack(
            context.t('Could not open the photo', 'مقدرناش نفتح الصورة'));
      }
    }
  }

  void _choosePhoto() {
    showModalBottomSheet<void>(
      context: context,
      builder: (sheet) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final (icon, label, source) in [
              (
                Icons.photo_library,
                context.t('Gallery', 'المعرض'),
                ImageSource.gallery
              ),
              (
                Icons.camera_alt,
                context.t('Camera', 'الكاميرا'),
                ImageSource.camera
              ),
            ])
              ListTile(
                leading: Icon(icon, color: AppColors.olive),
                title: Text(label),
                onTap: () {
                  Navigator.pop(sheet);
                  _pick(source);
                },
              ),
          ],
        ),
      ),
    );
  }

  void _save() {
    final name = _name.text.trim(), city = _city.text.trim();
    if (name.isEmpty || city.isEmpty) {
      setState(() => _error = true);
      return;
    }
    appState.update(() {
      // Untouched sample text stays translatable.
      if (name != _sample(mockUserName)) appState.name = name;
      if (city != _sample(mockCity)) appState.city = city;
      appState.photo = _photo;
      appState.favourites = _sports;
    });
    if (widget.editing) {
      Navigator.pop(context);
    } else {
      context.replaceAll(const MainShell());
    }
  }

  @override
  Widget build(BuildContext context) => AppPage(
        title: context.t('Your profile', 'بروفايلك'),
        showBack: widget.editing,
        children: [
          Center(
            child: Semantics(
              button: true,
              label: context.t('Add photo', 'ضيف صورة'),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: _choosePhoto,
                child: CircleAvatar(
                  radius: 44,
                  backgroundColor: AppColors.lime,
                  backgroundImage: _photo == null ? null : MemoryImage(_photo!),
                  child: _photo == null
                      ? const Icon(Icons.add, color: AppColors.olive, size: 28)
                      : null,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _photo == null
                ? context.t('Add photo', 'ضيف صورة')
                : context.t('Change photo', 'غيّر الصورة'),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 18),
          AppField(
            label: context.t('Full name', 'الاسم بالكامل'),
            hint: context.l(mockUserName),
            controller: _name,
          ),
          const SizedBox(height: 12),
          AppField(
            label: context.t('City / area', 'المدينة / المنطقة'),
            hint: context.l(mockCity),
            controller: _city,
          ),
          const SizedBox(height: 12),
          AppField(
            label: context.t('Email (optional)', 'الإيميل (اختياري)'),
            controller: _email,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 22),
          Text(context.t('Favorite sports', 'رياضاتك المفضلة'),
              style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final sport in Sport.values)
                AppChip(
                  context.l(sport.label),
                  selected: _sports.contains(sport),
                  onTap: () => setState(() {
                    if (!_sports.remove(sport)) _sports.add(sport);
                  }),
                ),
            ],
          ),
          ErrorNote(_error
              ? context.t(
                  'Error: enter your name and city', 'خطأ: اكتب اسمك ومدينتك')
              : null),
          const SizedBox(height: 34),
          AppButton(
            widget.editing
                ? context.t('Save', 'حفظ')
                : context.t('Continue', 'كمّل'),
            onPressed: _save,
          ),
        ],
      );
}
