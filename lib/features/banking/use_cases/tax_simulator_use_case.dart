import 'dart:async';
import 'package:flutter/material.dart';

import '../../../api/routes/taxes_routes.dart';

class TaxSimulateResponse {
  final double value;
  final double prolabore;
  final double das;
  final double inss;
  final double irrf;
  final double totalTaxes;
  final double taxPercentage;
  final double netIncome;

  TaxSimulateResponse(
      {required this.value,
      required this.prolabore,
      required this.das,
      required this.inss,
      required this.irrf,
      required this.totalTaxes,
      required this.taxPercentage,
      required this.netIncome});

  factory TaxSimulateResponse.fromJson(Map<String, dynamic> json) {
    return TaxSimulateResponse(
      value: (json['value'] as num).toDouble(),
      prolabore: (json['prolabore'] as num).toDouble(),
      das: (json['das'] as num).toDouble(),
      inss: (json['inss'] as num).toDouble(),
      irrf: (json['irrf'] as num).toDouble(),
      totalTaxes: (json['totalTaxes'] as num).toDouble(),
      taxPercentage: (json['taxPercentage'] as num).toDouble(),
      netIncome: (json['netIncome'] as num).toDouble(),
    );
  }
}

abstract class TaxSimulatorUseCaseProtocol {
  Future<TaxSimulateResponse> execute({required double value, required String documentNumber});
}

class TaxSimulatorUseCase extends TaxSimulatorUseCaseProtocol {
  final TaxesRoutesProtocol routes;

  TaxSimulatorUseCase({required this.routes});

  @override
  Future<TaxSimulateResponse> execute({required double value, required String documentNumber}) async {
    final completer = Completer<Map<String, dynamic>>();

    await routes.simulateTax(
      value: value,
      documentNumber: documentNumber,
      success: (result) {
        if (result is Map<String, dynamic>) {
          completer.complete(result);
        } else {
          completer.completeError(Exception('Invalid response format'));
        }
      },
      failure: (error) {
        completer.completeError(Exception('Failed to simulate tax: $error'));
      },
    );

    final response = await completer.future.timeout(
      const Duration(seconds: 10),
      onTimeout: () => throw TimeoutException('Tax simulation timed out'),
    );
    return TaxSimulateResponse.fromJson(response);
  }
}
