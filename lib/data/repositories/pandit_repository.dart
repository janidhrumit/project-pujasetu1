import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/errors/app_failure.dart';
import '../../core/errors/failure_type.dart';
import '../../core/errors/result.dart';
import '../../models/pandit.dart';
import '../../services/pandit_service.dart';

abstract class PanditRepository {
  Future<Result<List<Pandit>>> getPandits();
  Future<Result<Pandit>> getPanditById(String id);
  Future<Result<void>> updatePanditProfile(Pandit pandit);
  Future<Result<void>> createPandit(Pandit pandit);
}

class PanditRepositoryImpl implements PanditRepository {
  final PanditService _panditService;

  PanditRepositoryImpl([PanditService? service])
      : _panditService = service ?? PanditService();

  @override
  Future<Result<List<Pandit>>> getPandits() async {
    try {
      final pandits = await _panditService.fetchPandits();
      return Result.success(pandits);
    } catch (e) {
      return Result.failure(
        AppFailure(
          message: 'Failed to load Pandits list. Please try again.',
          type: FailureType.server,
          technicalDetails: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Result<Pandit>> getPanditById(String id) async {
    try {
      final pandits = await _panditService.fetchPandits();
      final pandit = pandits.firstWhere(
        (p) => p.id == id,
        orElse: () => throw AppFailure.notFound(
          message: 'Pandit profile not found for ID: $id',
        ),
      );
      return Result.success(pandit);
    } on AppFailure catch (af) {
      return Result.failure(af);
    } catch (e) {
      return Result.failure(
        AppFailure.notFound(
          message: 'Could not find requested Pandit profile.',
          details: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Result<void>> updatePanditProfile(Pandit pandit) async {
    try {
      await _panditService.updateFullPandit(pandit);
      return Result.success(null);
    } catch (e) {
      return Result.failure(
        AppFailure(
          message: 'Failed to update Pandit profile. Please try again.',
          type: FailureType.server,
          technicalDetails: e.toString(),
        ),
      );
    }
  }

  @override
  Future<Result<void>> createPandit(Pandit pandit) async {
    try {
      await _panditService.createPandit(pandit);
      return Result.success(null);
    } catch (e) {
      return Result.failure(
        AppFailure(
          message: 'Failed to create Pandit profile.',
          type: FailureType.server,
          technicalDetails: e.toString(),
        ),
      );
    }
  }
}

final panditRepositoryProvider = Provider<PanditRepository>((ref) {
  return PanditRepositoryImpl();
});
