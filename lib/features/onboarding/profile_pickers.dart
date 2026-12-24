import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/app_colors.dart';
import '../../core/services/profile_service.dart';
import '../../core/services/sound_service.dart';
import '../../core/widgets/common.dart';

/// Tanışma adımlarında ve ayarlarda ortak kullanılan seçim alanları.
/// Her seçim anında cihaza kaydedilir.

class NicknameField extends StatefulWidget {
  const NicknameField({super.key});

  @override
  State<NicknameField> createState() => _NicknameFieldState();
}

class _NicknameFieldState extends State<NicknameField> {
  late final _controller =
      TextEditingController(text: ProfileService.to.nickname.value);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => TextField(
        controller: _controller,
        maxLength: ProfileService.maxNicknameLength,
        textCapitalization: TextCapitalization.words,
        textInputAction: TextInputAction.done,
        autocorrect: false,
        enableSuggestions: false,
        // Cihazın kayıtlı kişisel bilgileri önermesini engeller.
        autofillHints: const [],
        onChanged: ProfileService.to.setNickname,
        onTapOutside: (_) => FocusScope.of(context).unfocus(),
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
        decoration: const InputDecoration(
          labelText: 'Takma adın',
          helperText: 'Gerçek adını yazma, kendine havalı bir ad bul!',
          helperMaxLines: 3,
          prefixIcon: Icon(Icons.badge_rounded, color: AppColors.deepBlue),
        ),
      );
}

class _ChoiceTile extends StatelessWidget {
  final bool selected;
  final String label;
  final VoidCallback onTap;
  final Widget child;

  const _ChoiceTile({
    super.key,
    required this.selected,
    required this.label,
    required this.onTap,
    required this.child,
  });

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        selected: selected,
        label: label,
        excludeSemantics: true,
        onTap: onTap,
        child: Material(
          color: Colors.white,
          elevation: selected ? 4 : 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(
              color: selected ? AppColors.deepOrange : const Color(0xFFD5DDE5),
              width: selected ? 4 : 2,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () {
              SoundService.to.play(Sfx.tap);
              onTap();
            },
            child: child,
          ),
        ),
      );
}

/// Eşit genişlikte sütunlara dizer; satır yüksekliği içeriğe göre uzar.
class _TileGrid extends StatelessWidget {
  final double minTileWidth;
  final int maxColumns;
  final List<Widget> children;

  const _TileGrid({
    required this.minTileWidth,
    required this.maxColumns,
    required this.children,
  });

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (context, constraints) {
          const gap = 12.0;
          final columns = ((constraints.maxWidth + gap) / (minTileWidth + gap))
              .floor()
              .clamp(1, maxColumns);
          final width = (constraints.maxWidth - (columns - 1) * gap) / columns;
          return Wrap(
            spacing: gap,
            runSpacing: gap,
            children: [
              for (final child in children)
                SizedBox(width: width, child: child),
            ],
          );
        },
      );
}

class AvatarPicker extends StatelessWidget {
  const AvatarPicker({super.key});

  @override
  Widget build(BuildContext context) => Obx(() {
        final profile = ProfileService.to;
        return _TileGrid(
          minTileWidth: 92,
          maxColumns: 6,
          children: [
            for (final (index, avatar) in avatarOptions.indexed)
              _ChoiceTile(
                key: ValueKey('avatar-$index'),
                selected: profile.avatarIndex.value == index,
                label: avatar.name,
                onTap: () => profile.setAvatar(index),
                child: AspectRatio(
                  aspectRatio: 1,
                  child: AppImage(avatar.image,
                      width: 140, fallbackIcon: Icons.face_rounded),
                ),
              ),
          ],
        );
      });
}

class VehiclePicker extends StatelessWidget {
  const VehiclePicker({super.key});

  @override
  Widget build(BuildContext context) => Obx(() {
        final profile = ProfileService.to;
        return _TileGrid(
          minTileWidth: 130,
          maxColumns: 4,
          children: [
            for (final (index, vehicle) in vehicleOptions.indexed)
              _ChoiceTile(
                key: ValueKey('vehicle-$index'),
                selected: profile.vehicleIndex.value == index,
                label: vehicle.name,
                onTap: () => profile.setVehicle(index),
                child: Column(
                  children: [
                    AspectRatio(
                      aspectRatio: 1.05,
                      child: AppImage(vehicle.image,
                          width: 200, fallbackIcon: Icons.flight_rounded),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Text(
                        vehicle.name,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.navy,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        );
      });
}

class EquipmentPicker extends StatelessWidget {
  const EquipmentPicker({super.key});

  @override
  Widget build(BuildContext context) => Obx(() {
        final profile = ProfileService.to;
        return _TileGrid(
          minTileWidth: 260,
          maxColumns: 2,
          children: [
            for (final item in equipmentOptions)
              _ChoiceTile(
                key: ValueKey('equipment-${item.id}'),
                selected: profile.equipment.contains(item.id),
                label: '${item.name}. ${item.description}',
                onTap: () => profile.toggleEquipment(item.id),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Icon(item.icon, size: 40, color: AppColors.deepBlue),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.name,
                                style: Theme.of(context).textTheme.titleMedium),
                            Text(item.description,
                                style: const TextStyle(fontSize: 15)),
                          ],
                        ),
                      ),
                      Icon(
                        profile.equipment.contains(item.id)
                            ? Icons.check_circle_rounded
                            : Icons.circle_outlined,
                        color: profile.equipment.contains(item.id)
                            ? AppColors.deepGreen
                            : const Color(0xFF7B8794),
                        size: 28,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      });
}
