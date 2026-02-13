import { Injectable, ConflictException } from '@nestjs/common';
import { randomUUID } from 'crypto';
import { CreateCheckinDto } from './dto/create-checkin.dto';
import { Checkin } from './entities/checkin.entity';

@Injectable()
export class CheckinService {
  private checkins: Checkin[] = [];

  create(dto: CreateCheckinDto): Checkin {
    const existing = this.checkins.find(
      (c) => c.userId === dto.userId && c.eventId === dto.eventId,
    );
    if (existing) {
      throw new ConflictException('Usuário já realizou check-in neste evento');
    }

    const checkin: Checkin = {
      id: randomUUID(),
      ...dto,
      checkedInAt: new Date(),
    };
    this.checkins.push(checkin);
    return checkin;
  }

  findByEvent(eventId: string): Checkin[] {
    return this.checkins.filter((c) => c.eventId === eventId);
  }

  findByUser(userId: string): Checkin[] {
    return this.checkins.filter((c) => c.userId === userId);
  }
}
