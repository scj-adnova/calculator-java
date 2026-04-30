package com.workshop.calculator.model;

public class CalculateResponse {

    private double result;
    private String expression;

    public CalculateResponse(double result, String expression) {
        this.result = result;
        this.expression = expression;
    }

    public double getResult() { return result; }
    public String getExpression() { return expression; }
}
