export interface User {
  id: string;
  username: string;
  email: string;
  fullName: string;
  accountType: AccountType;
  verified: boolean;
  privateAccount: boolean;
  roles: string[];
  canPost: boolean;
  canComment: boolean;
  canMessage: boolean;
  suspended: boolean;
  shadowBanned: boolean;
}

export enum AccountType {
  PERSONAL = 'PERSONAL',
  CREATOR = 'CREATOR',
  BUSINESS = 'BUSINESS'
}