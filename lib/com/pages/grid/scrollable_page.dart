import 'package:flutter/material.dart';
import 'package:flutter_application_1/com/pages/grid/grid_view_model.dart';

class ScrollablePage extends StatefulWidget {
  const ScrollablePage({super.key});

  @override
  State<ScrollablePage> createState() => _ScrollablePageState();
}

class _ScrollablePageState extends State<ScrollablePage> {
  final GridViewModel viewModel = GridViewModel();
  final ScrollController _controller = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scrollable Page with ViewModel')),
      body: Column(
        children: [
          // header that rebuilds on viewModel changes
          AnimatedBuilder(
            animation: viewModel,
            builder: (_, __) {
              final sel = viewModel.selectedIndex;
              final selText = (sel >= 0 && sel < viewModel.items.length)
                  ? viewModel.items[sel]
                  : 'none';
              return ListTile(
                title: Text('Selected: $selText'),
                subtitle: Text('Total items: ${viewModel.items.length}'),
              );
            },
          ),
          const Divider(height: 1),
          // scrollable content
          Expanded(
            child: AnimatedBuilder(
              animation: viewModel,
              builder: (_, __) {
                if (viewModel.items.isEmpty) {
                  return const Center(child: Text('No items'));
                }
                return ListView.builder(
                  controller: _controller,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: viewModel.items.length,
                  itemBuilder: (context, index) {
                    final item = viewModel.items[index];
                    final selected = index == viewModel.selectedIndex;
                    return ListTile(
                      title: Text(item),
                      selected: selected,
                      onTap: () => viewModel.select(index),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            heroTag: 'add',
            onPressed: () => viewModel.addItem(),
            tooltip: 'Add item',
            child: const Icon(Icons.add),
          ),
          const SizedBox(height: 8),
          FloatingActionButton(
            heroTag: 'top',
            onPressed: () => _controller.animateTo(
              0,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
            ),
            tooltip: 'Scroll to top',
            child: const Icon(Icons.arrow_upward),
          ),
          const SizedBox(height: 8),
          FloatingActionButton(
            heroTag: 'clear',
            onPressed: () => viewModel.clear(),
            tooltip: 'Clear',
            child: const Icon(Icons.delete),
          ),
        ],
      ),
    );
  }
}