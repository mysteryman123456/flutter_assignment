abstract class BankAccount {
  final double _accountNumber;
  final String _accountHolderName;
  double _balance;

  BankAccount(this._accountHolderName, this._accountNumber, this._balance);

  double withDraw({required double amount});
  void deposit({required double amount});

  double getAccountNumber() => _accountNumber;
  String getAccountHolderName() => _accountHolderName;
  double getBalance() => _balance;
  void setBalance(double amount) => _balance = amount;

  void displayAccountInfo() {
    print(
      "Account holder name is $_accountHolderName holding NPR.${_balance.toStringAsFixed(2)} on account $_accountNumber",
    );
  }
}
