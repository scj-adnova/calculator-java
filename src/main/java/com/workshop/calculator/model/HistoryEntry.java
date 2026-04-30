package com.workshop.calculator.model;

import java.time.LocalDateTime;

public class HistoryEntry {

    private final String expression;
    private final double result;
    private final LocalDateTime timestamp;

    public HistoryEntry(String expression, double result) {
        this.expression = expression;
        this.result = result;
        this.timestamp = LocalDateTime.now();
    }

    public String getExpression() { return expression; }
    public double getResult() { return result; }
    public LocalDateTime getTimestamp() { return timestamp; }
}
