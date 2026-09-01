import { prisma } from "@/lib/prisma";
import { Poste } from "@prisma/client";

export async function getTicketStats() {
  const today = new Date();
  today.setHours(0, 0, 0, 0);

  const totalToday = await prisma.ticket.count({
    where: { createdAt: { gte: today } },
  });

  const byPoste = await Promise.all(
    (["DOCTEUR1", "DOCTEUR2", "DOCTEUR3", "LABORATOIRE"] as Poste[]).map(async (poste) => ({
      poste,
      count: await prisma.ticket.count({
        where: { poste, createdAt: { gte: today } },
      }),
      enCours: await prisma.ticket.count({
        where: {
          poste,
          statut: "EN_COURS",
          createdAt: { gte: today },
        },
      }),
      termine: await prisma.ticket.count({
        where: {
          poste,
          statut: "TERMINE",
          createdAt: { gte: today },
        },
      }),
    }))
  );

  const enAttente = await prisma.ticket.count({
    where: {
      statut: "EN_ATTENTE",
      createdAt: { gte: today },
    },
  });

  const temps = await prisma.ticket.findMany({
    where: {
      statut: "TERMINE",
      createdAt: { gte: today },
      termineAt: { not: null },
    },
    select: { createdAt: true, termineAt: true },
  });

  const tempsmoyen =
    temps.length > 0
      ? temps.reduce((acc, t) => {
          const diff = t.termineAt!.getTime() - t.createdAt.getTime();
          return acc + diff;
        }, 0) / temps.length
      : 0;

  return {
    totalToday,
    byPoste,
    enAttente,
    tempsmoyen: Math.round(tempsmoyen / 1000 / 60), // en minutes
  };
}
