// 1. Create an abstract base class BankAccount that includes:
// • Private fields for account number, account holder name, and balance
// • Abstract methods for withdraw() and deposit()
// • A method to display account information
// • Proper encapsulation with getters/setters
// 2. Implement three types of accounts that inherit from BankAccount:
// SavingsAccount:
// • Minimum balance requirement of $500
// • 2% interest calculation method
// • Withdrawal limit of 3 transactions per month
// CheckingAccount:
// • No minimum balance
// • $35 overdraft fee if balance goes below $0
// • No withdrawal limits
// PremiumAccount:
// • Minimum balance of $10,000
// • 5% interest calculation
// • Unlimited free withdrawals
// 3. Create an interface/abstract class InterestBearing for accounts that earn interest
// 4. Implement a Bank class that can:
// • Create new accounts
// • Find accounts by account number
// • Transfer money between accounts
// • Generate reports of all accounts

import 'package:assignment/first/bank_account.dart';

class SavingAccounts extends BankAccount implements InterestBearing {
  double minBalance = 500;
  double interestRate = 2; // 2%
  int withdrawLimit = 3;

  SavingAccounts(super.name, super.number, super.balance);

  @override
  void deposit({required double amount}) {
    setBalance(getBalance() + amount);
    print("Deposited ${amount.toStringAsFixed(2)} successfully.");
  }

  @override
  double withDraw({required double amount}) {
    if (withdrawLimit <= 0) {
      print("You have reached the monthly withdrawal limit.");
      return 0;
    }
    if (getBalance() - amount < minBalance) {
      print("Cannot withdraw. Minimum balance of 500 required.");
      return 0;
    }
    setBalance(getBalance() - amount);
    withdrawLimit--;
    print("Withdrawed ${amount.toStringAsFixed(2)} successfully.");
    return amount;
  }

  @override
  double giveInterest() {
    double interest = getBalance() * (interestRate / 100);
    setBalance(getBalance() + interest);
    return interest;
  }
}

class CheckingsAccount extends BankAccount {
  double overDraftFee = 35;

  CheckingsAccount(super.name, super.number, super.balance);

  @override
  void deposit({required double amount}) {
    setBalance(getBalance() + amount);
    print("Deposited ${amount.toStringAsFixed(2)} successfully.");
  }

  @override
  double withDraw({required double amount}) {
    setBalance(getBalance() - amount);
    if (getBalance() < 0) {
      print("Overdraft! Charged 35 fee.");
      setBalance(getBalance() - overDraftFee);
    } else {
      print("Withdrawed ${amount.toStringAsFixed(2)} successfully.");
    }
    return amount;
  }
}

class PremiumAccount extends BankAccount implements InterestBearing {
  double minBalance = 10000;
  double interestRate = 5; // 5%

  PremiumAccount(super.name, super.number, super.balance);

  @override
  void deposit({required double amount}) {
    setBalance(getBalance() + amount);
    print("Deposited ${amount.toStringAsFixed(2)} successfully.");
  }

  @override
  double withDraw({required double amount}) {
    if (getBalance() - amount < minBalance) {
      print("Cannot withdraw. Must maintain 10,000 minimum balance.");
      return 0;
    }
    setBalance(getBalance() - amount);
    print("${amount.toStringAsFixed(2)} successfully.");
    return amount;
  }

  @override
  double giveInterest() {
    double interest = getBalance() * (interestRate / 100);
    setBalance(getBalance() + interest);
    return interest;
  }
}

class Bank {
  List accounts = [];

  void createAccount(account) {
    accounts.add(account);
    print("Account created for ${account.getAccountHolderName()}");
  }

  findAccount(double number) {
    for (var acc in accounts) {
      if (acc.getAccountNumber() == number) return acc;
    }
    print("Account not found!");
    return null;
  }

  void transfer(double from, double to, double amount) {
    var sender = findAccount(from);
    var receiver = findAccount(to);

    if (sender == null || receiver == null) {
      print("Invalid account(s).");
      return;
    }

    double withdrawn = sender.withDraw(amount: amount);
    if (withdrawn > 0) {
      receiver.deposit(amount: amount);
      print("Transferred ${amount.toStringAsFixed(2)} from $from to $to");
    }
  }

  void generateReport() {
    for (var acc in accounts) {
      acc.displayAccountInfo();
    }
  }
}

interface class InterestBearing {
  double giveInterest() => 0;
}

void main() {
  var bank = Bank();

  var acc1 = SavingAccounts("Nischal", 1, 1000);
  var acc2 = CheckingsAccount("Kibo", 2, 500);
  var acc3 = PremiumAccount("Nig", 3, 15000);

  bank.createAccount(acc1);
  bank.createAccount(acc2);
  bank.createAccount(acc3);

  acc1.deposit(amount: 1000);
  acc1.withDraw(amount: 300);
  print("Interest added ${acc1.giveInterest().toStringAsFixed(2)}");

  acc2.deposit(amount: 1200);
  acc2.withDraw(amount: 100);

  print("Interest added ${acc3.giveInterest().toStringAsFixed(2)}");

  bank.transfer(1001, 1003, 200);
  bank.generateReport();
}
