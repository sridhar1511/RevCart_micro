import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { Router, RouterLink } from '@angular/router';
import { DeliveryService } from '../../services/delivery.service';
import { AuthService } from '../../services/auth.service';

@Component({
  selector: 'app-delivery-agent-login',
  standalone: true,
  imports: [CommonModule, FormsModule, RouterLink],
  templateUrl: './delivery-agent-login.component.html',
  styleUrls: ['./delivery-agent-login.component.scss']
})
export class DeliveryAgentLoginComponent {
  email = '';
  password = '';
  otp = '';
  isLoading = false;
  showPassword = false;
  showOtpForm = false;
  otpMessage = '';

  constructor(private deliveryService: DeliveryService, private router: Router, private authService: AuthService) {}

  togglePassword() {
    this.showPassword = !this.showPassword;
  }

  login() {
    if (!this.email || !this.password) {
      alert('Please fill in all fields');
      return;
    }

    this.isLoading = true;
    
    // Simulate delivery agent login
    setTimeout(() => {
      const agent = {
        id: Date.now(),
        email: this.email,
        name: this.email.split('@')[0],
        role: 'DELIVERY_AGENT'
      };
      
      localStorage.setItem('deliveryAgent', JSON.stringify(agent));
      localStorage.setItem('currentUser', JSON.stringify(agent));
      localStorage.setItem('token', 'delivery-token-123');
      
      // Update auth service state
      this.authService.setCurrentUser(agent, 'delivery-token-123');
      
      this.router.navigate(['/delivery-agent/dashboard']);
      this.isLoading = false;
    }, 1000);
  }

  verifyOtp() {
    if (!this.otp) {
      alert('Please enter OTP');
      return;
    }

    this.isLoading = true;
    this.deliveryService.verifyAgentOtp(this.email, this.otp).subscribe({
      next: (response) => {
        alert('Email verified successfully! Logging you in...');
        this.showOtpForm = false;
        this.otp = '';
        this.otpMessage = '';
        // Auto-login after verification
        this.loginAfterVerification();
      },
      error: (error) => {
        alert(error.error?.message || 'OTP verification failed');
        this.isLoading = false;
      }
    });
  }

  loginAfterVerification() {
    this.deliveryService.agentLogin(this.email, this.password).subscribe({
      next: (response) => {
        console.log('Agent login response:', response);
        const agent = {
          ...response.agent,
          role: 'DELIVERY_AGENT'
        };
        localStorage.setItem('deliveryAgent', JSON.stringify(agent));
        localStorage.setItem('currentUser', JSON.stringify(agent));
        this.router.navigate(['/delivery-agent/dashboard']);
        this.isLoading = false;
      },
      error: (error) => {
        console.error('Login error:', error);
        alert('Login failed after verification. Please try logging in again.');
        this.isLoading = false;
      }
    });
  }

  resendOtp() {
    this.isLoading = true;
    this.deliveryService.resendAgentOtp(this.email).subscribe({
      next: (response) => {
        alert('OTP resent to your email');
        this.isLoading = false;
      },
      error: (error) => {
        alert(error.error?.message || 'Failed to resend OTP');
        this.isLoading = false;
      }
    });
  }
}
