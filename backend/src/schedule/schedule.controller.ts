import {
  Controller,
  Post,
  Get,
  Delete,
  Body,
  Param,
  NotFoundException,
} from '@nestjs/common';
import { ScheduleService } from './schedule.service';
import { CreateScheduleItemDto } from './dto/create-schedule-item.dto';

@Controller('schedule')
export class ScheduleController {
  constructor(private readonly scheduleService: ScheduleService) {}

  @Post()
  add(@Body() dto: CreateScheduleItemDto) {
    return this.scheduleService.add(dto);
  }

  @Get(':userId')
  findByUser(@Param('userId') userId: string) {
    return this.scheduleService.findByUser(userId);
  }

  @Delete(':userId/:eventId')
  remove(
    @Param('userId') userId: string,
    @Param('eventId') eventId: string,
  ) {
    const removed = this.scheduleService.remove(userId, eventId);
    if (!removed) throw new NotFoundException('Item não encontrado na agenda');
    return { message: 'Removido da agenda com sucesso' };
  }
}
