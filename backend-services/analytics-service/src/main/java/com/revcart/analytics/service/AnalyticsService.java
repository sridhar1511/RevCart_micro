package com.revcart.analytics.service;

import com.revcart.analytics.entity.OrderAnalytics;
import com.revcart.analytics.repository.OrderAnalyticsRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;

@Service
@RequiredArgsConstructor
public class AnalyticsService {

    private final OrderAnalyticsRepository analyticsRepository;

    public OrderAnalytics recordOrder(OrderAnalytics analytics) {
        return analyticsRepository.save(analytics);
    }

    public List<OrderAnalytics> getOrdersByDateRange(LocalDateTime start, LocalDateTime end) {
        return analyticsRepository.findByOrderDateBetween(start, end);
    }

    public Map<String, Object> getSalesReport(LocalDateTime start, LocalDateTime end) {
        List<OrderAnalytics> orders = getOrdersByDateRange(start, end);
        
        // Exclude cancelled orders from revenue calculation
        List<OrderAnalytics> completedOrders = orders.stream()
                .filter(order -> !"CANCELLED".equals(order.getStatus()))
                .toList();
        
        BigDecimal totalSales = completedOrders.stream()
                .map(OrderAnalytics::getAmount)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
        
        return Map.of(
            "totalOrders", completedOrders.size(),
            "totalSales", totalSales,
            "averageOrderValue", completedOrders.isEmpty() ? BigDecimal.ZERO : totalSales.divide(BigDecimal.valueOf(completedOrders.size()), 2, BigDecimal.ROUND_HALF_UP)
        );
    }

    public List<OrderAnalytics> getUserOrders(Long userId) {
        return analyticsRepository.findByUserId(userId);
    }

    public Map<String, Object> getDashboardStats() {
        List<OrderAnalytics> allOrders = analyticsRepository.findAll();
        
        // Exclude cancelled orders from revenue calculation
        List<OrderAnalytics> completedOrders = allOrders.stream()
                .filter(order -> !"CANCELLED".equals(order.getStatus()))
                .toList();
        
        BigDecimal totalRevenue = completedOrders.stream()
                .map(OrderAnalytics::getAmount)
                .reduce(BigDecimal.ZERO, BigDecimal::add);
        
        return Map.of(
            "totalOrders", completedOrders.size(),
            "totalRevenue", totalRevenue,
            "totalUsers", 0, // Placeholder
            "totalProducts", 0 // Placeholder
        );
    }
}
