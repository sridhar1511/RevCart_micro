import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { RouterLink, Router } from '@angular/router';
import { AuthService } from '../../../services/auth.service';

@Component({
  selector: 'app-register',
  standalone: true,
  imports: [CommonModule, FormsModule, RouterLink],
  templateUrl: './register.component.html',
  styleUrls: ['./register.component.scss']
})
export class RegisterComponent {
  registerData = {
    firstName: '',
    lastName: '',
    email: '',
    phone: '',
    password: '',
    address: ''
  };
  confirmPassword = '';
  agreeTerms = false;
  showPassword = false;
  showConfirmPassword = false;
  isLoading = false;
  
  // OTP verification
  showOtpVerification = false;
  otp = '';
  otpLoading = false;

  constructor(
    private authService: AuthService,
    private router: Router
  ) {}

  togglePassword() {
    this.showPassword = !this.showPassword;
  }

  toggleConfirmPassword() {
    this.showConfirmPassword = !this.showConfirmPassword;
  }

  onRegister() {
    if (!this.registerData.firstName.trim() || !this.registerData.lastName.trim()) {
      alert('First name and last name are required');
      return;
    }
    if (this.registerData.password !== this.confirmPassword) {
      alert('Passwords do not match');
      return;
    }
    
    this.isLoading = true;
    
    // Save user to localStorage
    const users = JSON.parse(localStorage.getItem('registeredUsers') || '[]');
    const newUser = {
      id: Date.now(),
      email: this.registerData.email,
      password: this.registerData.password,
      name: `${this.registerData.firstName} ${this.registerData.lastName}`,
      role: 'USER'
    };
    
    users.push(newUser);
    localStorage.setItem('registeredUsers', JSON.stringify(users));
    
    setTimeout(() => {
      alert('Registration successful! You can now login with your credentials.');
      this.router.navigate(['/login']);
      this.isLoading = false;
    }, 1000);
  }

  verifyOtp() {
    if (!this.otp || this.otp.length !== 6) {
      alert('Please enter a valid 6-digit OTP');
      return;
    }

    this.otpLoading = true;
    this.authService.verifyOtp(this.registerData.email, this.otp).subscribe({
      next: (response) => {
        alert('Email verified successfully! You can now login.');
        this.router.navigate(['/login']);
        this.otpLoading = false;
      },
      error: (error) => {
        console.error('OTP verification error:', error);
        alert(error.error?.message || 'OTP verification failed');
        this.otpLoading = false;
      }
    });
  }

  resendOtp() {
    this.authService.sendOtp(this.registerData.email).subscribe({
      next: (response) => {
        alert('OTP sent to your email');
      },
      error: (error) => {
        console.error('Resend OTP error:', error);
        alert('Failed to resend OTP: ' + (error.error?.message || error.message));
      }
    });
  }
}
