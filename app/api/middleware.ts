import { getServerSession } from "next-auth/next";
import { NextRequest, NextResponse } from "next/server";
import { authOptions } from "@/lib/auth";
import { Role } from "@prisma/client";

export async function withAuth(
  req: NextRequest,
  requiredRoles?: Role[]
): Promise<{ valid: boolean; error?: NextResponse }> {
  const session = await getServerSession(authOptions);

  if (!session || !session.user) {
    return {
      valid: false,
      error: NextResponse.json({ error: "Non authentifié" }, { status: 401 }),
    };
  }

  if (requiredRoles && !requiredRoles.includes((session.user as any).role)) {
    return {
      valid: false,
      error: NextResponse.json(
        { error: "Accès refusé - rôle insuffisant" },
        { status: 403 }
      ),
    };
  }

  return { valid: true };
}
