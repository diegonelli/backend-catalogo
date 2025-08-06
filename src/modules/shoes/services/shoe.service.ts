import { Injectable } from '@nestjs/common';
import { InjectRepository } from '@nestjs/typeorm';
import { Repository, In } from 'typeorm';
import { Shoe } from '../domain/shoe.entity';
import { UpdateShoeDto } from '../dtos/update-shoe.dto';
import { BulkDeleteDto } from '../dtos/bulk-delete.dto';

@Injectable()
export class ShoeService {
  constructor(@InjectRepository(Shoe) private repo: Repository<Shoe>) {}

  findAll() {
    return this.repo.find();
  }

  update(id: number, data: UpdateShoeDto) {
    return this.repo.update(id, data);
  }

  bulkDelete(data: BulkDeleteDto) {
    return this.repo.delete({ id: In(data.ids) });
  }
}
