# Calculator – Spring Boot

A simple calculator REST API built with Spring Boot.

## Requirements

- Java 17+
- Maven 3.9+

## Start

```bash
mvn spring-boot:run
```

The API is available at `http://localhost:8080`.

## Endpoints

### POST /api/calculate

Calculate a result.

**Request body:**
```json
{
  "a": 10,
  "b": 2,
  "operation": "+"
}
```

**Supported operations:** `+`, `-`, `*`, `/`

**Response:**
```json
{
  "result": 12.0,
  "expression": "10.0 + 2.0 = 12.0"
}
```

### GET /api/history

Returns all previous calculations.

## Run tests

```bash
mvn test
```
