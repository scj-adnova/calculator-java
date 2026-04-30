package com.workshop.calculator.controller;

import com.workshop.calculator.model.CalculateRequest;
import com.workshop.calculator.model.CalculateResponse;
import com.workshop.calculator.model.HistoryEntry;
import com.workshop.calculator.service.CalculatorService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api")
public class CalculatorController {

    private final CalculatorService calculatorService;

    public CalculatorController(CalculatorService calculatorService) {
        this.calculatorService = calculatorService;
    }

    @PostMapping("/calculate")
    public ResponseEntity<CalculateResponse> calculate(@RequestBody CalculateRequest request) {
        CalculateResponse response = calculatorService.calculate(request);
        return ResponseEntity.ok(response);
    }

    @GetMapping("/history")
    public ResponseEntity<List<HistoryEntry>> getHistory() {
        return ResponseEntity.ok(calculatorService.getHistory());
    }
}
