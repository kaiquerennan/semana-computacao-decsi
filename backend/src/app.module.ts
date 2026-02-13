import { Module } from '@nestjs/common';
import { EventsModule } from './events/events.module';
import { CheckinModule } from './checkin/checkin.module';
import { ScheduleModule } from './schedule/schedule.module';
import { QuestionsModule } from './questions/questions.module';

@Module({
  imports: [EventsModule, CheckinModule, ScheduleModule, QuestionsModule],
})
export class AppModule {}
