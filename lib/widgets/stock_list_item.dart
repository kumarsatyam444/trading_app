import 'package:flutter/material.dart';
import '../models/stock.dart';
import '../theme/app_theme.dart';

class StockListItem extends StatefulWidget {
  final Stock stock;
  final int index;

  const StockListItem({
    Key? key,
    required this.stock,
    required this.index,
  }) : super(key: key);

  @override
  State<StockListItem> createState() => _StockListItemState();
}

class _StockListItemState extends State<StockListItem>
    with TickerProviderStateMixin {
  late AnimationController _priceAnimationController;
  late Animation<Color?> _priceColorAnimation;
  Stock? _previousStock;

  @override
  void initState() {
    super.initState();
    _priceAnimationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _priceColorAnimation = ColorTween(
      begin: Colors.transparent,
      end: Colors.transparent,
    ).animate(_priceAnimationController);
    _previousStock = widget.stock;
  }

  @override
  void didUpdateWidget(StockListItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_previousStock != null && oldWidget.stock.price != widget.stock.price) {
      _animatePriceChange();
    }
    _previousStock = widget.stock;
  }

  void _animatePriceChange() {
    final isIncrease = widget.stock.change > 0;
    _priceColorAnimation = ColorTween(
      begin: isIncrease 
          ? AppTheme.successColor.withOpacity(0.3)
          : AppTheme.errorColor.withOpacity(0.3),
      end: Colors.transparent,
    ).animate(_priceAnimationController);

    _priceAnimationController.forward(from: 0);
  }

  @override
  void dispose() {
    _priceAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _priceColorAnimation,
      builder: (context, child) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: _priceColorAnimation.value ?? AppTheme.surfaceColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppTheme.borderColor,
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: AppTheme.shadowColor.withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              // Stock Symbol and Name
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.stock.symbol,
                      style: AppTheme.titleStyle.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      widget.stock.name,
                      style: AppTheme.subtitleStyle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              
              // Price Section
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '\$${widget.stock.price.toStringAsFixed(2)}',
                      style: AppTheme.titleStyle.copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: widget.stock.isPositive 
                            ? AppTheme.successColor.withOpacity(0.1)
                            : AppTheme.errorColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '${widget.stock.change >= 0 ? '+' : ''}'
                        '${widget.stock.change.toStringAsFixed(2)} '
                        '(${widget.stock.changePercent.toStringAsFixed(2)}%)',
                        style: AppTheme.captionStyle.copyWith(
                          color: widget.stock.isPositive 
                              ? AppTheme.successColor
                              : AppTheme.errorColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              // Trend Icon
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: widget.stock.isPositive 
                      ? AppTheme.successColor.withOpacity(0.1)
                      : AppTheme.errorColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  widget.stock.isPositive 
                      ? Icons.trending_up_rounded
                      : Icons.trending_down_rounded,
                  color: widget.stock.isPositive 
                      ? AppTheme.successColor
                      : AppTheme.errorColor,
                  size: 20,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
