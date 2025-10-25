package lk.jiat.app.core.exception;

public class CustomerLoginFailedException extends RuntimeException {
    public CustomerLoginFailedException(String message) {
        super(message);
    }
}
