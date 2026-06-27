export const auth = () => ({
  userId: "admin1",
  sessionClaims: {
    metadata: {
      role: "admin",
    },
  },
});

export const clerkClient = {
  users: {
    createUser: async (data: { username?: string; [key: string]: unknown }) => ({
      id: `${data.username || "user"}-${Date.now()}`,
    }),
    updateUser: async (id: string, _data?: Record<string, unknown>) => ({ id }),
    deleteUser: async () => undefined,
  },
};
