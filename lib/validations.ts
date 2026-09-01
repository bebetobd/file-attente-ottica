import { z } from "zod";
import { Poste, Statut, Role } from "@prisma/client";

export const createTicketSchema = z.object({
  patientNom: z.string().min(2, "Nom minimum 2 caractères").max(100),
  poste: z.enum(["DOCTEUR1", "DOCTEUR2", "DOCTEUR3", "LABORATOIRE"]),
});

export const updateTicketSchema = z.object({
  statut: z.enum(["EN_ATTENTE", "EN_COURS", "TERMINE"]),
});

export type CreateTicketInput = z.infer<typeof createTicketSchema>;
export type UpdateTicketInput = z.infer<typeof updateTicketSchema>;
