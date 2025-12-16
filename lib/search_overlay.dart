import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SearchOverlay extends StatefulWidget {
  final List<Map<String, dynamic>> labs;
  final Function(Widget page) onSelect;

  const SearchOverlay({super.key, required this.labs, required this.onSelect});

  @override
  State<SearchOverlay> createState() => _SearchOverlayState();
}

class _SearchOverlayState extends State<SearchOverlay> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlay;

  List<Map<String, dynamic>> _filtered = [];
  int _selectedIndex = -1;

  // ================= FILTER =================
  void _onChanged(String value) {
    _selectedIndex = -1;

    if (value.trim().isEmpty) {
      _removeOverlay();
      return;
    }

    _filtered = widget.labs
        .where(
          (lab) => lab['title'].toString().toLowerCase().contains(
            value.toLowerCase(),
          ),
        )
        .toList();

    _showOverlay();
  }

  // ================= KEYBOARD =================
  void _onKey(RawKeyEvent event) {
    if (_filtered.isEmpty) return;

    if (event.isKeyPressed(LogicalKeyboardKey.arrowDown)) {
      setState(() => _selectedIndex = (_selectedIndex + 1) % _filtered.length);
      _overlay?.markNeedsBuild();
    }

    if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
      setState(
        () => _selectedIndex =
            (_selectedIndex - 1 + _filtered.length) % _filtered.length,
      );
      _overlay?.markNeedsBuild();
    }

    if (event.isKeyPressed(LogicalKeyboardKey.enter) && _selectedIndex >= 0) {
      widget.onSelect(_filtered[_selectedIndex]['page']);
      _clear();
    }
  }

  // ================= OVERLAY =================
  void _showOverlay() {
    _removeOverlay();

    _overlay = OverlayEntry(
      builder: (context) {
        return Positioned(
          width: MediaQuery.of(context).size.width - 32,
          child: CompositedTransformFollower(
            link: _layerLink,
            showWhenUnlinked: false,
            offset: const Offset(0, 58),
            child: Material(
              color: Colors.transparent,
              child: Container(
                constraints: const BoxConstraints(maxHeight: 280),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 20,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  itemCount: _filtered.length,
                  itemBuilder: (context, index) {
                    final lab = _filtered[index];
                    final isSelected = index == _selectedIndex;

                    return InkWell(
                      onTap: () {
                        widget.onSelect(lab['page']);
                        _clear();
                      },
                      onHover: (hover) {
                        if (hover) {
                          _selectedIndex = index;
                          _overlay?.markNeedsBuild();
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        color: isSelected
                            ? Colors.indigo.withOpacity(0.08)
                            : Colors.transparent,
                        child: _highlightText(lab['title'], _controller.text),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        );
      },
    );

    Overlay.of(context).insert(_overlay!);
  }

  void _removeOverlay() {
    _overlay?.remove();
    _overlay = null;
  }

  void _clear() {
    _controller.clear();
    _filtered.clear();
    _selectedIndex = -1;
    _focusNode.unfocus();
    _removeOverlay();
    setState(() {});
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return RawKeyboardListener(
      focusNode: _focusNode,
      onKey: _onKey,
      child: CompositedTransformTarget(
        link: _layerLink,
        child: TextField(
          controller: _controller,
          onChanged: _onChanged,
          decoration: InputDecoration(
            hintText: 'Tìm lab (VD: lab 6, login, api...)',
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Colors.white.withOpacity(0.95),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ),
    );
  }

  // ================= HIGHLIGHT =================
  Widget _highlightText(String text, String keyword) {
    final lowerText = text.toLowerCase();
    final lowerKey = keyword.toLowerCase();

    if (!lowerText.contains(lowerKey)) {
      return Text(text, style: const TextStyle(fontSize: 15));
    }

    final start = lowerText.indexOf(lowerKey);
    final end = start + lowerKey.length;

    return RichText(
      text: TextSpan(
        style: const TextStyle(color: Colors.black, fontSize: 15),
        children: [
          TextSpan(text: text.substring(0, start)),
          TextSpan(
            text: text.substring(start, end),
            style: const TextStyle(
              color: Colors.indigo,
              fontWeight: FontWeight.bold,
            ),
          ),
          TextSpan(text: text.substring(end)),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _removeOverlay();
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }
}
