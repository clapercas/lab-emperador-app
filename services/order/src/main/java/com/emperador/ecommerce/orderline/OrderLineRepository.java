package com.emperador.ecommerce.orderline;

import java.util.Collection;

import org.springframework.data.jpa.repository.JpaRepository;

public interface OrderLineRepository extends JpaRepository<OrderLine, Integer> {

    Collection<OrderLine> findAllByOrderId(Integer orderId);

}
