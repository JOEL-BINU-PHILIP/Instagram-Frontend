export interface LoginRequest {
  username: string;
  password: string;
}

export interface RegisterRequest {
  username: string;
  email: string;
  password: string;
  fullName:  string;
  accountType?:  string;
}

export interface AuthResponse {
  message: string;
  username:  string;
  accountType: string;
  verified: boolean;
  roles: string[];
  accessToken: string;
  refreshToken: string;
  expiresIn: number;
}