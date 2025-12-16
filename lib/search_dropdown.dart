import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SearchDropdown extends StatefulWidget {
  final List<Map<String, dynamic>> labs;
  final Function(Widget page) onSelect;

  const SearchDropdown({super.key, required this.labs, required this.onSelect});

  @override
  State<SearchDropdown> createState() => _SearchDropdownState();
}

class _SearchDropdownState extends State<SearchDropdown> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  List<Map<String, dynamic>> _filtered = [];
  int _selectedIndex = -1;

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    setState(() {
      _selectedIndex = -1;
      _filtered = value.trim().isEmpty
          ? []
          : widget.labs
                .where(
                  (lab) => lab['title'].toString().toLowerCase().contains(
                    value.toLowerCase(),
                  ),
                )
                .toList();
    });
  }

  void _onKey(RawKeyEvent event) {
    if (_filtered.isEmpty) return;

    if (event is RawKeyDownEvent) {
      if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
        setState(() {
          _selectedIndex = (_selectedIndex + 1) % _filtered.length;
        });
      }

      if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
        setState(() {
          _selectedIndex =
              (_selectedIndex - 1 + _filtered.length) % _filtered.length;
        });
      }

      if (event.logicalKey == LogicalKeyboardKey.enter && _selectedIndex >= 0) {
        widget.onSelect(_filtered[_selectedIndex]['page']);
        _clear();
      }

      if (event.logicalKey == LogicalKeyboardKey.escape) {
        _clear();
      }
    }
  }

  void _clear() {
    setState(() {
      _controller.clear();
      _filtered.clear();
      _selectedIndex = -1;
    });
    _focusNode.unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      autofocus: true,
      onKeyEvent: (node, event) {
        if (_filtered.isEmpty) return KeyEventResult.ignored;

        if (event is KeyDownEvent) {
          if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
            setState(() {
              _selectedIndex = (_selectedIndex + 1) % _filtered.length;
            });
            return KeyEventResult.handled;
          }

          if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
            setState(() {
              _selectedIndex =
                  (_selectedIndex - 1 + _filtered.length) % _filtered.length;
            });
            return KeyEventResult.handled;
          }

          if (event.logicalKey == LogicalKeyboardKey.enter &&
              _selectedIndex >= 0) {
            widget.onSelect(_filtered[_selectedIndex]['page']);
            _clear();
            return KeyEventResult.handled;
          }

          if (event.logicalKey == LogicalKeyboardKey.escape) {
            _clear();
            return KeyEventResult.handled;
          }
        }

        return KeyEventResult.ignored;
      },
      child: Column(
        children: [
          // ===== INPUT =====
          TextField(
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

          // ===== DROPDOWN =====
          if (_filtered.isNotEmpty)
            Container(
              margin: const EdgeInsets.only(top: 8),
              constraints: const BoxConstraints(maxHeight: 260),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: const [
                  BoxShadow(color: Colors.black26, blurRadius: 14),
                ],
              ),
              child: ListView.builder(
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
                        setState(() => _selectedIndex = index);
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      color: isSelected
                          ? Colors.indigo.withOpacity(0.12)
                          : Colors.transparent,
                      child: _highlightText(lab['title'], _controller.text),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  /// ===== Highlight matched text =====
  Widget _highlightText(String text, String keyword) {
    final lowerText = text.toLowerCase();
    final lowerKey = keyword.toLowerCase();

    if (!lowerText.contains(lowerKey)) {
      return Text(text);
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
}
