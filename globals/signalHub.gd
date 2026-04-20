extends Node


signal on_customer_request(customer: Customer)


func emit_on_customer_request(customer: Customer) -> void:
	on_customer_request.emit(customer)
