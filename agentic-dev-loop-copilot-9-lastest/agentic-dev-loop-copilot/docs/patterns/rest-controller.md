---
mode: ask
model: claude-haiku-4-5
description: Pattern hints for rest-controller — loaded by implement when needed
---


# Pattern: REST Controller

Hints for Spring Boot REST controllers.
Skip any section that conflicts with existing codebase style.

## Basic Structure
```kotlin
@RestController
@RequestMapping("/api/v1/orders")
class OrderController(private val orderService: OrderService) {

    @PostMapping
    fun create(@Valid @RequestBody request: CreateOrderRequest): ResponseEntity<OrderResponse> =
        orderService.createOrder(request)
            .fold(
                { order -> ResponseEntity.status(HttpStatus.CREATED).body(order) },
                { error -> throw error.toException() }
            )

    @GetMapping("/{id}")
    fun findById(@PathVariable id: UUID): ResponseEntity<OrderResponse> =
        orderService.findById(id)
            .fold(
                { order -> ResponseEntity.ok(order) },
                { error -> throw error.toException() }
            )
}
```

## Validation
```kotlin
data class CreateOrderRequest(
    @field:NotNull val customerId: UUID,
    @field:NotEmpty val items: List<OrderItemRequest>
)
```

## Error Response
```kotlin
@RestControllerAdvice
class GlobalExceptionHandler {
    @ExceptionHandler(OrderNotFoundException::class)
    fun handleNotFound(ex: OrderNotFoundException): ResponseEntity<ErrorResponse> =
        ResponseEntity.status(HttpStatus.NOT_FOUND)
            .body(ErrorResponse(code = "ORDER_NOT_FOUND", message = ex.message))
}
```
