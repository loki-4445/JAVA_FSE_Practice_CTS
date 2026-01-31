package com.lorryload.lorryload_backend.service.impl;

import com.lorryload.lorryload_backend.dto.AuthResponse;
import com.lorryload.lorryload_backend.dto.LoginRequest;
import com.lorryload.lorryload_backend.dto.RegisterRequest;

public interface AuthService {
    AuthResponse register(RegisterRequest request);
    AuthResponse login(LoginRequest request);
}
