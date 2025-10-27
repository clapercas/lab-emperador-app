package com.emperador.ecommerce.customer;

import org.springframework.stereotype.Service;

import com.emperador.ecommerce.exception.CustomerNotFoundException;

import io.micrometer.common.util.StringUtils;
import lombok.RequiredArgsConstructor;
import static java.lang.String.format;

import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class CustomerService {

    private final CustomerRepository repository;
    private final CustomerMapper mapper;

    public String createCustomer(CustomerRequest request) {
        Customer customer = repository.save((Customer) mapper.toCustomer(request));
        return customer.getId();
    }

    public void updateCustomer(CustomerRequest request) {
        Customer customer = repository.findById(request.id())
                .orElseThrow(() -> new CustomerNotFoundException(
                        format("Cannot update customer:: No customer found with the provided ID:: %s", request.id())));
        mergeCustomer(customer, request);
        repository.save(customer);
    }

    private void mergeCustomer(Customer customer, CustomerRequest request) {
        if (StringUtils.isNotBlank(request.firstName())) {
            customer.setFirstName(request.firstName());
        }
        if (StringUtils.isNotBlank(request.lastName())) {
            customer.setLastName(request.lastName());
        }
        if (StringUtils.isNotBlank(request.email())) {
            customer.setEmail(request.email());
        }
        if (request.address() != null) {
            customer.setAddress(request.address());
        }
    }

    public List<CustomerResponse> findAllCustomers() {
        return repository.findAll()
                .stream()
                .map(mapper::fromCustomer)
                .collect(Collectors.toList());
    }

    public boolean existsById(String customerId) {
        if (StringUtils.isBlank(customerId)) {
            throw new CustomerNotFoundException("Customer ID cannot be null or empty");
        }
        return repository.findById(customerId)
                .isPresent();
    }

    public CustomerResponse findById(String customerId) {
        if (StringUtils.isBlank(customerId)) {
            throw new CustomerNotFoundException("Customer ID cannot be null or empty");
        }
        return repository.findById(customerId)
                .map(mapper::fromCustomer)
                .orElseThrow(() -> new CustomerNotFoundException(
                        format("No customer found with the provided ID:: %s", customerId)));
    }

    public void deleteCustumer(String customerId) {
        if (StringUtils.isBlank(customerId)) {
            throw new CustomerNotFoundException("Customer ID cannot be null or empty");
        }
        if (!repository.existsById(customerId)) {
            throw new CustomerNotFoundException(
                    format("Cannot delete customer:: No customer found with the provided ID:: %s", customerId));
        }
        repository.deleteById(customerId);
    }

}
