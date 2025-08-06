import { Controller, Get, Put, Param, Body, Post } from '@nestjs/common';
import { ShoeService } from '../services/shoe.service';
import { UpdateShoeDto } from '../dtos/update-shoe.dto';
import { BulkDeleteDto } from '../dtos/bulk-delete.dto';

@Controller('shoes')
export class ShoeController {
  constructor(private readonly service: ShoeService) {}

  @Get()
  findAll() {
    return this.service.findAll();
  }

  @Put(':id')
  update(@Param('id') id: string, @Body() data: UpdateShoeDto) {
    return this.service.update(+id, data);
  }

  @Post('bulk-delete')
  bulkDelete(@Body() data: BulkDeleteDto) {
    return this.service.bulkDelete(data);
  }
}
