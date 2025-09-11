// =======================================================================
// YENİDEN KULLANILABİLİR WIDGET: ReorderableStaggeredView
// Bu bölüm, sanki ayrı bir paket dosyasıymış gibi tasarlandı.
// =======================================================================

import 'dart:async';

import 'package:core/utils/constants/app_constanst.dart';
import 'package:flutter/material.dart';

/// Sürükleme işlemi sırasında taşınan veriyi ve kaynağını tutan yardımcı sınıf.
class _DraggedItemInfo<T> {
  final T item;
  final int sourceColumnIndex;

  _DraggedItemInfo(this.item, this.sourceColumnIndex);
}

/// Otomatik yükseklik ayarlı, sütunlar arasında yeniden sıralanabilen
/// jenerik bir grid view.
class ReorderableStaggeredView<T> extends StatefulWidget {
  /// Görüntülenecek öğelerin tam listesi.
  final List<T> items;

  /// Her bir öğe için bir widget oluşturan fonksiyon.
  final Widget Function(BuildContext context, T item) itemBuilder;

  /// Bir öğe yeniden sıralandığında tetiklenen callback.
  /// Yeni sıralanmış listeyi parametre olarak döner.
  final void Function(List<T> reorderedItems) onReorder;

  /// Grid'deki sütun sayısı.
  final int crossAxisCount;

  /// Sütunlar arasındaki yatay boşluk.
  final double spacing;

  /// Bir sütun içindeki öğeler arasındaki dikey boşluk.
  final double runSpacing;

  /// Grid'in kenarlarındaki dış boşluk.
  final EdgeInsets padding;

  /// Animasyonların süresi.
  final Duration animationDuration;

  /// Sürüklenen öğenin "hayalet" görünümünün yüksekliği (elevation).
  final double feedbackElevation;

  /// Otomatik kaydırma için üst widget'tan gelen ScrollController.
  final ScrollController? scrollController;

  /// Bir öğeye sürüklemeden uzun basıldığında tetiklenir.
  /// Menü veya diyalog göstermek için kullanılabilir.
  final void Function(BuildContext context, T item)? onItemLongPress;

  const ReorderableStaggeredView({
    super.key,
    required this.items,
    required this.itemBuilder,
    required this.onReorder,
    this.crossAxisCount = 2,
    this.spacing = 8.0,
    this.runSpacing = 8.0,
    this.padding = const EdgeInsets.all(8.0),
    this.animationDuration = const Duration(milliseconds: 200),
    this.feedbackElevation = 4.0,
    this.scrollController,
    this.onItemLongPress,
  }) : assert(crossAxisCount > 0, 'crossAxisCount must be greater than 0');

  @override
  State<ReorderableStaggeredView<T>> createState() =>
      _ReorderableStaggeredViewState<T>();
}

