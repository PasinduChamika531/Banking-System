package lk.jiat.app.web.security;

import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import jakarta.security.enterprise.AuthenticationException;
import jakarta.security.enterprise.AuthenticationStatus;
import jakarta.security.enterprise.authentication.mechanism.http.AuthenticationParameters;
import jakarta.security.enterprise.authentication.mechanism.http.AutoApplySession;
import jakarta.security.enterprise.authentication.mechanism.http.HttpAuthenticationMechanism;
import jakarta.security.enterprise.authentication.mechanism.http.HttpMessageContext;
import jakarta.security.enterprise.identitystore.CredentialValidationResult;
import jakarta.security.enterprise.identitystore.IdentityStore;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@AutoApplySession
@ApplicationScoped
public class AuthMechanism implements HttpAuthenticationMechanism {

    @Inject
    private IdentityStore identityStore;

    @Override
    public AuthenticationStatus validateRequest(HttpServletRequest request, HttpServletResponse response, HttpMessageContext context) throws AuthenticationException {

        AuthenticationParameters authParameters = context.getAuthParameters();
        if(authParameters.getCredential() != null) {
            CredentialValidationResult result = identityStore.validate(authParameters.getCredential());
            if(result.getStatus() == CredentialValidationResult.Status.VALID) {
                return context.notifyContainerAboutLogin(result);
            }else{
                return  AuthenticationStatus.SEND_FAILURE;
            }
        }

        if (context.isProtected()) {
            try {
                String path = request.getRequestURI();
                if (path.startsWith(request.getContextPath() + "/admin")) {
                    response.sendRedirect(request.getContextPath() + "/admin-login.jsp");
                } else {
                    response.sendRedirect(request.getContextPath() + "/customer-login.jsp");
                }
                return AuthenticationStatus.SEND_CONTINUE;
            } catch (IOException e) {
                context.responseUnauthorized();
                return AuthenticationStatus.SEND_FAILURE;
            }
        }


        return context.doNothing();
    }
}