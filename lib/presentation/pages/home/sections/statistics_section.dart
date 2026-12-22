import 'package:flutter/material.dart';
import 'package:nimbus/presentation/widgets/ui/ui_kit.dart';
import 'package:nimbus/values/values.dart';

class StatItemData {
  final num value;
  final String subtitle;
  final int decimals;
  final String suffix;

  StatItemData({
    required this.value,
    required this.subtitle,
    this.decimals = 0,
    this.suffix = '+',
  });
}

/// The key numbers under the hero, counting up when they come into view.
class StatisticsSection extends StatelessWidget {
  const StatisticsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final items = Data.statItemsData;
    final mobile = context.isMobile;
    final twoByTwo = context.screenWidth < 760;

    Widget divider({bool vertical = true}) => vertical
        ? Container(width: 1, height: 56, color: AppColors.border)
        : Container(height: 1, color: AppColors.border);

    Widget row(List<StatItemData> rowItems) => Row(
          children: [
            for (var i = 0; i < rowItems.length; i++) ...[
              if (i > 0) divider(),
              Expanded(child: _Stat(rowItems[i], mobile: mobile)),
            ],
          ],
        );

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: mobile ? 6 : 22,
        horizontal: mobile ? 4 : 12,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.border),
        boxShadow: AppShadow.card,
      ),
      child: twoByTwo && items.length == 4
          ? Column(
              children: [
                row(items.sublist(0, 2)),
                divider(vertical: false),
                row(items.sublist(2, 4)),
              ],
            )
          : row(items),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat(this.item, {required this.mobile});

  final StatItemData item;
  final bool mobile;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: mobile ? 18 : 8, horizontal: 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CountUp(
            value: item.value.toDouble(),
            decimals: item.decimals,
            suffix: item.suffix,
            style: AppText.stat(mobile).copyWith(color: AppColors.brand),
          ),
          const SizedBox(height: 6),
          Text(
            item.subtitle,
            textAlign: TextAlign.center,
            style: AppText.small(size: mobile ? 12.5 : 14),
          ),
        ],
      ),
    );
  }
}
