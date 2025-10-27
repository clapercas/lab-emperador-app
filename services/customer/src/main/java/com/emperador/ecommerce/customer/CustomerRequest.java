package com.emperador.ecommerce.customer;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotNull;

public record CustomerRequest(
    String id,
    @NotNull(message = "Customer first name is required")
    String firstName,
    @NotNull(message = "Customer lastname name is required")
    String lastName,
    @NotNull(message = "Customer email name is required")
    @Email(message = "Customer email is not a valid email address")
    String email,
    Address address
) {

}
