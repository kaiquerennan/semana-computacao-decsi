export class CreateEventDto {
  title: string;
  description: string;
  speaker: string;
  location: string;
  startTime: string; // ISO 8601
  endTime: string;
  category: string;
  maxParticipants?: number;
}
