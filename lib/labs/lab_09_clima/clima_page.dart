import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'location.dart';
import 'networking.dart';
import 'weather_model.dart';

class ClimaPage extends StatefulWidget {
  const ClimaPage({super.key});

  @override
  State<ClimaPage> createState() => _ClimaPageState();
}

class _ClimaPageState extends State<ClimaPage> {
  /*
   * API KEY được truyền bằng:
   *
   * flutter run -d windows \
   * --dart-define=OPENWEATHER_API_KEY=YOUR_KEY
   *
   * Không commit API key thật lên GitHub.
   */
  late final Networking networking;

  @override
  void initState() {
    super.initState();

    final apiKey = dotenv.env['OPENWEATHER_API_KEY'];

    print('API KEY LOADED: ${apiKey != null && apiKey.isNotEmpty}');

    networking = Networking(apiKey ?? '');
  }

  final Location location = Location();

  final TextEditingController cityController = TextEditingController();

  WeatherModel? weather;

  String? errorMessage;

  bool isLoading = false;

  Future<WeatherModel> Function()? lastRequest;

  @override
  void dispose() {
    cityController.dispose();
    super.dispose();
  }

  // ============================================================
  // SEARCH CITY
  // ============================================================

  Future<void> searchCity() async {
    final city = cityController.text.trim();

    if (city.isEmpty) {
      _showError('Vui lòng nhập tên thành phố.');
      return;
    }

    FocusScope.of(context).unfocus();

    await _loadWeather(() => networking.getWeatherByCity(city));
  }

  // ============================================================
  // CURRENT LOCATION
  // ============================================================

  Future<void> searchCurrentLocation() async {
    FocusScope.of(context).unfocus();

    await _loadWeather(() async {
      final position = await location.getCurrentPosition();

      return networking.getWeatherByLocation(
        position.latitude,
        position.longitude,
      );
    });
  }

  // ============================================================
  // LOAD WEATHER
  // ============================================================

