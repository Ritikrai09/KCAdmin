import 'dart:math' as Math;

import 'package:get/get.dart';

class EmiCalculatorController extends GetxController {
  var interestType = 0.obs;

  var payments = <Map<String, dynamic>>[].obs;
  var yearlySchedule = <String, List<Map<String, dynamic>>>{}.obs;

  var totalAmountPayable = 0.0.obs;
  var totalInterestPayable = 0.0.obs;
  var totalMonthlyEmi = 0.0.obs;

  void changeType(int type) {
    interestType.value = type;
  }

  List<Map<String, dynamic>> calculateEMI(
      String principal, String rate, String tenure) {
    String error = '';
    totalAmountPayable.value = 0.0;
    totalInterestPayable.value = 0.0;
    totalMonthlyEmi.value = 0.0;

    List<Map<String, dynamic>> monthlySchedule = [];

    final principalNum = double.tryParse(principal) ?? 0.0;
    final rateNum = double.tryParse(rate) ?? 0.0;
    final tenureNum = double.tryParse(tenure) ?? 0.0;

    if (principalNum <= 0 || rateNum <= 0 || tenureNum <= 0) {
      error =
          'Please enter valid positive values for principal, rate, and tenure.';
      totalMonthlyEmi.value = 0;
      return monthlySchedule;
    }

    final today = DateTime(2025, 10, 27); // October 27, 2025
    final firstPaymentDate = DateTime(today.year, today.month + 1, 1);

    final monthlyRate = rateNum / 12 / 100;
    double fixedEMI = 0;
    double monthlyInterest = 0;

    if (interestType.value == 0) {
      monthlyInterest = principalNum * (rateNum / 100) / 12;
      final monthlyPrincipal = principalNum / tenureNum;
      fixedEMI = ((monthlyPrincipal + monthlyInterest) * 100).round() / 100;
    } else {
      final power = Math.pow(1 + monthlyRate, tenureNum);
      fixedEMI =
          ((principalNum * monthlyRate * power) / (power - 1) * 100).round() /
              100;
    }

    totalMonthlyEmi.value = fixedEMI;

    double remaining = principalNum;

    for (int i = 0; i < tenureNum; i++) {
      final paymentDate =
          DateTime(firstPaymentDate.year, firstPaymentDate.month + i, 1);
      final month = "${_monthName(paymentDate.month)}";
      final year = "${paymentDate.year}";

      double interest;
      if (interestType.value == 0) {
        interest = (monthlyInterest * 100).round() / 100;
      } else {
        interest = (remaining * monthlyRate * 100).round() / 100;
      }

      double principalPay;
      double scheduleAmt;

      if (i < tenureNum - 1) {
        principalPay = fixedEMI - interest;
        principalPay = (principalPay * 100).round() / 100;
        scheduleAmt = fixedEMI;
      } else {
        principalPay = remaining;
        scheduleAmt = interest + principalPay;
        scheduleAmt = (scheduleAmt * 100).round() / 100;
      }

      remaining -= principalPay;
      remaining = (remaining < 0) ? 0 : ((remaining * 100).round() / 100);

      final row = {
        'month': month,
        'year': year,
        'schedule': scheduleAmt,
        'interest': interest,
        'principal': principalPay,
        'balance': remaining
      };

      monthlySchedule.add(row);
    }

    for (var row in monthlySchedule) {
      final year = row['year'];

      // If the year key doesn't exist yet, initialize it as a list
      if (!yearlySchedule.containsKey(year)) {
        yearlySchedule[year] = [];
      }

      // Add row to the correct year
      yearlySchedule[year]!.add(row);
    }

    totalAmountPayable.value = (totalMonthlyEmi.value * tenureNum);
    totalAmountPayable.value = (totalAmountPayable * 100).round() / 100;

    totalInterestPayable.value = totalAmountPayable.value - principalNum;
    totalInterestPayable.value =
        (totalInterestPayable.value * 100).round() / 100;

    return monthlySchedule;
  }

  String _monthName(int month) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];
    return months[month - 1];
  }

  @override
  void onReady() {
    yearlySchedule.clear();
    payments.clear();
    totalAmountPayable.value = 0.0;
    totalInterestPayable.value = 0.0;
    totalMonthlyEmi.value = 0.0;
    super.onReady();
  }
}
