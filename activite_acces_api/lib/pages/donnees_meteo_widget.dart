import 'package:flutter/material.dart';

class DonneesMeteoWidget extends StatelessWidget {
  final Map<String, dynamic>? donneesMeteo;
  const DonneesMeteoWidget({super.key, this.donneesMeteo});

  String _fmtNum(num? v, {String suffix = ''}) {
    if (v == null) return '—';
    // show integer if whole, else one decimal
    final isInt = v % 1 == 0;
    final text = isInt ? v.toInt().toString() : v.toStringAsFixed(1);
    return suffix.isNotEmpty ? '$text$suffix' : text;
  }

  String _fmtTime(int? unixSeconds) {
    if (unixSeconds == null) return '—';
    final dt = DateTime.fromMillisecondsSinceEpoch(
      unixSeconds * 1000,
      isUtc: true,
    ).toLocal();
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  @override
  Widget build(BuildContext context) {
    final name = (donneesMeteo?['name'] as String?) ?? '—';
    final country = (donneesMeteo?['sys']?['country'] as String?) ?? '';

    final weather0 =
        (donneesMeteo?['weather'] is List &&
            (donneesMeteo?['weather'] as List).isNotEmpty)
        ? (donneesMeteo!['weather'][0] as Map<String, dynamic>?)
        : null;
    final description = (weather0?['description'] as String?) ?? '—';
    final iconCode = (weather0?['icon'] as String?) ?? '';
    final iconUrl = iconCode.isNotEmpty
        ? 'https://openweathermap.org/img/wn/$iconCode@2x.png'
        : null;

    final main = donneesMeteo?['main'] as Map<String, dynamic>?;
    final temp = (main?['temp'] as num?);
    final feels = (main?['feels_like'] as num?);
    final tMin = (main?['temp_min'] as num?);
    final tMax = (main?['temp_max'] as num?);
    final humidity = (main?['humidity'] as num?);
    final pressure = (main?['pressure'] as num?);

    final wind = donneesMeteo?['wind'] as Map<String, dynamic>?;
    final windSpeed = (wind?['speed'] as num?); // m/s

    final sys = donneesMeteo?['sys'] as Map<String, dynamic>?;
    final sunrise = (sys?['sunrise'] as int?);
    final sunset = (sys?['sunset'] as int?);

    return SingleChildScrollView(
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          country.isNotEmpty ? '$name, $country' : name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          description.isNotEmpty
                              ? description[0].toUpperCase() +
                                    description.substring(1)
                              : '—',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (iconUrl != null)
                    Image.network(
                      iconUrl,
                      width: 64,
                      height: 64,
                      fit: BoxFit.contain,
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Text(
                    _fmtNum(temp, suffix: '°C'),
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Ressenti ${_fmtNum(feels, suffix: '°C')}',
                    style: const TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 16,
                runSpacing: 8,
                children: [
                  _Chip(
                    label: 'Min',
                    value: _fmtNum(tMin, suffix: '°C'),
                  ),
                  _Chip(
                    label: 'Max',
                    value: _fmtNum(tMax, suffix: '°C'),
                  ),
                  _Chip(
                    label: 'Humidité',
                    value: _fmtNum(humidity, suffix: '%'),
                  ),
                  _Chip(
                    label: 'Pression',
                    value: _fmtNum(pressure, suffix: ' hPa'),
                  ),
                  _Chip(
                    label: 'Vent',
                    value: windSpeed == null
                        ? '—'
                        : '${_fmtNum(windSpeed)} m/s',
                  ),
                  _Chip(label: 'Lever', value: _fmtTime(sunrise)),
                  _Chip(label: 'Coucher', value: _fmtTime(sunset)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final String value;
  const _Chip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.blue.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('$label: ', style: const TextStyle(fontWeight: FontWeight.w600)),
          Text(value),
        ],
      ),
    );
  }
}
