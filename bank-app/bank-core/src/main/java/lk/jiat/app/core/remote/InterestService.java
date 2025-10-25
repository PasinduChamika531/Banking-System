package lk.jiat.app.core.remote;

import jakarta.ejb.Remote;
import java.time.LocalDate;
import lk.jiat.app.core.entity.DailyBalance;

import java.util.List;

@Remote
public interface InterestService {
    void saveDailyBalances();
    void applyDailyInterest();

    List<DailyBalance> getBalancesBetween(LocalDate from, LocalDate to);

    List<DailyBalance> getAllDailyBalances();
}
