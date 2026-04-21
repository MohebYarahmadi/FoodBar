extends Node


signal on_customer_request(customer: Customer)
signal on_coock_completed


func emit_on_customer_request(customer: Customer) -> void:
	on_customer_request.emit(customer)


func emit_on_coock_completed() -> void:
	on_coock_completed.emit()
