import 'package:flutter/material.dart';
import 'isolate_player.dart';

/// Basslane Pro 64 — low-end stereo-width & bass enhancement effect.
///
/// Port of the 64-bit double-precision "Basslane Pro 64" DSP module
/// (see `BasslanePro64.h`) into the Sautiflow/Sautiplay application.

class BasslaneScreen extends StatefulWidget {
  final IsolateAudioPlayer? player;
  const BasslaneScreen({super.key, this.player});

  @override
  State<BasslaneScreen> createState() => _BasslaneScreenState();
}

class _BasslaneScreenState extends State<BasslaneScreen> {
  IsolateAudioPlayer? get _player => widget.player;

  @override
  void setState(VoidCallback fn) {
    super.setState(fn);
    if (_player != null) {
      Future.microtask(_push);
    }
  }

  void _push() {
    _player?.setBasslane(
      enabled: _enabled,
      linearPhase: _linearPhase,
      subFilterEnabled: _subFilterEnabled,
      subFreqHz: _subFreqHz,
      subMode: _subMode,
      subSlope: _subSlope,
      subBoostAmount: _subBoostAmount,
      subPost: _subPost,
      filterType: _filterType,
      freqHz: _freqHz,
      lpSlope: _lpSlope,
      bpWidthMode: _bpWidthMode,
      monoMode: _monoMode,
      recAmount: _recAmount,
      recSpeedMs: _recSpeedMs,
      recDelayMs: _recDelayMs,
      harmSource: _harmSource,
      harmType: _harmType,
      harmAmount: _harmAmount,
      harmMidSide: _harmMidSide,
      harmDampen: _harmDampen,
      harmCompress: _harmCompress,
      harmLevel: _harmLevel,
      width: _width,
      dynMode: _dynMode,
      dynThreshDb: _dynThreshDb,
      dynReleaseMs: _dynReleaseMs,
      dynAmount: _dynAmount,
      bandGainDb: _bandGainDb,
      inputGainDb: _inputGainDb,
      outputGainDb: _outputGainDb,
      limiterEnabled: _limiterEnabled,
      limitThresholdDb: _limitThresholdDb,
      monitorMode: _monitorMode,
    );
  }

