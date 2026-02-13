import {
  Controller,
  Get,
  Post,
  Body,
  Param,
  Delete,
  NotFoundException,
} from '@nestjs/common';
import { EventsService } from './events.service';
import { CreateEventDto } from './dto/create-event.dto';

@Controller('events')
export class EventsController {
  constructor(private readonly eventsService: EventsService) {}

  @Post()
  create(@Body() dto: CreateEventDto) {
    return this.eventsService.create(dto);
  }

  @Get()
  findAll() {
    return this.eventsService.findAll();
  }

  @Get(':id')
  findOne(@Param('id') id: string) {
    const event = this.eventsService.findOne(id);
    if (!event) throw new NotFoundException('Evento não encontrado');
    return event;
  }

  @Delete(':id')
  remove(@Param('id') id: string) {
    const deleted = this.eventsService.remove(id);
    if (!deleted) throw new NotFoundException('Evento não encontrado');
    return { message: 'Evento removido com sucesso' };
  }
}
