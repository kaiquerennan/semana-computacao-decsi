export class Event {
  id: string;
  title: string;
  description: string;
  speaker: string;
  location: string;
  startTime: Date;
  endTime: Date;
  category: string; // palestra, workshop, minicurso, etc.
  maxParticipants?: number;
  createdAt: Date;
}