  bool _enabled = false;
  bool _linearPhase = false;
  bool _subFilterEnabled = false;
  double _subFreqHz = 60.0;
  int _subMode = 0; // 0 side, 1 stereo, 2 boost
  int _subSlope = 6;
  double _subBoostAmount = 0.0;
  bool _subPost = false;
  int _filterType = 0; // 0 LP, 1 BP
  double _freqHz = 100.0;
  int _lpSlope = 24;
  int _bpWidthMode = 1;
  int _monoMode = 0;
  double _recAmount = 0.5;
  double _recSpeedMs = 50.0;
  double _recDelayMs = 5.0;
  int _harmSource = 0;
  int _harmType = 2;
  double _harmAmount = 0.3;
  double _harmMidSide = 0.0;
  double _harmDampen = 0.3;
  double _harmCompress = 0.0;
  double _harmLevel = 0.3;
  double _width = 1.0;
  int _dynMode = 0;
  double _dynThreshDb = -12.0;
  double _dynReleaseMs = 100.0;
  double _dynAmount = 0.0;
  double _bandGainDb = 0.0;
  double _inputGainDb = 0.0;
  double _outputGainDb = 0.0;
  bool _limiterEnabled = true;
  double _limitThresholdDb = -1.0;
  int _monitorMode = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Basslane Pro 64'),
        centerTitle: false,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _headerCard(theme),
          const SizedBox(height: 12),
          if (_enabled) ...[
            _section('Sub Filter', [
              _switch('Linear phase', _linearPhase,
                  (v) => setState(() => _linearPhase = v)),
              _switch('Sub filter enabled', _subFilterEnabled,
                  (v) => setState(() => _subFilterEnabled = v)),
              _slider('Sub freq (Hz)', _subFreqHz, 20, 200,
                  (v) => setState(() => _subFreqHz = v)),
              _intSegmented('Sub mode', _subMode, ['Side', 'Stereo', 'Boost'],
                  (v) => setState(() => _subMode = v)),
              _intSegmented('Sub slope', _subSlope, ['6', '18'],
                  (v) => setState(() => _subSlope = v == 0 ? 6 : 18)),
              _slider('Sub boost', _subBoostAmount, 0, 1,
                  (v) => setState(() => _subBoostAmount = v)),
              _switch('Sub post', _subPost, (v) => setState(() => _subPost = v)),
            ]),
            _section('Crossover Filter', [
              _intSegmented('Filter type', _filterType, ['LP', 'BP'],
                  (v) => setState(() => _filterType = v)),
              _slider('Freq (Hz)', _freqHz, 30, 20000,
                  (v) => setState(() => _freqHz = v)),
              _intSegmented('LP slope', _lpSlope, ['6', '12', '18', '24', '36', '48'],
                  (v) {
                const slopes = [6, 12, 18, 24, 36, 48];
                setState(() => _lpSlope = slopes[v]);
              }),
              _intSegmented('BP width', _bpWidthMode, ['Narrow', 'Medium', 'Wide'],
                  (v) => setState(() => _bpWidthMode = v)),
            ]),
            _section('Mono Recovery', [
              _intSegmented('Mode', _monoMode, ['Off', 'Auto', 'Left', 'Right'],
                  (v) => setState(() => _monoMode = v)),
              _slider('Amount', _recAmount, 0, 1, (v) => setState(() => _recAmount = v)),
              _slider('Speed (ms)', _recSpeedMs, 5, 500,
                  (v) => setState(() => _recSpeedMs = v)),
              _slider('Delay (ms)', _recDelayMs, 0, 50,
                  (v) => setState(() => _recDelayMs = v)),
            ]),
            _section('Stereo Harmonics', [
              _intSegmented('Source', _harmSource, ['Mid', 'Side', 'Stereo'],
                  (v) => setState(() => _harmSource = v)),
              _intSegmented('Type', _harmType, ['1', '2', '3'],
                  (v) => setState(() => _harmType = v + 1)),
              _slider('Amount', _harmAmount, 0, 1, (v) => setState(() => _harmAmount = v)),
              _slider('Mid/Side', _harmMidSide, -1, 1,
                  (v) => setState(() => _harmMidSide = v)),
              _slider('Dampen', _harmDampen, 0, 1, (v) => setState(() => _harmDampen = v)),
              _slider('Compress', _harmCompress, 0, 1,
                  (v) => setState(() => _harmCompress = v)),
              _slider('Level', _harmLevel, 0, 1, (v) => setState(() => _harmLevel = v)),
            ]),
            _section('Width & Dynamics', [
              _slider('Width', _width, 0, 2, (v) => setState(() => _width = v)),
              _intSegmented('Dyn mode', _dynMode, ['Stereo', 'Side'],
                  (v) => setState(() => _dynMode = v)),
              _slider('Dyn thresh (dB)', _dynThreshDb, -60, 0,
                  (v) => setState(() => _dynThreshDb = v)),
              _slider('Dyn release (ms)', _dynReleaseMs, 10, 2000,
                  (v) => setState(() => _dynReleaseMs = v)),
              _slider('Dyn amount', _dynAmount, 0, 1,
                  (v) => setState(() => _dynAmount = v)),
            ]),
            _section('Gains & Limiter', [
              _slider('Band gain (dB)', _bandGainDb, -12, 12,
                  (v) => setState(() => _bandGainDb = v)),
              _slider('Input gain (dB)', _inputGainDb, -12, 12,
                  (v) => setState(() => _inputGainDb = v)),
              _slider('Output gain (dB)', _outputGainDb, -12, 12,
                  (v) => setState(() => _outputGainDb = v)),
              _switch('Limiter', _limiterEnabled,
                  (v) => setState(() => _limiterEnabled = v)),
              _slider('Limit thresh (dB)', _limitThresholdDb, -12, 0,
                  (v) => setState(() => _limitThresholdDb = v)),
            ]),
            _section('Monitor', [
              _intSegmented('Mode', _monitorMode,
                  ['Out', 'Pre', 'Delta', 'Mid', 'Side', 'Solo'],
                  (v) => setState(() => _monitorMode = v)),
            ]),
          ],
        ],
      ),
    );
  }

  Widget _headerCard(ThemeData theme) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Basslane Pro 64',
                      style: theme.textTheme.titleLarge
                          ?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text('Low-end stereo-width & bass enhancement (64-bit double)',
                      style: theme.textTheme.bodySmall),
                ],
              ),
            ),
            Switch(
              value: _enabled,
              onChanged: (v) => setState(() => _enabled = v),
            ),
          ],
        ),
      ),
    );
  }

  Widget _section(String title, List<Widget> children) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _switch(String label, bool value, ValueChanged<bool> onChanged) {
    return SwitchListTile(
      dense: true,
      title: Text(label),
      value: value,
      onChanged: onChanged,
    );
  }

  Widget _slider(String label, double value, double min, double max,
      ValueChanged<double> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontSize: 13)),
            Text(value.toStringAsFixed(2),
                style: const TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
        Slider(value: value.clamp(min, max), min: min, max: max, onChanged: onChanged),
      ],
    );
  }

  Widget _intSegmented(String label, int value, List<String> options,
      ValueChanged<int> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 13)),
        const SizedBox(height: 4),
        Wrap(
          spacing: 6,
          children: List.generate(options.length, (i) {
            final selected = i == value;
            return ChoiceChip(
              label: Text(options[i]),
              selected: selected,
              onSelected: (_) => onChanged(i),
            );
          }),
        ),
      ],
    );
  }
}
