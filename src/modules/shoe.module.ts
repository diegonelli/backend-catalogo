import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { ShoeService } from './shoes/services/shoe.service';
import { ShoeController } from './shoes/controllers/shoe.controller';
import { Shoe } from './shoes/domain/shoe.entity';


@Module({
  imports: [TypeOrmModule.forFeature([Shoe])],
  providers: [ShoeService],
  controllers: [ShoeController],
})
export class ShoeModule {}
