package kg.inai.hackathon.service;

import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Service;

import java.time.Duration;
import java.time.Instant;
import java.util.ArrayDeque;
import java.util.Deque;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicBoolean;

/**
 * Simple sliding-window in-memory rate limiter for sensitive endpoints (TZ 14.1 #9).
 */
@Service
public class RateLimiterService {

    private final ConcurrentHashMap<String, Deque<Instant>> buckets = new ConcurrentHashMap<>();

    public boolean tryAcquire(String key, int maxRequests, Duration window) {
        return tryAcquire(key, maxRequests, window, Instant.now());
    }

    public boolean tryAcquire(String key, int maxRequests, Duration window, Instant now) {
        if (key == null || key.isBlank() || maxRequests <= 0) {
            return false;
        }
        Instant cutoff = now.minus(window);
        AtomicBoolean acquired = new AtomicBoolean();
        buckets.compute(key, (ignored, existing) -> {
            Deque<Instant> timestamps = existing == null ? new ArrayDeque<>() : existing;
            while (!timestamps.isEmpty() && timestamps.peekFirst().isBefore(cutoff)) {
                timestamps.removeFirst();
            }
            if (timestamps.size() < maxRequests) {
                timestamps.addLast(now);
                acquired.set(true);
            }
            return timestamps;
        });
        return acquired.get();
    }

    public void cleanupExpired(Duration maxAge) {
        Instant cutoff = Instant.now().minus(maxAge);
        for (String key : buckets.keySet()) {
            buckets.computeIfPresent(key, (ignored, timestamps) ->
                    timestamps.isEmpty() || timestamps.stream().allMatch(t -> t.isBefore(cutoff))
                            ? null : timestamps);
        }
    }

    @Scheduled(fixedDelayString = "PT15M")
    void cleanupInactiveBuckets() {
        // Both sensitive endpoints use a 15-minute sliding window.
        cleanupExpired(Duration.ofMinutes(15));
    }

    public int getBucketCount() {
        return buckets.size();
    }
}
