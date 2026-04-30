package com.workshop.calculator.service;

import com.workshop.calculator.model.CalculateRequest;
import com.workshop.calculator.model.CalculateResponse;
import com.workshop.calculator.model.HistoryEntry;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

@Service
public class CalculatorService {

    private final List<HistoryEntry> history = new ArrayList<>();

    public CalculateResponse calculate(CalculateRequest request) {
        double a = request.getA();
        double b = request.getB();
        String op = request.getOperation();

        double result;

        switch (op) {
            case "+":
                result = a + b;
                break;
            case "-":
                result = a - b;
                break;
            case "*":
                result = a * b;
                break;
            case "/":
                result = a / b;
                break;
            default:
                result = 0.0;
        }

        String expression = a + " " + op + " " + b + " = " + result;
        history.add(new HistoryEntry(expression, result));

        return new CalculateResponse(result, expression);
    }

    public List<HistoryEntry> getHistory() {
        return history;
    }
}
