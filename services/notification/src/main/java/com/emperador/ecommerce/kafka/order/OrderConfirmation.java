package com.emperador.ecommerce.kafka.order;

import java.math.BigDecimal;
import java.util.List;

import com.emperador.ecommerce.kafka.payment.PaymentMethod;

public record OrderConfirmation(
        String orderReference,
        BigDecimal totalAmount,
        PaymentMethod paymentMethod,
        Customer customer,
        List<Product> products
) {

}
