package kg.inai.hackathon;

import kg.inai.hackathon.service.RateLimiterService;
import org.junit.jupiter.api.Test;

import java.time.Duration;
import java.time.Instant;
import java.time.temporal.ChronoUnit;

import static org.junit.jupiter.api.Assertions.*;

class RateLimiterServiceTest {

    @Test
    void blocksAfterMaxRequestsAndResetsAfterWindow() {
        RateLimiterService limiter = new RateLimiterService();
        Instant t0 = Instant.parse("2026-11-30T12:00:00Z");
        Duration window = Duration.ofMinutes(15);

        for (int i = 0; i < 5; i++) {
            assertTrue(limiter.tryAcquire("forgot:127.0.0.1", 5, window, t0.plusSeconds(i)));
        }
        // 6th request within window must be rejected
        assertFalse(limiter.tryAcquire("forgot:127.0.0.1", 5, window, t0.plusSeconds(10)));

        // Different key is independent
        assertTrue(limiter.tryAcquire("forgot:10.0.0.2", 5, window, t0.plusSeconds(10)));

        // After 15m + 1s, old entries expire
        assertTrue(limiter.tryAcquire("forgot:127.0.0.1", 5, window, t0.plus(15, ChronoUnit.MINUTES).plusSeconds(1)));
    }

    @Test
    void cleanupRemovesStaleKeysAndKeepsRecentlyUsedKeys() {
        RateLimiterService limiter = new RateLimiterService();
        Instant now = Instant.now();
        Duration window = Duration.ofMinutes(15);
        Instant old = now.minus(Duration.ofHours(1));
        assertTrue(limiter.tryAcquire("inactive", 1, window, old));
        assertTrue(limiter.tryAcquire("active", 1, window, now));
        assertEquals(2, limiter.getBucketCount());

        limiter.cleanupExpired(window);

        assertEquals(1, limiter.getBucketCount());
        assertFalse(limiter.tryAcquire("active", 1, window, now));
    }
}
