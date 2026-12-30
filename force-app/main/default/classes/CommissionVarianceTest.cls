@IsTest
private class CommissionVarianceTest {
    private static CommissionVariance.InputRow makeRow(Decimal premiumUsd, Decimal ratePercent, Decimal paidUsd) {
        CommissionVariance.InputRow row = new CommissionVariance.InputRow();
        row.premiumUsd = premiumUsd;
        row.ratePercent = ratePercent;
        row.paidUsd = paidUsd;
        return row;
    }

    @IsTest static void boundaryCases() {
        System.assertEquals('Underpaid', CommissionVariance.decide(makeRow(40000, 12, 4500)));
        System.assertEquals('Matched', CommissionVariance.decide(makeRow(40000, 12, 4800)));
        System.assertEquals('Overpaid', CommissionVariance.decide(makeRow(40000, 12, 5000)));
        System.assertEquals('Matched', CommissionVariance.decide(makeRow(0.05, 10, 0.01)));
        System.assertEquals('Invalid input', CommissionVariance.decide(makeRow(0, 101, 1)));
        System.assertEquals('Invalid input', CommissionVariance.decide(null));
        System.assertEquals(0, CommissionVariance.evaluate(null).size());
    }

    @IsTest static void bulkOrder() {
        List<CommissionVariance.InputRow> batchRows = new List<CommissionVariance.InputRow>();
        for (Integer i = 0; i < 100; i++) {
            batchRows.add(makeRow(40000, 12, 4500));
            batchRows.add(makeRow(40000, 12, 4800));
        }
        Test.startTest();
        List<String> results = CommissionVariance.evaluate(batchRows);
        Test.stopTest();
        System.assertEquals(200, results.size());
        for (Integer i = 0; i < 200; i++) {
            String expected = Math.mod(i, 2) == 0 ? 'Underpaid' : 'Matched';
            System.assertEquals(expected, results[i]);
        }
    }
}
