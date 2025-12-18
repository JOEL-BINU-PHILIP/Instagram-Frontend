export interface Profile {
  username: string;
  fullName: string;
  bio:  string | null;
  profilePictureUrl: string | null;
  privateAccount: boolean;
  followersCount: number | null;
  followingCount:  number | null;
  postsCount: number | null;
  createdAt: string | null;
}

export interface UpdateProfileRequest {
  fullName?: string;
  bio?: string;
  profilePictureUrl?: string;
  privateAccount?: boolean;
}