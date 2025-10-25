package lk.jiat.app.web.security;

import jakarta.ejb.EJB;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.security.enterprise.credential.Credential;
import jakarta.security.enterprise.credential.UsernamePasswordCredential;
import jakarta.security.enterprise.identitystore.CredentialValidationResult;
import jakarta.security.enterprise.identitystore.IdentityStore;
import lk.jiat.app.core.entity.Customer;
import lk.jiat.app.core.remote.CustomerService;


import java.util.Set;

@ApplicationScoped
public class AppIdentityStore implements IdentityStore {

    @EJB
    private CustomerService userService;

    @Override
    public CredentialValidationResult validate(Credential credential) {
        if (credential instanceof UsernamePasswordCredential) {
            UsernamePasswordCredential upc = (UsernamePasswordCredential) credential;

            if(userService.validate(upc.getCaller(),upc.getPasswordAsString())){
                Customer user = userService.findByEmail(upc.getCaller());

                return new CredentialValidationResult(user.getEmail(), Set.of(user.getCustomerType().name()));
            }


        }

        return CredentialValidationResult.INVALID_RESULT;
    }
}
