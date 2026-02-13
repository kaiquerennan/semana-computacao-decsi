import { Controller, Post, Get, Body, Param } from '@nestjs/common';
import { CheckinService } from './checkin.service';
import { CreateCheckinDto } from './dto/create-checkin.dto';

@Controller('checkin')
export class CheckinController {
  constructor(private readonly checkinService: CheckinService) {}

  @Post()
  create(@Body() dto: CreateCheckinDto) {
    return this.checkinService.create(dto);
  }

  @Get('event/:eventId')
  findByEvent(@Param('eventId') eventId: string) {
    return this.checkinService.findByEvent(eventId);
  }

  @Get('user/:userId')
  findByUser(@Param('userId') userId: string) {
    return this.checkinService.findByUser(userId);
  }
}
