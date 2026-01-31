package bank;

public abstract class Bank {
    private int accountNumber;
    double balance;
    public Bank(int accountNumber, double balance) {
        this.accountNumber = accountNumber;
        this.balance = balance;
    }
    public void deposit(double amount) {
        this.balance+=amount;
    }
    public void withdraw(double amount) {
        this.balance-=amount;
    }
    public double getBalance(){
        return this.balance;
    }
}
