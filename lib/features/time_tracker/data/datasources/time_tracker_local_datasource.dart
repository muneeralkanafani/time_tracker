import 'dart:convert';

import 'package:localstorage/localstorage.dart';

import '../models/time_entry_model.dart';

abstract class TimeTrackerLocalDatasource {
  Future<List<TimeEntryModel>> getTimeTrackers();

  Future<void> cacheTimeTrackers(List<TimeEntryModel> timeEntrys);

  Future<void> addTimeTracker(TimeEntryModel timeEntry);

  Future<void> updateTimeTracker(TimeEntryModel timeEntry);

  Future<void> deleteTimeTracker(String id);
}

class TimeTrackerLocalDatasourceImpl implements TimeTrackerLocalDatasource {
  final LocalStorage storage;
  final String storageKey;

  TimeTrackerLocalDatasourceImpl({
    required this.storage,
    this.storageKey = 'timeEntries',
  });

  Future<List<dynamic>> _rawList() async {
    final stored = storage.getItem(storageKey);
    if (stored == null) return [];
    final decoded = jsonDecode(stored) as List;
    return decoded.cast<dynamic>();
  }

  @override
  Future<List<TimeEntryModel>> getTimeTrackers() async {
    final raw = await _rawList();
    return raw
        .map(
          (e) => TimeEntryModel.fromJson(Map<String, dynamic>.from(e as Map)),
        )
        .toList();
  }

  Future<void> _write(List<TimeEntryModel> models) async {
    final encoded = jsonEncode(models.map((m) => m.toJson()).toList());
    storage.setItem(storageKey, encoded);
  }

  @override
  Future<void> cacheTimeTrackers(List<TimeEntryModel> timeEntry) => _write(timeEntry);

  @override
  Future<void> addTimeTracker(TimeEntryModel timeEntry) async {
    final current = await getTimeTrackers();
    current.add(timeEntry);
    await _write(current);
  }

  @override
  Future<void> updateTimeTracker(TimeEntryModel timeEntry) async {
    final current = await getTimeTrackers();
    final idx = current.indexWhere((e) => e.id == timeEntry.id);
    if (idx != -1) current[idx] = timeEntry;
    await _write(current);
  }

  @override
  Future<void> deleteTimeTracker(String id) async {
    final current = await getTimeTrackers();
    current.removeWhere((e) => e.id == id);
    await _write(current);
  }
}
