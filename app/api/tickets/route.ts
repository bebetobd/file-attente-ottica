import { NextRequest, NextResponse } from "next/server";
import { prisma } from "@/lib/prisma";
import { Poste, Statut } from "@prisma/client";
import { createTicketSchema } from "@/lib/validations";

// GET /api/tickets?poste=DOCTEUR1&statut=EN_ATTENTE
export async function GET(req: NextRequest) {
  try {
    const { searchParams } = new URL(req.url);
    const poste = searchParams.get("poste") as Poste | null;
    const statut = searchParams.get("statut") as Statut | null;

    const tickets = await prisma.ticket.findMany({
      where: {
        ...(poste ? { poste } : {}),
        ...(statut ? { statut } : {}),
      },
      orderBy: { createdAt: "asc" },
    });

    return NextResponse.json(tickets);
  } catch (error) {
    console.error("Erreur GET tickets:", error);
    return NextResponse.json({ error: "Erreur serveur" }, { status: 500 });
  }
}

// POST /api/tickets  { patientNom, poste }
export async function POST(req: NextRequest) {
  try {
    const body = await req.json();

    // Validation avec Zod
    const validatedData = createTicketSchema.parse(body);
    const { patientNom, poste } = validatedData;

    const startOfDay = new Date();
    startOfDay.setHours(0, 0, 0, 0);

    const countToday = await prisma.ticket.count({
      where: { createdAt: { gte: startOfDay } },
    });

    const ticket = await prisma.ticket.create({
      data: {
        patientNom,
        poste,
        numero: countToday + 1,
      },
    });

    return NextResponse.json(ticket, { status: 201 });
  } catch (error: any) {
    console.error("Erreur POST ticket:", error);

    if (error.name === "ZodError") {
      return NextResponse.json(
        { error: "Données invalides", details: error.errors },
        { status: 400 }
      );
    }

    return NextResponse.json({ error: "Erreur serveur" }, { status: 500 });
  }
}
