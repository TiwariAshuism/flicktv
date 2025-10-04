import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:better_player/better_player.dart';
import '../../../home/domain/entities/series.dart';
import '../bloc/video_player_bloc.dart';
import '../bloc/video_player_event.dart';
import '../bloc/video_player_state.dart';

class VideoPlayerPage extends StatefulWidget {
  final List<Series> series;
  final int initialIndex;

  const VideoPlayerPage({
    super.key,
    required this.series,
    required this.initialIndex,
  });

  @override
  State<VideoPlayerPage> createState() => _VideoPlayerPageState();
}

class _VideoPlayerPageState extends State<VideoPlayerPage> {
  late PageController _pageController;
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: _currentIndex);

    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  @override
  void dispose() {
    _pageController.dispose();

    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => VideoPlayerBloc(),
      child: Scaffold(
        backgroundColor: const Color.fromRGBO(0, 0, 0, 1),
        body: PageView.builder(
          controller: _pageController,
          scrollDirection: Axis.vertical,
          itemCount: widget.series.length,
          onPageChanged: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          itemBuilder: (context, index) {
            return VideoPlayerWidget(
              series: widget.series[index],
              isActive: index == _currentIndex,
            );
          },
        ),
      ),
    );
  }
}

class VideoPlayerWidget extends StatefulWidget {
  final Series series;
  final bool isActive;

  const VideoPlayerWidget({
    super.key,
    required this.series,
    required this.isActive,
  });

  @override
  State<VideoPlayerWidget> createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  BetterPlayerController? _betterPlayerController;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _initializePlayer();
    // Load video interactions when widget initializes
    context.read<VideoPlayerBloc>().add(LoadVideoInteractions(widget.series.id));
  }

  void _toggleLike() {
    context.read<VideoPlayerBloc>().add(ToggleLike(widget.series.id));
  }

  void _toggleBookmark() {
    context.read<VideoPlayerBloc>().add(ToggleBookmark(widget.series.id));
  }

  void _shareVideo() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('📤 Share functionality coming soon!'),
        duration: Duration(seconds: 2),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _showComments() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        height: MediaQuery.of(context).size.height * 0.6,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Comments',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close, color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: 5, // Mock comments
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: Colors.red,
                        child: Text(
                          'U${index + 1}',
                          style: const TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'User ${index + 1}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'This is a sample comment for the video. Great content!',
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _initializePlayer() {
    final betterPlayerConfiguration = BetterPlayerConfiguration(
      autoPlay: widget.isActive,
      looping: false,
      aspectRatio: 16 / 9,
      fit: BoxFit.cover,
      controlsConfiguration: const BetterPlayerControlsConfiguration(
        enableFullscreen: false,
        enableMute: true,
        enablePlayPause: true,
        enableProgressBar: true,
        enableSkips: false,
        showControlsOnInitialize: false,
        controlBarColor: Colors.black54,
      ),
    );

    final betterPlayerDataSource = BetterPlayerDataSource(
      BetterPlayerDataSourceType.network,
      widget.series.videoUrl,
    );

    _betterPlayerController = BetterPlayerController(betterPlayerConfiguration);
    _betterPlayerController!.setupDataSource(betterPlayerDataSource);
    setState(() {
      _isInitialized = true;
    });
  }

  @override
  void didUpdateWidget(VideoPlayerWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive && !oldWidget.isActive) {
      _betterPlayerController?.play();
    } else if (!widget.isActive && oldWidget.isActive) {
      _betterPlayerController?.pause();
    }
  }

  @override
  void dispose() {
    _betterPlayerController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<VideoPlayerBloc, VideoPlayerState>(
          listenWhen: (previous, current) {
            if (previous is! VideoPlayerLoaded || current is! VideoPlayerLoaded) {
              return false;
            }
            // Listen for like changes
            return previous.isLiked(widget.series.id) != current.isLiked(widget.series.id);
          },
          listener: (context, state) {
            if (state is VideoPlayerLoaded) {
              final isLiked = state.isLiked(widget.series.id);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(isLiked ? '❤️ Liked!' : '💔 Unliked'),
                  duration: const Duration(seconds: 1),
                  backgroundColor: isLiked ? Colors.red : Colors.grey,
                ),
              );
            }
          },
        ),
        BlocListener<VideoPlayerBloc, VideoPlayerState>(
          listenWhen: (previous, current) {
            if (previous is! VideoPlayerLoaded || current is! VideoPlayerLoaded) {
              return false;
            }
            // Listen for bookmark changes
            return previous.isBookmarked(widget.series.id) != current.isBookmarked(widget.series.id);
          },
          listener: (context, state) {
            if (state is VideoPlayerLoaded) {
              final isBookmarked = state.isBookmarked(widget.series.id);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(isBookmarked ? '🔖 Saved to watchlist' : '📋 Removed from watchlist'),
                  duration: const Duration(seconds: 1),
                  backgroundColor: isBookmarked ? Colors.blue : Colors.grey,
                ),
              );
            }
          },
        ),
      ],
      child: BlocBuilder<VideoPlayerBloc, VideoPlayerState>(
        builder: (context, state) {
          // Default values when state is not loaded yet
          bool isLiked = false;
          bool isBookmarked = false;
          int likeCount = 0;
          int commentCount = 0;

          if (state is VideoPlayerLoaded) {
            isLiked = state.isLiked(widget.series.id);
            isBookmarked = state.isBookmarked(widget.series.id);
            likeCount = state.getLikeCount(widget.series.id);
            commentCount = state.getCommentCount(widget.series.id);
          }

          return Stack(
            children: [
              if (_isInitialized && _betterPlayerController != null)
                SizedBox.expand(
                  child: FittedBox(
                    fit: BoxFit.cover,
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: MediaQuery.of(context).size.width * (9 / 16),
                      child: BetterPlayer(controller: _betterPlayerController!),
                    ),
                  ),
                )
              else
                const Center(
                  child: CircularProgressIndicator(color: Colors.red),
                ),
              Positioned(
                top: MediaQuery.of(context).padding.top + 16,
                left: 16,
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
              ),
              Positioned(
                bottom: 100,
                left: 16,
                right: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.series.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.series.description,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Positioned(
                bottom: 120,
                right: 16,
                child: Column(
                  children: [
                    // Like button
                    GestureDetector(
                      onTap: _toggleLike,
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.3),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          isLiked ? Icons.favorite : Icons.favorite_border,
                          color: isLiked ? Colors.red : Colors.white,
                          size: 28,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      likeCount.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Comments button
                    GestureDetector(
                      onTap: _showComments,
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.3),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.comment_outlined,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      commentCount.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Bookmark button
                    GestureDetector(
                      onTap: _toggleBookmark,
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.3),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                          color: isBookmarked ? Colors.yellow : Colors.white,
                          size: 28,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Share button
                    GestureDetector(
                      onTap: _shareVideo,
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.3),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.share_outlined,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Positioned(
                bottom: 20,
                right: 16,
                child: Column(
                  children: [
                    Icon(
                      Icons.keyboard_arrow_up,
                      color: Colors.white54,
                      size: 20,
                    ),
                    Text(
                      'Swipe',
                      style: TextStyle(
                        color: Colors.white54,
                        fontSize: 12,
                      ),
                    ),
                    Icon(
                      Icons.keyboard_arrow_down,
                      color: Colors.white54,
                      size: 20,
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
