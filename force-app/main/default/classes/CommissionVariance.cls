public with sharing class CommissionVariance {
    public class InputRow {
        @InvocableVariable(required=true) public Decimal premiumUsd;
        @InvocableVariable(required=true) public Decimal ratePercent;
        @InvocableVariable(required=true) public Decimal paidUsd;
    }

    @InvocableMethod(label='Broker Commission Reconciliation')
    public static List<String> evaluate(List<InputRow> rows) {
        List<String> decisions = new List<String>();
        if (rows == null) return decisions;
        for (InputRow row : rows) {
            decisions.add(decide(row));
        }
        return decisions;
    }

    public static String decide(InputRow r) {
        if (r == null) return 'Invalid input';
        if (r.premiumUsd == null || r.premiumUsd < 0 ||
            r.ratePercent == null || r.ratePercent < 0 || r.ratePercent > 100 ||
            r.paidUsd == null || r.paidUsd < 0) return 'Invalid input';
        Decimal expected = (r.premiumUsd * r.ratePercent / 100)
            .setScale(2, RoundingMode.HALF_UP);
        Decimal delta = r.paidUsd.setScale(2, RoundingMode.HALF_UP) - expected;
        if (delta == 0) return 'Matched';
        return delta < 0 ? 'Underpaid' : 'Overpaid';
    }
}
