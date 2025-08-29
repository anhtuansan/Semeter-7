package org.test;

import org.example.Caculator;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.CsvFileSource;
import static org.junit.Assert.assertEquals;

public class TestCaculator {
    @ParameterizedTest
    @CsvFileSource(resources = "/DataAdd.csv", numLinesToSkip = 1 )
    void testDemoAdd(int a, int b, int result){
        Caculator caculator = new Caculator();
        assertEquals(caculator.add(a,b), result);
    }


    @ParameterizedTest
    @CsvFileSource(resources = "/DataSub.csv", numLinesToSkip = 1)
    void testDemoSub(int a, int b, int result){
        Caculator caculator = new Caculator();
        assertEquals(caculator.sub(a,b), result);
    }

    @ParameterizedTest
    @CsvFileSource(resources = "/DataMul.csv", numLinesToSkip = 1)
    void testDemoMul(int a, int b, int result){
        Caculator caculator = new Caculator();
        assertEquals(caculator.mul(a,b), result);
    }

    @ParameterizedTest
    @CsvFileSource(resources = "/DataDiv.csv", numLinesToSkip = 1)
    void testDemoDiv(int a, int b, int result){
        Caculator caculator = new Caculator();
        assertEquals(caculator.div(a,b), result);
    }
}
