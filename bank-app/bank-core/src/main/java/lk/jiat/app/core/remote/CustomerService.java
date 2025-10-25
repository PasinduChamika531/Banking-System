package lk.jiat.app.core.remote;

import jakarta.ejb.Remote;
import lk.jiat.app.core.entity.Customer;

import java.util.List;

@Remote
public interface CustomerService {

    Customer register(Customer customer);

    Customer login(String email, String password);

    Customer findByEmail(String email);

    Customer findById(Long id);

    List<Customer> getAllCustomers();

    List<Customer> searchCustomers(String query);

    boolean validate(String email, String password);

    long getCustomerCount();


}
