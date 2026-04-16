import 'package:alwathba_ios_app/core/constants/app_colors.dart';
import 'package:alwathba_ios_app/core/utils/appbar_custom_widget.dart';
import 'package:alwathba_ios_app/core/utils/spacing.dart';
import 'package:alwathba_ios_app/presentation/horse_list_section/widgets/horse_tabbar_widget.dart';
import 'package:alwathba_ios_app/presentation/races_section/controller/race_provider.dart';
import 'package:alwathba_ios_app/presentation/races_section/widgets/race_card_dialogue.dart';
import 'package:alwathba_ios_app/presentation/races_section/widgets/race_card_shimmer_widget.dart';
import 'package:alwathba_ios_app/presentation/races_section/widgets/race_card_widget.dart';
import 'package:alwathba_ios_app/presentation/races_section/screens/race_wins_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class RaceListScreen extends StatefulWidget {
  const RaceListScreen({super.key, required this.keyType});
  final String keyType;
  @override
  State<RaceListScreen> createState() => _RaceListScreenState();
}

class _RaceListScreenState extends State<RaceListScreen> {
  late Future<void> _raceFuture;
  bool _playEntryAnimation = false;
  final Set<String> _animatedItems = {};
  bool _entryAnimationScheduled = false;

  Future<void> _openTrackSurfaceFilter() async {
    final selected = await showDialog<String>(
      context: context,
      builder: (context) => const TrackSurfaceDialog(),
    );

    if (!mounted || selected == null) return;

    final normalized = selected.trim();
    final lower = normalized.toLowerCase();
    final filterValue =
        lower == 'all' ? '' : (lower == 'synthetic' ? 'Synthetic' : normalized);

    setState(() {
      _raceFuture = context.read<RaceProvider>().fetchRaces(
            filterType: filterValue,
            keyType: widget.keyType,
            keyId: '2026',
          );
    });
  }

  @override
  void initState() {
    super.initState();
    _raceFuture = Future.microtask(() {
      final provider = context.read<RaceProvider>();
      provider.searchController.clear();
      return provider.fetchRaces(
        searchValue: '',
        filterType: '',
        keyType: widget.keyType,
        keyId: '2026',
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RaceProvider>();

    return Scaffold(
      appBar: CustomAppBar(
          title: widget.keyType == 'RACE_FLAT'
              ? "Flat Race Details - 2026"
              : "Endurance Race Details - 2026"),
      body: FutureBuilder<void>(
        future: _raceFuture,
        builder: (context, snapshot) {
          return Column(
            children: [
              Spacing.heightB(10),
              HorseSearchBar(
                controller: provider.searchController,
                hintText: 'Search race name...',
                onSearch: () => provider.onSearch(),
                onRefresh: () => provider.onRefresh(),
                onFilterTap: _openTrackSurfaceFilter,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      provider.listedInfo.isEmpty
                          ? "All Tracks"
                          : provider.listedInfo,
                      style: TextStyle(
                          fontSize: 12.sp, color: AppColors.buttonColor),
                    ),
                    Consumer<RaceProvider>(
                      builder: (context, provider, child) {
                        return provider.isLoading
                            ? const SizedBox.shrink()
                            : Text(
                               "Total ${provider.races.length} records",
                                style: TextStyle(
                                    fontSize: 12.sp,
                                    color: Colors.grey.withOpacity(0.5)),
                              );
                      },
                    ),
                  ],
                ),
              ),
              Expanded(
                child: _buildBody(provider, snapshot),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildBody(RaceProvider provider, AsyncSnapshot<void> snapshot) {
    if (snapshot.connectionState == ConnectionState.waiting ||
        provider.isLoading) {
      return const RaceListShimmer();
    }

    if (provider.errorMessage != null && provider.races.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(provider.errorMessage!),
            SizedBox(height: 10.h),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _raceFuture = context.read<RaceProvider>().fetchRaces(
                        keyType: widget.keyType,
                        keyId: '2026',
                      );
                });
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (provider.races.isEmpty) {
      return const Center(child: Text("No races found"));
    }

    // Start entry animation only once (first screen open + first data load).
    if (!_playEntryAnimation &&
        !_entryAnimationScheduled &&
        provider.races.isNotEmpty) {
      _entryAnimationScheduled = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        setState(() {
          _playEntryAnimation = true;
        });
      });
    }

    final listView = ListView.builder(
      padding: EdgeInsets.all(12.w),
      itemCount: provider.races.length,
      itemBuilder: (_, i) {
        final race = provider.races[i];

        final child = GestureDetector(
          onTap: () async {
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => RaceWinsListScreen(
                  raceId: race.itemId,
                ),
              ),
            );

            if (context.mounted) {
              final provider = context.read<RaceProvider>();
              provider.searchController.clear();
              setState(() {
                _raceFuture = provider.fetchRaces(
                  searchValue: '',
                  filterType: '',
                  keyType: widget.keyType,
                  keyId: '2026',
                );
              });
            }
          },
          child: RaceCard(item: race),
        );

        final itemKey = '${race.itemId}_$i';
        final hasAnimated = _animatedItems.contains(itemKey);

        // Same condition style as other list screens: only animate items during
        // first entry, and stop animating after a certain index.
        if (!_playEntryAnimation || hasAnimated || i > 10) return child;

        return TweenAnimationBuilder<double>(
          tween: Tween(begin: 1, end: 0),
          duration: Duration(milliseconds: 700 + (i * 100)),
          curve: Curves.easeOutCubic,
          onEnd: () {
            _animatedItems.add(itemKey);
          },
          builder: (context, value, childWidget) {
            return Transform.translate(
              offset: Offset(value * 120, 0),
              child: Opacity(
                opacity: 1 - value,
                child: childWidget,
              ),
            );
          },
          child: child,
        );
      },
    );

    if (!_playEntryAnimation) {
      return listView;
    }

    return AnimatedOpacity(
      opacity: _playEntryAnimation ? 1 : 0,
      duration: const Duration(milliseconds: 500),
      child: AnimatedSlide(
        offset: _playEntryAnimation ? Offset.zero : const Offset(0, 0.1),
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOut,
        child: listView,
      ),
    );
  }
}
