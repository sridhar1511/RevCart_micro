import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { BehaviorSubject, Observable } from 'rxjs';
import { ApiConfigService } from './api-config.service';

export interface Address {
  id?: number;
  fullName: string;
  phone: string;
  line1: string;
  line2?: string;
  city: string;
  state: string;
  pincode: string;
  isDefault?: boolean;
}

@Injectable({
  providedIn: 'root'
})
export class AddressService {
  private apiUrl: string;
  private addressesSubject = new BehaviorSubject<Address[]>([]);
  public addresses$ = this.addressesSubject.asObservable();

  constructor(private http: HttpClient, private apiConfig: ApiConfigService) {
    this.apiUrl = this.apiConfig.getApiUrl('addresses');
    this.loadAddresses();
  }

  private getUserId(): number {
    const user = JSON.parse(localStorage.getItem('currentUser') || '{}');
    return user?.id || 1;
  }

  loadAddresses(): void {
    const userId = this.getUserId();
    const user = JSON.parse(localStorage.getItem('currentUser') || '{}');
    const role = user.role || 'USER';
    
    // Check new role-specific storage first
    let addresses = JSON.parse(localStorage.getItem(`addresses_${role}_${userId}`) || '[]');
    
    // If no addresses found and it's a regular user, check old storage format
    if (addresses.length === 0 && role === 'USER') {
      const oldAddresses = JSON.parse(localStorage.getItem(`addresses_${userId}`) || '[]');
      if (oldAddresses.length > 0) {
        // Migrate old addresses to new format
        localStorage.setItem(`addresses_${role}_${userId}`, JSON.stringify(oldAddresses));
        addresses = oldAddresses;
      }
    }
    
    this.addressesSubject.next(addresses);
  }

  saveAddress(address: Address): Observable<Address> {
    const userId = this.getUserId();
    const user = JSON.parse(localStorage.getItem('currentUser') || '{}');
    const role = user.role || 'USER';
    const storageKey = `addresses_${role}_${userId}`;
    const addresses = JSON.parse(localStorage.getItem(storageKey) || '[]');
    
    if (address.id) {
      const index = addresses.findIndex((a: Address) => a.id === address.id);
      if (index >= 0) addresses[index] = address;
    } else {
      address.id = Date.now();
      addresses.push(address);
    }
    
    localStorage.setItem(storageKey, JSON.stringify(addresses));
    this.addressesSubject.next(addresses);
    
    return new Observable(observer => {
      observer.next(address);
      observer.complete();
    });
  }

  deleteAddress(id: number): Observable<void> {
    const userId = this.getUserId();
    const user = JSON.parse(localStorage.getItem('currentUser') || '{}');
    const role = user.role || 'USER';
    const storageKey = `addresses_${role}_${userId}`;
    const addresses = JSON.parse(localStorage.getItem(storageKey) || '[]');
    const filtered = addresses.filter((a: Address) => a.id !== id);
    
    localStorage.setItem(storageKey, JSON.stringify(filtered));
    this.addressesSubject.next(filtered);
    
    return new Observable(observer => {
      observer.next();
      observer.complete();
    });
  }

  setDefaultAddress(id: number): Observable<void> {
    return this.http.put<void>(`${this.apiUrl}/${id}/default`, {});
  }

  getDefaultAddress(): Address | null {
    const addresses = this.addressesSubject.value;
    return addresses.find(addr => addr.isDefault) || addresses[0] || null;
  }
}