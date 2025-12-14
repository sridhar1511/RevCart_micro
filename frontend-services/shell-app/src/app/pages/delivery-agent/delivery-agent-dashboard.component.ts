import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { Router } from '@angular/router';
import { DeliveryService } from '../../services/delivery.service';
import { OrderService } from '../../services/order.service';

@Component({
  selector: 'app-delivery-agent-dashboard',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './delivery-agent-dashboard.component.html',
  styleUrls: ['./delivery-agent-dashboard.component.scss']
})
export class DeliveryAgentDashboardComponent implements OnInit {
  agent: any = null;
  orders: any[] = [];
  filteredOrders: any[] = [];
  statusFilter = '';
  isLoading = true;

  constructor(
    private deliveryService: DeliveryService,
    private orderService: OrderService,
    private router: Router
  ) {}

  ngOnInit() {
    const agentData = localStorage.getItem('deliveryAgent');
    if (!agentData) {
      this.router.navigate(['/delivery-agent/login']);
      return;
    }

    this.agent = JSON.parse(agentData);
    this.loadOrders();
  }

  loadOrders() {
    this.isLoading = true;
    // Mock orders for demo
    setTimeout(() => {
      this.orders = [
        { id: 1, customerName: 'John Doe', address: '123 Main St', status: 'SHIPPED', total: 299 },
        { id: 2, customerName: 'Jane Smith', address: '456 Oak Ave', status: 'CONFIRMED', total: 450 }
      ];
      this.filterOrders();
      this.isLoading = false;
    }, 1000);
  }

  filterOrders() {
    if (this.statusFilter) {
      this.filteredOrders = this.orders.filter(o => o.status === this.statusFilter);
    } else {
      this.filteredOrders = this.orders;
    }
  }

  updateOrderStatus(orderId: number, newStatus: string) {
    const order = this.orders.find(o => o.id === orderId);
    if (order) {
      order.status = newStatus;
      this.filterOrders();
      alert('Order status updated to ' + newStatus);
    }
  }

  updateAgentStatus(newStatus: string) {
    this.agent.status = newStatus;
    localStorage.setItem('deliveryAgent', JSON.stringify(this.agent));
    alert('Status updated to ' + newStatus);
  }

  logout() {
    localStorage.removeItem('deliveryAgent');
    localStorage.removeItem('currentUser');
    localStorage.removeItem('token');
    this.router.navigate(['/home']);
    window.location.reload();
  }

  getStatusColor(status: string): string {
    switch (status) {
      case 'DELIVERED': return 'success';
      case 'SHIPPED': return 'warning';
      case 'CONFIRMED':
      case 'PROCESSING': return 'info';
      default: return 'secondary';
    }
  }
}
