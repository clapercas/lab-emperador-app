package com.emperador.ecommerce.payment;

import java.math.BigDecimal;

import com.emperador.ecommerce.customer.CustomerResponse;
import com.emperador.ecommerce.order.PaymentMethod;

public record PaymentRequest(
        BigDecimal amount,
        PaymentMethod paymentMethod,
        Integer orderId,
        String orderReference,
        CustomerResponse customer
) {
}
