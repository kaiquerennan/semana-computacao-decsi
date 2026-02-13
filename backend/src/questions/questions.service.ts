import { Injectable, NotFoundException } from '@nestjs/common';
import { randomUUID } from 'crypto';
import { CreateQuestionDto } from './dto/create-question.dto';
import { Question } from './entities/question.entity';

@Injectable()
export class QuestionsService {
  private questions: Question[] = [];

  create(dto: CreateQuestionDto): Question {
    const question: Question = {
      id: randomUUID(),
      ...dto,
      isAnonymous: dto.isAnonymous ?? false,
      votes: 0,
      createdAt: new Date(),
    };
    this.questions.push(question);
    return question;
  }

  findByEvent(eventId: string): Question[] {
    return this.questions
      .filter((q) => q.eventId === eventId)
      .sort((a, b) => b.votes - a.votes);
  }

  upvote(id: string): Question {
    const question = this.questions.find((q) => q.id === id);
    if (!question) throw new NotFoundException('Pergunta não encontrada');
    question.votes++;
    return question;
  }
}
