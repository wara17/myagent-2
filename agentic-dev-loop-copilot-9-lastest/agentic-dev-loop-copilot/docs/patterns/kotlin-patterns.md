---
mode: ask
model: claude-haiku-4-5
description: Pattern hints for kotlin-patterns — loaded by implement when needed
---


# Pattern: Kotlin Conventions

Hints for common Kotlin Spring Boot patterns.
Skip any section that conflicts with existing codebase style.

## DTOs
```kotlin
data class CreateOrderRequest(
    val customerId: UUID,
    val items: List<OrderItemRequest>
)
```

## Error Handling
```kotlin
sealed class OrderError {
    data class NotFound(val id: UUID) : OrderError()
    data class InvalidState(val current: OrderStatus) : OrderError()
}
// Return Result/Either — avoid throwing across layer boundaries
fun createOrder(request: CreateOrderRequest): Result<OrderResponse, OrderError>
```

## Null Safety
```kotlin
// Never !!
val order = orderRepository.findById(id)
    ?: return Err(OrderError.NotFound(id))
```

## Injection
```kotlin
// Constructor injection only — no @Autowired on fields
@Service
class OrderService(
    private val repository: OrderRepository,
    private val publisher: EventPublisher
)
```
