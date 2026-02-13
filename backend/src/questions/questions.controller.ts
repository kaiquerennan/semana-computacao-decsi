import { Controller, Post, Get, Patch, Body, Param } from '@nestjs/common';
import { QuestionsService } from './questions.service';
import { CreateQuestionDto } from './dto/create-question.dto';

@Controller('questions')
export class QuestionsController {
  constructor(private readonly questionsService: QuestionsService) {}

  @Post()
  create(@Body() dto: CreateQuestionDto) {
    return this.questionsService.create(dto);
  }

  @Get('event/:eventId')
  findByEvent(@Param('eventId') eventId: string) {
    return this.questionsService.findByEvent(eventId);
  }

  @Patch(':id/upvote')
  upvote(@Param('id') id: string) {
    return this.questionsService.upvote(id);
  }
}
