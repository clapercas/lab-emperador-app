package com.emperador.ecommerce.kafka;

import java.math.BigDecimal;
import java.util.List;

import com.emperador.ecommerce.customer.CustomerResponse;
import com.emperador.ecommerce.order.PaymentMethod;
import com.emperador.ecommerce.product.PurchaseResponse;

public record OrderConfirmation(
    String orderReference,
    BigDecimal totalAmount,
    PaymentMethod paymentMethod,
    CustomerResponse customer,
    List<PurchaseResponse> products
) {

}
