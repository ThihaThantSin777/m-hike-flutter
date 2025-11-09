import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:m_hike/features/hike_management/presentation/widgets/empty_state_widget.dart';
import 'package:provider/provider.dart';
import '../../../../core/database/database_helper.dart';
import '../../../../injection_container.dart' as di;
import '../providers/hike_provider.dart';
import '../widgets/error_widget.dart';
import '../widgets/hike_card.dart';
import '../widgets/loading_widget.dart';
import 'add_edit_hike_page.dart';
import 'hike_detail_page.dart';

class HikeListPage extends StatefulWidget {
  const HikeListPage({super.key});

  @override
  State<HikeListPage> createState() => _HikeListPageState();
}

class _HikeListPageState extends State<HikeListPage>
    with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  
  static const _darkTop = Color(0xFF0A1929);
  static const _darkMid = Color(0xFF1A2F42);
  static const _darkBot = Color(0xFF2A4A5E);
  static const _accentBlue = Color(0xFF29B6F6);
  static const _accentBlue2 = Color(0xFF03A9F4);

  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  late AnimationController _fabController;
  late Animation<double> _fabAnimation;

  Timer? _debounce;
  bool _showExtendedFab = true;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();

    _fabController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fabAnimation = CurvedAnimation(
      parent: _fabController,
      curve: Curves.easeOutBack,
    );

    _scrollController.addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HikeProvider>().loadHikes();
      _fabController.forward();
    });
  }

  void _onScroll() {
    final shouldShow = !_scrollController.hasClients ||
        _scrollController.position.userScrollDirection != ScrollDirection.reverse;

    if (shouldShow != _showExtendedFab) {
      setState(() => _showExtendedFab = shouldShow);
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _scrollController.dispose();
    _searchController.dispose();
    _fabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      extendBodyBehindAppBar: false,
      backgroundColor: _darkMid,
      appBar: _buildCosmicAppBar(),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [_darkTop, _darkMid, _darkBot],
          ),
        ),
        child: Column(
          children: [
            _buildSearchBar(),
            Expanded(
              child: Consumer<HikeProvider>(
                builder: (context, provider, _) {
                  return AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    switchInCurve: Curves.easeOutCubic,
                    switchOutCurve: Curves.easeInCubic,
                    child: provider.isLoading
                        ? const LoadingWidget(
                      key: ValueKey('loading'),
                      message: 'Loading hikes...',
                    )
                        : provider.hasError
                        ? ErrorDisplayWidget(
                      key: const ValueKey('error'),
                      message: provider.errorMessage ?? 'Unknown error',
                      onRetry: () => provider.loadHikes(),
                    )
                        : provider.isEmpty
                        ? EmptyStateWidget(
                      key: const ValueKey('empty'),
                      message: provider.isSearching
                          ? 'No hikes match "${_searchController.text}"\nTry a different search term'
                          : 'Start planning your next adventure\nand create your first hike!',
                      icon: provider.isSearching
                          ? Icons.search_off
                          : Icons.hiking_outlined,
                      onActionPressed: provider.isSearching ? null : _navigateToAddHike,
                      actionLabel: provider.isSearching ? null : 'Create First Hike',
                    )
                        : RefreshIndicator(
                      key: const ValueKey('list'),
                      onRefresh: () => provider.loadHikes(),
                      color: _accentBlue,
                      backgroundColor: _darkMid,
                      child: ListView.builder(
                        controller: _scrollController,
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.only(
                          left: 16,
                          right: 16,
                          top: 8,
                          bottom: 100,
                        ),
                        itemCount: provider.hikes.length,
                        itemBuilder: (context, index) {
                          final hike = provider.hikes[index];
                          return TweenAnimationBuilder<double>(
                            duration: Duration(milliseconds: 260 + (index * 40)),
                            tween: Tween(begin: 0.0, end: 1.0),
                            curve: Curves.easeOutCubic,
                            builder: (context, value, child) {
                              return Transform.translate(
                                offset: Offset(0, 16 * (1 - value)),
                                child: Opacity(opacity: value, child: child),
                              );
                            },
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 12.0),
                              child: HikeCard(
                                hike: hike,
                                onTap: () => _navigateToDetail(hike.id!),
                                onDelete: () => _showDeleteDialog(hike.id!, hike.name),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: _buildFloatingActionButton(),
    );
  }

  

  PreferredSizeWidget _buildCosmicAppBar() {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [_darkTop, _darkMid],
          ),
        ),
      ),
      titleSpacing: 12,
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
              boxShadow: [
                BoxShadow(
                  color: _accentBlue.withValues(alpha: 0.15),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: const Icon(Icons.hiking, size: 20, color: Colors.white),
          ),
          const SizedBox(width: 12),
          const Text(
            'M-Hike',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
              color: Colors.white,
            ),
          ),
        ],
      ),
      actions: [
        Consumer<HikeProvider>(
          builder: (context, provider, _) {
            if (provider.isLoading || provider.hasError || provider.isEmpty) {
              return const SizedBox.shrink();
            }
            return Container(
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
              ),
              child: Theme(
                data: Theme.of(context).copyWith(
                  cardColor: _darkMid,
                  dividerColor: Colors.white.withValues(alpha: 0.12),
                  textTheme: Theme.of(context).textTheme.apply(bodyColor: Colors.white),
                  iconTheme: const IconThemeData(color: Colors.white),
                ),
                child: PopupMenuButton<String>(
                  icon: const Icon(Icons.more_vert, color: Colors.white),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  onSelected: (value) async {
                    if (value == 'delete_all') {
                      _showDeleteAllDialog();
                    } else if (value == 'reseed') {
                      _showReseedDialog();
                    }
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: 'reseed',
                      child: Row(
                        children: const [
                          Icon(Icons.refresh, color: _accentBlue),
                          SizedBox(width: 12),
                          Text('Reseed Sample Data'),
                        ],
                      ),
                    ),
                    const PopupMenuDivider(),
                    PopupMenuItem(
                      value: 'delete_all',
                      child: Row(
                        children: const [
                          Icon(Icons.delete_sweep, color: Colors.redAccent),
                          SizedBox(width: 12),
                          Text('Delete All Hikes'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      margin: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: _accentBlue.withValues(alpha: 0.35)),
        boxShadow: [
          BoxShadow(
            color: _accentBlue.withValues(alpha: 0.18),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ValueListenableBuilder<TextEditingValue>(
        valueListenable: _searchController,
        builder: (_, value, _) {
          return TextField(
            controller: _searchController,
            style: const TextStyle(fontSize: 16, color: Colors.white),
            cursorColor: _accentBlue,
            decoration: InputDecoration(
              hintText: 'Search your adventures...',
              hintStyle: TextStyle(color: Colors.white.withValues(alpha: 0.55), fontSize: 16),
              prefixIcon: Container(
                margin: const EdgeInsets.all(10),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [_accentBlue, _accentBlue2]),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.search, color: Colors.white, size: 20),
              ),
              suffixIcon: value.text.isNotEmpty
                  ? IconButton(
                icon: Icon(Icons.clear, color: Colors.white.withValues(alpha: 0.7)),
                onPressed: () {
                  _searchController.clear();
                  context.read<HikeProvider>().clearSearch();
                },
              )
                  : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: Colors.white.withValues(alpha: 0.04),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            ),
            onChanged: (text) {
              _debounce?.cancel();
              _debounce = Timer(const Duration(milliseconds: 250), () {
                if (text.isEmpty) {
                  context.read<HikeProvider>().clearSearch();
                } else {
                  context.read<HikeProvider>().searchHikes(text);
                }
              });
            },
          );
        },
      ),
    );
  }

  Widget _buildFloatingActionButton() {
    return Consumer<HikeProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading || provider.hasError || provider.isEmpty) {
          return const SizedBox.shrink();
        }

        return ScaleTransition(
          scale: _fabAnimation,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: const LinearGradient(colors: [_accentBlue, _accentBlue2]),
              boxShadow: [
                BoxShadow(
                  color: _accentBlue.withValues(alpha: 0.45),
                  blurRadius: 22,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: _navigateToAddHike,
                borderRadius: BorderRadius.circular(16),
                child: AnimatedPadding(
                  duration: const Duration(milliseconds: 200),
                  padding: EdgeInsets.symmetric(
                    horizontal: _showExtendedFab ? 24 : 16,
                    vertical: 16,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.25),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.add, color: Colors.white, size: 20),
                      ),
                      AnimatedSize(
                        duration: const Duration(milliseconds: 200),
                        curve: Curves.easeOut,
                        child: SizedBox(width: _showExtendedFab ? 12 : 0),
                      ),
                      if (_showExtendedFab)
                        const Text(
                          'Add Hike',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            letterSpacing: 0.5,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  

  void _navigateToAddHike() {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (_, animation, _) => const AddEditHikePage(),
        transitionsBuilder: (_, animation, _, child) {
          const begin = Offset(0.0, 1.0);
          const end = Offset.zero;
          final tween = Tween(begin: begin, end: end)
              .chain(CurveTween(curve: Curves.easeInOutCubic));
          return SlideTransition(position: animation.drive(tween), child: child);
        },
        transitionDuration: const Duration(milliseconds: 380),
      ),
    );
  }

  void _navigateToDetail(int hikeId) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (_, _, _) => HikeDetailPage(hikeId: hikeId),
        transitionsBuilder: (_, animation, _, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          final tween = Tween(begin: begin, end: end)
              .chain(CurveTween(curve: Curves.easeInOutCubic));
          return SlideTransition(position: animation.drive(tween), child: child);
        },
        transitionDuration: const Duration(milliseconds: 380),
      ),
    );
  }

  void _showDeleteDialog(int hikeId, String hikeName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: _darkMid,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.red.withValues(alpha: 0.35)),
              ),
              child: const Icon(Icons.delete_outline, color: Colors.red),
            ),
            const SizedBox(width: 12),
            const Text('Delete Hike', style: TextStyle(color: Colors.white)),
          ],
        ),
        content: Text(
          'Are you sure you want to delete "$hikeName"?',
          style: TextStyle(color: Colors.white.withValues(alpha: 0.9)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(
              foregroundColor: Colors.white70,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              final success =
              await context.read<HikeProvider>().deleteHikeById(hikeId);

              if (!mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Row(
                    children: [
                      Icon(success ? Icons.check_circle : Icons.error,
                          color: Colors.white),
                      const SizedBox(width: 12),
                      Text(success
                          ? 'Hike deleted successfully'
                          : 'Failed to delete hike'),
                    ],
                  ),
                  backgroundColor:
                  success ? const Color(0xFF4CAF50) : const Color(0xFFE53935),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _showDeleteAllDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: _darkMid,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.red.withValues(alpha: 0.35)),
              ),
              child: const Icon(Icons.delete_sweep, color: Colors.red),
            ),
            const SizedBox(width: 12),
            const Text('Delete All Hikes', style: TextStyle(color: Colors.white)),
          ],
        ),
        content: Text(
          'Are you sure you want to delete ALL hikes? This action cannot be undone.',
          style: TextStyle(color: Colors.white.withValues(alpha: 0.9)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(
              foregroundColor: Colors.white70,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              final success =
              await context.read<HikeProvider>().deleteAllHikesData();

              if (!mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Row(
                    children: [
                      Icon(success ? Icons.check_circle : Icons.error,
                          color: Colors.white),
                      const SizedBox(width: 12),
                      Text(success
                          ? 'All hikes deleted successfully'
                          : 'Failed to delete hikes'),
                    ],
                  ),
                  backgroundColor:
                  success ? const Color(0xFF4CAF50) : const Color(0xFFE53935),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Delete All'),
          ),
        ],
      ),
    );
  }

  void _showReseedDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: _darkMid,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [_accentBlue, _accentBlue2]),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.refresh, color: Colors.white),
            ),
            const SizedBox(width: 12),
            const Text('Reseed Database', style: TextStyle(color: Colors.white)),
          ],
        ),
        content: Text(
          'This will delete all existing hikes and add 30 sample hikes from different countries. Continue?',
          style: TextStyle(color: Colors.white.withValues(alpha: 0.9)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(
              foregroundColor: Colors.white70,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);

              
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (context) => Center(
                  child: Container(
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: _darkTop,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
                      boxShadow: [
                        BoxShadow(
                          color: _accentBlue.withValues(alpha: 0.18),
                          blurRadius: 22,
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SizedBox(
                          width: 26,
                          height: 26,
                          child: CircularProgressIndicator(
                            strokeWidth: 3,
                            color: _accentBlue,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Text(
                          'Reseeding database...',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white.withValues(alpha: 0.95),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );

              try {
                await di.sl<DatabaseHelper>().reseedDatabase();
                await context.read<HikeProvider>().loadHikes();

                if (!mounted) return;
                Navigator.pop(context); 
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Row(
                      children: const [
                        Icon(Icons.check_circle, color: Colors.white),
                        SizedBox(width: 12),
                        Expanded(child: Text('Database reseeded with 30 sample hikes!')),
                      ],
                    ),
                    backgroundColor: const Color(0xFF4CAF50),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    duration: const Duration(seconds: 3),
                  ),
                );
              } catch (e) {
                if (!mounted) return;
                Navigator.pop(context); 
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Row(
                      children: [
                        const Icon(Icons.error, color: Colors.white),
                        const SizedBox(width: 12),
                        Expanded(child: Text('Error reseeding database: $e')),
                      ],
                    ),
                    backgroundColor: const Color(0xFFE53935),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: _accentBlue,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Reseed'),
          ),
        ],
      ),
    );
  }
}
