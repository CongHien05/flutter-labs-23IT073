import 'package:flutter/material.dart';

import '../services/weather.dart';

class CityScreen extends StatefulWidget {
  const CityScreen({super.key, required this.weather, required this.favorites});

  final WeatherModel weather;
  final List<City> favorites;

  @override
  State<CityScreen> createState() => _CityScreenState();
}

class _CityScreenState extends State<CityScreen> {
  final _controller = TextEditingController();
  List<City>? _results;
  String? _message;
  bool _loading = false;
  int _request = 0;

  Future<void> _submit() async {
    final query = _controller.text.trim();
    final request = ++_request;
    setState(() {
      _results = null;
      _message = query.length < 2 ? 'Nhập ít nhất 2 ký tự.' : null;
      _loading = _message == null;
    });
    if (!_loading) return;
    FocusScope.of(context).unfocus();
    try {
      final results = await widget.weather.searchCities(query);
      if (!mounted || request != _request) return;
      setState(() {
        _results = results;
        _loading = false;
      });
    } catch (_) {
      if (!mounted || request != _request) return;
      setState(() {
        _message = 'Chưa tìm được do lỗi kết nối. Hãy thử lại.';
        _loading = false;
      });
    }
  }

  void _clearResults() {
    _request++;
    if (_loading || _results != null || _message != null) {
      setState(() {
        _loading = false;
        _results = null;
        _message = null;
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final results = _results;
    final favorites = widget.favorites;

    return Scaffold(
      appBar: AppBar(title: const Text('Tìm thành phố')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                TextField(
                  controller: _controller,
                  textInputAction: TextInputAction.search,
                  onSubmitted: (_) => _submit(),
                  onChanged: (_) => _clearResults(),
                  decoration: const InputDecoration(
                    labelText: 'Tên thành phố',
                    hintText: 'Ví dụ: Hà Nội hoặc Hanoi',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.search),
                  ),
                ),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: _loading ? null : _submit,
                  child: const Text('Tìm kiếm'),
                ),
                const SizedBox(height: 18),
                if (_loading)
                  const LinearProgressIndicator(
                    semanticsLabel: 'Đang tìm thành phố',
                  ),
                if (_message != null)
                  Semantics(liveRegion: true, child: Text(_message!)),
                if (results != null && results.isEmpty)
                  Semantics(
                    liveRegion: true,
                    child: const Text(
                      'Không tìm thấy thành phố. Hãy kiểm tra tên hoặc thử cách viết khác.',
                    ),
                  ),
                if (results == null && !_loading && favorites.isNotEmpty) ...[
                  const Text(
                    'Thành phố yêu thích',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  ...favorites.map(_cityTile),
                ],
                if (results != null) ...results.map(_cityTile),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _cityTile(City city) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.place_outlined),
      title: Text(city.name),
      subtitle: city.region.isEmpty ? null : Text(city.region),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => Navigator.pop(context, city),
    );
  }
}
