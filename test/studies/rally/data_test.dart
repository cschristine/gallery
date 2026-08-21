// Copyright 2019 The Flutter team. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:flutter_test/flutter_test.dart';
import 'package:gallery/studies/rally/data.dart';

void main() {
  const accounts = [
    AccountData(name: 'Checking', primaryAmount: 2000, accountNumber: '1234'),
    AccountData(name: 'Home Savings', primaryAmount: 500.5, accountNumber: '5'),
  ];

  const bills = [
    BillData(name: 'Rent', primaryAmount: 800, dueDate: 'Feb 9'),
    BillData(name: 'Water', primaryAmount: 100.25, dueDate: 'Feb 12'),
    BillData(
      name: 'Internet',
      primaryAmount: 50,
      dueDate: 'Feb 13',
      isPaid: true,
    ),
  ];

  const budgets = [
    BudgetData(name: 'Coffee', primaryAmount: 70, amountUsed: 45.5),
    BudgetData(name: 'Groceries', primaryAmount: 170, amountUsed: 16),
  ];

  test('sumOf sums an empty list to zero', () {
    expect(sumOf<int>([], (value) => value.toDouble()), 0);
  });

  test('sumOf applies the given accessor', () {
    expect(sumOf<int>([1, 2, 3], (value) => value * 2.0), 12);
  });

  test('sumAccountDataPrimaryAmount sums the account balances', () {
    expect(sumAccountDataPrimaryAmount(accounts), 2500.5);
    expect(sumAccountDataPrimaryAmount(const []), 0);
  });

  test('sumBillDataPrimaryAmount sums every bill', () {
    expect(sumBillDataPrimaryAmount(bills), 950.25);
  });

  test('sumBillDataPaidAmount only sums the paid bills', () {
    expect(sumBillDataPaidAmount(bills), 50);
    expect(sumBillDataPaidAmount(const []), 0);
  });

  test('sumBudgetDataPrimaryAmount sums the budget caps', () {
    expect(sumBudgetDataPrimaryAmount(budgets), 240);
  });

  test('sumBudgetDataAmountUsed sums the consumed budget', () {
    expect(sumBudgetDataAmountUsed(budgets), 61.5);
  });

  test('bills default to unpaid', () {
    expect(bills.first.isPaid, false);
  });

  test('alert data is optional', () {
    final alert = AlertData();

    expect(alert.message, isNull);
    expect(alert.iconData, isNull);
  });
}