class _ReorderableStaggeredViewState<T>
    extends State<ReorderableStaggeredView<T>> {
  late List<List<T>> _columns;
  T? _draggedItem;
  Timer? _scrollTimer;

  /// OPTİMİZASYON: Sürüklenen öğenin widget'ını (placeholder'da kullanılacak olan)
  /// her seferinde yeniden oluşturmak yerine, sürükleme başladığında bir kez
  /// oluşturup önbelleğe alıyoruz. Bu, sürükleme sırasında hedefler
  /// arasında geçiş yaparken yaşanan takılmayı önler.
  Widget? _draggedItemPlaceholderChild;

  @override
  void initState() {
    super.initState();
    _distributeItems();
  }

  @override
  void dispose() {
    _stopScrolling();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant ReorderableStaggeredView<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.crossAxisCount != oldWidget.crossAxisCount ||
        !_listContentsEqual(widget.items, oldWidget.items)) {
      _distributeItems();
    }
  }

  bool _listContentsEqual(List<T> a, List<T> b) {
    if (a.length != b.length) return false;
    return a.toSet().containsAll(b.toSet());
  }

  void _distributeItems() {
    _columns = List.generate(widget.crossAxisCount, (_) => []);
    for (int i = 0; i < widget.items.length; i++) {
      _columns[i % widget.crossAxisCount].add(widget.items[i]);
    }
  }

  void _handleDrop({
    required _DraggedItemInfo<T> draggedItemInfo,
    required T targetItem,
    required int targetColumnIndex,
  }) {
    setState(() {
      final draggedItem = draggedItemInfo.item;
      final sourceColumnIndex = draggedItemInfo.sourceColumnIndex;

      _columns[sourceColumnIndex].remove(draggedItem);

      final targetList = _columns[targetColumnIndex];
      final targetIndex = targetList.indexOf(targetItem);

      if (targetIndex != -1) {
        targetList.insert(targetIndex, draggedItem);
      } else {
        targetList.add(draggedItem);
      }

      _draggedItem = null;
      _draggedItemPlaceholderChild = null; // Önbelleği temizle
    });

    _flattenAndNotify();
  }

  void _flattenAndNotify() {
    final List<T> reorderedItems = [];
    int maxLength = 0;
    for (final column in _columns) {
      if (column.length > maxLength) {
        maxLength = column.length;
      }
    }

    for (int i = 0; i < maxLength; i++) {
      for (int j = 0; j < widget.crossAxisCount; j++) {
        if (i < _columns[j].length) {
          reorderedItems.add(_columns[j][i]);
        }
      }
    }
    widget.onReorder(reorderedItems);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final double columnWidth = (constraints.maxWidth -
              widget.padding.horizontal -
              (widget.spacing * (widget.crossAxisCount - 1))) /
          widget.crossAxisCount;

      return Listener(
        onPointerMove: _handlePointerMove,
        child: Padding(
          padding: widget.padding,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(
              widget.crossAxisCount,
              (columnIndex) {
                return Expanded(
                  child: SizedBox(
                    width: columnWidth,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: _columns[columnIndex].map(
                        (item) {
                          return Padding(
                            key: ValueKey(item),
                            padding: EdgeInsets.only(bottom: widget.runSpacing),
                            child: _buildDraggableItem(
                                item, columnIndex, columnWidth),
                          );
                        },
                      ).toList(),
                    ),
                  ),
                );
              },
            )
                .expand(
                  (widget) => [
                    widget,
                    SizedBox(width: this.widget.spacing),
                  ],
                )
                .toList()
              ..removeLast(),
          ),
        ),
      );
    });
  }

  Widget _buildDraggableItem(T item, int columnIndex, double columnWidth) {
    final bool isDraggedItem = _draggedItem == item;

    return Builder(builder: (context) {
      return DragTarget<_DraggedItemInfo<T>>(
        builder: (context, candidateData, rejectedData) {
          final bool isPotentialTarget = candidateData.isNotEmpty;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedSwitcher(
                duration: widget.animationDuration,
                transitionBuilder: (child, animation) {
                  final curvedAnimation = CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeOut,
                  );
                  return FadeTransition(
                    opacity: curvedAnimation,
                    child: SizeTransition(
                        sizeFactor: curvedAnimation, child: child),
                  );
                },
                child: (isPotentialTarget && !isDraggedItem)
                    ? _buildPlaceholderWidget(
                        columnWidth,
                        EdgeInsets.only(
                          bottom: widget.runSpacing,
                        ),
                      )
                    : const SizedBox.shrink(),
              ),
              LongPressDraggable<_DraggedItemInfo<T>>(
                data: _DraggedItemInfo<T>(item, columnIndex),
                feedback: _buildFeedbackWidget(item, columnWidth),
                child: AnimatedScale(
                  duration: widget.animationDuration,
                  curve: Curves.easeOut,
                  scale: isDraggedItem ? 0.9 : 1.0,
                  child: AnimatedOpacity(
                    duration: widget.animationDuration,
                    curve: Curves.easeOut,
                    opacity: isDraggedItem ? 0.3 : 1.0,
                    child: widget.itemBuilder(context, item),
                  ),
                ),
                onDragStarted: () {
                  final placeholderChild = widget.itemBuilder(context, item);
                  setState(() {
                    _draggedItem = item;
                    _draggedItemPlaceholderChild = placeholderChild;
                  });
                },
                onDragEnd: (details) {
                  if (widget.onItemLongPress != null &&
                      !details.wasAccepted &&
                      details.velocity.pixelsPerSecond.distanceSquared < 1.0) {
                    widget.onItemLongPress!(context, item);
                  }
                  setState(() {
                    _stopScrolling();
                    _draggedItem = null;
                    _draggedItemPlaceholderChild = null;
                  });
                },
              ),
            ],
          );
        },
        onWillAcceptWithDetails: (info) {
          final draggedItemInfo = info.data;
          final draggedItem = draggedItemInfo.item;

          if (draggedItem == item) return false;

          final sourceColumnIndex = draggedItemInfo.sourceColumnIndex;
          if (sourceColumnIndex == columnIndex) {
            final column = _columns[sourceColumnIndex];
            final draggedItemIndex = column.indexOf(draggedItem);
            final targetItemIndex = column.indexOf(item);
            if (draggedItemIndex != -1 &&
                targetItemIndex == draggedItemIndex + 1) {
              return false;
            }
          }

          return _draggedItem != null;
        },
        onAcceptWithDetails: (info) {
          _stopScrolling();
          _handleDrop(
            draggedItemInfo: info.data,
            targetItem: item,
            targetColumnIndex: columnIndex,
          );
        },
      );
    });
  }

  void _handlePointerMove(PointerMoveEvent event) {
    final scrollController = widget.scrollController;
    if (_draggedItem == null ||
        scrollController == null ||
        !scrollController.hasClients) {
      _stopScrolling();
      return;
    }

    final RenderBox renderBox = context.findRenderObject() as RenderBox;
    final pointerLocalPosition = renderBox.globalToLocal(event.position);

    final viewportTop = scrollController.offset;
    final viewportBottom =
        viewportTop + scrollController.position.viewportDimension;

    const double scrollZoneExtent = 60.0;
    const double scrollSpeed = 10.0;

    if (pointerLocalPosition.dy > viewportBottom - scrollZoneExtent) {
      _startScrolling(scrollSpeed, scrollController);
    } else if (pointerLocalPosition.dy < viewportTop + scrollZoneExtent) {
      _startScrolling(-scrollSpeed, scrollController);
    } else {
      _stopScrolling();
    }
  }

  void _startScrolling(double velocity, ScrollController scrollController) {
    if (_scrollTimer?.isActive == true) {
      return;
    }

    _scrollTimer = Timer.periodic(const Duration(milliseconds: 16), (timer) {
      final newOffset = (scrollController.offset + velocity)
          .clamp(0.0, scrollController.position.maxScrollExtent);

      if (newOffset != scrollController.offset) {
        scrollController.jumpTo(newOffset);
      } else {
        _stopScrolling();
      }
    });
  }

  void _stopScrolling() {
    _scrollTimer?.cancel();
    _scrollTimer = null;
  }

  Widget _buildPlaceholderWidget(double width, EdgeInsets? margin) {
    return Container(
      width: width,
      margin: margin,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.onSurface.withAlpha(30),
        borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
      ),
      child: Opacity(
        opacity: 0,
        child: _draggedItemPlaceholderChild,
      ),
    );
  }

  Widget _buildFeedbackWidget(T item, double width) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 1, end: 1.05),
      duration: widget.animationDuration,
      curve: Curves.easeOut,
      builder: (context, scale, child) {
        return AnimatedRotation(
          turns: 0.01,
          duration: widget.animationDuration,
          curve: Curves.easeOut,
          child: AnimatedScale(
            duration: widget.animationDuration,
            curve: Curves.easeOut,
            scale: scale,
            child: child,
          ),
        );
      },
      child: Material(
        color: Colors.transparent,
        elevation: widget.feedbackElevation,
        child: SizedBox(
          width: width,
          child: widget.itemBuilder(context, item),
        ),
      ),
    );
  }
}
