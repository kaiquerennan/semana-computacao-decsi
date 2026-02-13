export class CreateQuestionDto {
  eventId: string;
  userId: string;
  userName: string;
  text: string;
  isAnonymous?: boolean;
}
