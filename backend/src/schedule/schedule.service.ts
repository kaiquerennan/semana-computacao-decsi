import { Injectable, ConflictException } from '@nestjs/common';
import { randomUUID } from 'crypto';
import { CreateScheduleItemDto } from './dto/create-schedule-item.dto';
import { ScheduleItem } from './entities/schedule-item.entity';

@Injectable()
export class ScheduleService {
  private items: ScheduleItem[] = [];

  add(dto: CreateScheduleItemDto): ScheduleItem {
    const existing = this.items.find(
      (i) => i.userId === dto.userId && i.eventId === dto.eventId,
    );
    if (existing) {
      throw new ConflictException('Evento ja está na agenda');
    }

    const item: ScheduleItem = {
      id: randomUUID(),
      ...dto,
      addedAt: new Date(),
    };
    this.items.push(item);
    return item;
  }

  findByUser(userId: string): ScheduleItem[] {
    return this.items.filter((i) => i.userId === userId);
  }

  remove(userId: string, eventId: string): boolean {
    const idx = this.items.findIndex(
      (i) => i.userId === userId && i.eventId === eventId,
    );
    if (idx === -1) return false;
    this.items.splice(idx, 1);
    return true;
  }
}
