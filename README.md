# Broker Commission Reconciliation

Standalone Salesforce Flow action for a portfolio example. All rules and amounts are illustrative. This sample contains the decision logic only. The wider architecture in the portfolio is a design proposal.

Pass a percentage from 0 through 100 and nonnegative USD amounts. Both expected and paid amounts round half up to cents. Use the result in a Flow Decision. Handle chargebacks separately.

## Test in a development org

Use a new scratch org or sandbox with a Salesforce CLI alias named demo. Run from this directory.

```sh
sf project deploy start --source-dir force-app --target-org demo --test-level RunSpecifiedTests --tests CommissionVarianceTest
sf apex run test --class-names CommissionVarianceTest --target-org demo --result-format human --wait 10
```

In Flow Builder add an Apex action named **Broker Commission Reconciliation**. Supply premiumUsd, ratePercent, paidUsd. The method returns one decision per input in order. It reads no records and performs no DML. Treat invalid inputs as exceptions for review.

## Sample inputs and expected outputs

- 40000, 12, 4500 → Underpaid
- 40000, 12, 4800 → Matched
- 40000, 12, 5000 → Overpaid
- 0.05, 10, 0.01 → Matched
- 0, 101, 1 → Invalid input

Both Apex tests passed in Salesforce Developer Edition on 30 December 2026. The tests cover boundary conditions and the output order of a mixed batch of 200 inputs.

Add Commission Check to a Lightning App Page with Lightning App Builder. It runs the USD example locally and does not update records.
