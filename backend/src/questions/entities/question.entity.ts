export class Question {
  id: string;
  eventId: string;
  userId: string;
  userName: string;
  text: string;
  isAnonymous: boolean;
  votes: number;
  createdAt: Date;
}
