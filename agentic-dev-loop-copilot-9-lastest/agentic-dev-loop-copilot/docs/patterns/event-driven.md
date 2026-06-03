---
mode: ask
model: claude-haiku-4-5
description: Pattern hints for event-driven — loaded by implement when needed
---


# Pattern: Event-Driven

Hints for Kafka and Spring ApplicationEvent patterns.
Skip any section that conflicts with existing codebase style.

## Spring ApplicationEvent (internal)
```kotlin
// Event
data class OrderCreatedEvent(val orderId: UUID, val customerId: UUID)

// Publisher
@Service
class OrderService(private val publisher: ApplicationEventPublisher) {
    fun createOrder(...) {
        // ... persist ...
        publisher.publishEvent(OrderCreatedEvent(order.id, order.customerId))
    }
}

// Listener
@Component
class OrderCreatedListener {
    @EventListener
    fun handle(event: OrderCreatedEvent) { ... }

    @TransactionalEventListener(phase = AFTER_COMMIT)
    fun handleAfterCommit(event: OrderCreatedEvent) { ... }
}
```

## Kafka
```kotlin
// Producer
@Service
class OrderEventProducer(private val kafkaTemplate: KafkaTemplate<String, OrderEvent>) {
    fun publish(event: OrderEvent) =
        kafkaTemplate.send("order-events", event.orderId.toString(), event)
}

// Consumer
@Component
class OrderEventConsumer {
    @KafkaListener(topics = ["order-events"], groupId = "order-service")
    fun handle(event: OrderEvent, ack: Acknowledgment) {
        // process
        ack.acknowledge()
    }
}
```
