import { Injectable } from '@nestjs/common';
import { randomUUID } from 'crypto';
import { CreateEventDto } from './dto/create-event.dto';
import { Event } from './entities/event.entity';

@Injectable()
export class EventsService {
  private events: Event[] = [];

  create(dto: CreateEventDto): Event {
    const event: Event = {
      id: randomUUID(),
      ...dto,
      startTime: new Date(dto.startTime),
      endTime: new Date(dto.endTime),
      createdAt: new Date(),
    };
    this.events.push(event);
    return event;
  }

  findAll(): Event[] {
    return this.events;
  }

  findOne(id: string): Event | undefined {
    return this.events.find((e) => e.id === id);
  }

  remove(id: string): boolean {
    const idx = this.events.findIndex((e) => e.id === id);
    if (idx === -1) return false;
    this.events.splice(idx, 1);
    return true;
  }
}
