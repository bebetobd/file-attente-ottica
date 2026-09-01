import { NextRequest, NextResponse } from "next/server";
import { prisma } from "@/lib/prisma";
import { updateTicketSchema } from "@/lib/validations";

// PATCH /api/tickets/:id  { statut: "EN_COURS" | "TERMINE" }
export async function PATCH(req: NextRequest, { params }: { params: { id: string } }) {
  try {
    const body = await req.json();

    // Validation avec Zod
    const validatedData = updateTicketSchema.parse(body);
    const { statut } = validatedData;

    // Vérifier que le ticket existe
    const existingTicket = await prisma.ticket.findUnique({
      where: { id: params.id },
    });

    if (!existingTicket) {
      return NextResponse.json({ error: "Ticket non trouvé" }, { status: 404 });
    }

    const data: any = { statut };
    if (statut === "EN_COURS") data.appeleAt = new Date();
    if (statut === "TERMINE") data.termineAt = new Date();

    const ticket = await prisma.ticket.update({
      where: { id: params.id },
      data,
    });

    return NextResponse.json(ticket);
  } catch (error: any) {
    console.error("Erreur PATCH ticket:", error);

    if (error.name === "ZodError") {
      return NextResponse.json(
        { error: "Données invalides", details: error.errors },
        { status: 400 }
      );
    }

    return NextResponse.json({ error: "Erreur serveur" }, { status: 500 });
  }
}

// DELETE /api/tickets/:id
export async function DELETE(req: NextRequest, { params }: { params: { id: string } }) {
  try {
    const ticket = await prisma.ticket.delete({
      where: { id: params.id },
    });

    return NextResponse.json({ success: true, ticket });
  } catch (error: any) {
    console.error("Erreur DELETE ticket:", error);

    if (error.code === "P2025") {
      return NextResponse.json({ error: "Ticket non trouvé" }, { status: 404 });
    }

    return NextResponse.json({ error: "Erreur serveur" }, { status: 500 });
  }
}