  Future<void> _loadWeather(Future<WeatherModel> Function() request) async {
    if (!networking.hasValidApiKey) {
      setState(() {
        errorMessage =
            'Chưa cấu hình OpenWeather API key.\n\n'
            'Hãy chạy app với --dart-define=OPENWEATHER_API_KEY=YOUR_KEY';
      });
      return;
    }

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    lastRequest = request;

    try {
      final result = await request();

      if (!mounted) return;

      setState(() {
        weather = result;
      });
    } catch (e) {
      if (!mounted) return;

      debugPrint('Weather error: $e');

      setState(() {
        errorMessage = _formatErrorMessage(e);
      });
    } finally {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  // ============================================================
  // REFRESH
  // ============================================================

  Future<void> refreshWeather() async {
    final request = lastRequest;

    if (request == null) {
      return;
    }

    await _loadWeather(request);
  }

  // ============================================================
  // ERROR
  // ============================================================

  String _formatErrorMessage(Object error) {
    final message = error.toString();

    if (message.contains('MISSING_API_KEY')) {
      return 'Chưa cấu hình API key.';
    }

    if (message.contains('INVALID_API_KEY')) {
      return 'API key không hợp lệ hoặc chưa được kích hoạt.\n\n'
          'Hãy kiểm tra API key trên OpenWeather.';
    }

    if (message.contains('CITY_NOT_FOUND')) {
      return 'Không tìm thấy thành phố này.\n'
          'Hãy thử nhập tên bằng tiếng Anh, ví dụ: Da Nang.';
    }

    if (message.contains('TOO_MANY_REQUESTS')) {
      return 'Bạn đã gửi quá nhiều request.\n'
          'Vui lòng thử lại sau.';
    }

    if (message.contains('NO_INTERNET')) {
      return 'Không có kết nối Internet.';
    }

    if (message.contains('NETWORK_ERROR')) {
      return 'Không thể kết nối đến máy chủ.';
    }

    if (message.contains('SERVER_ERROR')) {
      return 'Máy chủ thời tiết đang gặp sự cố.';
    }

    if (message.contains('LOCATION_SERVICE_DISABLED')) {
      return 'Dịch vụ vị trí đang bị tắt.\n'
          'Hãy bật Location trên thiết bị.';
    }

    if (message.contains('LOCATION_PERMISSION_DENIED')) {
      return 'Ứng dụng chưa được cấp quyền vị trí.';
    }

    if (message.contains('LOCATION_PERMISSION_DENIED_FOREVER')) {
      return 'Quyền vị trí đã bị từ chối vĩnh viễn.\n'
          'Hãy cấp quyền Location trong Settings.';
    }

    if (message.contains('INVALID_RESPONSE')) {
      return 'Máy chủ trả về dữ liệu không hợp lệ.';
    }

    return 'Đã xảy ra lỗi.\nVui lòng thử lại.';
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF071A21),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF071A21), Color(0xFF10343E), Color(0xFF155263)],
          ),
        ),
        child: SafeArea(
          child: RefreshIndicator(
            color: const Color(0xFF22D3EE),
            backgroundColor: const Color(0xFF16343D),
            onRefresh: refreshWeather,
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(child: _buildHeader()),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 10, 24, 24),
                    child: _buildSearch(),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
                    child: _buildContent(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ============================================================
  // HEADER
  // ============================================================

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 18, 16, 10),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
            ),
            child: const Icon(
              Icons.cloud_rounded,
              color: Color(0xFF22D3EE),
              size: 25,
            ),
          ),

          const SizedBox(width: 14),

          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'CLIMA',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 2,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Weather anywhere',
                  style: TextStyle(color: Colors.white54, fontSize: 12),
                ),
              ],
            ),
          ),

          IconButton(
            tooltip: 'Vị trí hiện tại',
            onPressed: isLoading ? null : searchCurrentLocation,
            style: IconButton.styleFrom(
              backgroundColor: Colors.white.withValues(alpha: 0.08),
              foregroundColor: const Color(0xFF22D3EE),
            ),
            icon: const Icon(Icons.my_location_rounded),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // SEARCH
  // ============================================================

  Widget _buildSearch() {
    return Container(
      height: 58,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: TextField(
        controller: cityController,
        enabled: !isLoading,
        textInputAction: TextInputAction.search,
        onSubmitted: (_) => searchCity(),
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: 'Nhập tên thành phố...',
          hintStyle: const TextStyle(color: Colors.white38, fontSize: 15),
          prefixIcon: const Icon(
            Icons.search_rounded,
            color: Color(0xFF22D3EE),
          ),
          suffixIcon: Padding(
            padding: const EdgeInsets.all(7),
            child: Material(
              color: const Color(0xFF22D3EE),
              borderRadius: BorderRadius.circular(13),
              child: InkWell(
                borderRadius: BorderRadius.circular(13),
                onTap: isLoading ? null : searchCity,
                child: const Icon(
                  Icons.arrow_forward_rounded,
                  color: Color(0xFF062029),
                ),
              ),
            ),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 18),
        ),
      ),
    );
  }

  // ============================================================
  // CONTENT
  // ============================================================

  Widget _buildContent() {
    if (isLoading) {
      return _buildLoading();
    }

    if (errorMessage != null) {
      return _buildError();
    }

    if (weather == null) {
      return _buildEmpty();
    }

    return _buildWeather(weather!);
  }

  // ============================================================
  // WEATHER
  // ============================================================

  Widget _buildWeather(WeatherModel data) {
    return Column(
      children: [
        _buildMainWeather(data),

        const SizedBox(height: 14),

        Row(
          children: [
            Expanded(
              child: _buildInfoCard(
                icon: Icons.water_drop_rounded,
                title: 'ĐỘ ẨM',
                value: '${data.humidity}%',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildInfoCard(
                icon: Icons.air_rounded,
                title: 'GIÓ',
                value: '${data.windSpeed.toStringAsFixed(1)} m/s',
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
              child: _buildInfoCard(
                icon: Icons.arrow_downward_rounded,
                title: 'THẤP NHẤT',
                value: '${data.minTemperature.toStringAsFixed(1)}°C',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildInfoCard(
                icon: Icons.arrow_upward_rounded,
                title: 'CAO NHẤT',
                value: '${data.maxTemperature.toStringAsFixed(1)}°C',
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        _buildFeelsLike(data),
      ],
    );
  }

  // ============================================================
  // MAIN WEATHER CARD
  // ============================================================

  Widget _buildMainWeather(WeatherModel data) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 25, 24, 28),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withValues(alpha: 0.13)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.14),
            blurRadius: 30,
            offset: const Offset(0, 15),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.location_on_rounded,
                color: Color(0xFF22D3EE),
                size: 19,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  data.country.isEmpty
                      ? data.cityName
                      : '${data.cityName}, ${data.country}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),

          Container(
            width: 105,
            height: 105,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF22D3EE).withValues(alpha: 0.10),
            ),
            child: Icon(
              _weatherIcon(data.conditionId),
              color: const Color(0xFF67E8F9),
              size: 58,
            ),
          ),

          const SizedBox(height: 16),

          Text(
            '${data.temperature.toStringAsFixed(0)}°',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 76,
              height: 0.95,
              fontWeight: FontWeight.w900,
              letterSpacing: -3,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            _capitalize(data.description),
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 17,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // INFO CARD
  // ============================================================

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 18),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.075),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        children: [
          Icon(icon, color: const Color(0xFF22D3EE), size: 25),

          const SizedBox(height: 9),

          Text(
            title,
            style: const TextStyle(
              color: Colors.white38,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            value,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // FEELS LIKE
  // ============================================================

  Widget _buildFeelsLike(WeatherModel data) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.055),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const Icon(Icons.thermostat_rounded, color: Color(0xFF22D3EE)),

          const SizedBox(width: 12),

          const Expanded(
            child: Text(
              'Cảm giác như',
              style: TextStyle(color: Colors.white60, fontSize: 14),
            ),
          ),

          Text(
            '${data.feelsLike.toStringAsFixed(1)}°C',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // LOADING
  // ============================================================

  Widget _buildLoading() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 75),
      child: const Column(
        children: [
          SizedBox(
            width: 38,
            height: 38,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              color: Color(0xFF22D3EE),
            ),
          ),

          SizedBox(height: 20),

          Text(
            'Đang lấy dữ liệu thời tiết...',
            style: TextStyle(color: Colors.white70, fontSize: 15),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // ERROR
  // ============================================================

  Widget _buildError() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: Colors.redAccent.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.redAccent.withValues(alpha: 0.18)),
      ),
      child: Column(
        children: [
          Container(
            width: 65,
            height: 65,
            decoration: BoxDecoration(
              color: Colors.redAccent.withValues(alpha: 0.10),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.cloud_off_rounded,
              color: Colors.redAccent,
              size: 32,
            ),
          ),

          const SizedBox(height: 18),

          const Text(
            'Không thể lấy dữ liệu',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            errorMessage ?? '',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white60,
              fontSize: 14,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 20),

          OutlinedButton.icon(
            onPressed: isLoading ? null : refreshWeather,
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF22D3EE),
              side: const BorderSide(color: Color(0xFF22D3EE)),
            ),
            icon: const Icon(Icons.refresh_rounded),
            label: const Text('Thử lại'),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // EMPTY
  // ============================================================

  Widget _buildEmpty() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 65),
      child: Column(
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.06),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.cloud_outlined,
              color: Colors.white24,
              size: 55,
            ),
          ),

          const SizedBox(height: 22),

          const Text(
            'Tìm kiếm thời tiết',
            style: TextStyle(
              color: Colors.white,
              fontSize: 21,
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Nhập tên thành phố hoặc sử dụng\n'
            'vị trí hiện tại của bạn.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white38, fontSize: 14, height: 1.5),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // WEATHER ICON
  // ============================================================

  IconData _weatherIcon(int conditionId) {
    if (conditionId >= 200 && conditionId < 300) {
      return Icons.thunderstorm_rounded;
    }

    if (conditionId >= 300 && conditionId < 400) {
      return Icons.grain_rounded;
    }

    if (conditionId >= 500 && conditionId < 600) {
      return Icons.water_drop_rounded;
    }

    if (conditionId >= 600 && conditionId < 700) {
      return Icons.ac_unit_rounded;
    }

    if (conditionId >= 700 && conditionId < 800) {
      return Icons.blur_on_rounded;
    }

    if (conditionId == 800) {
      return Icons.wb_sunny_rounded;
    }

    if (conditionId > 800) {
      return Icons.cloud_rounded;
    }

    return Icons.cloud_outlined;
  }

  String _capitalize(String value) {
    if (value.isEmpty) {
      return value;
    }

    return value[0].toUpperCase() + value.substring(1);
  }
}
