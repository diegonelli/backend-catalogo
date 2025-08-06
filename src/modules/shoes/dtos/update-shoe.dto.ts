import { IsDecimal, IsNotEmpty, IsString } from 'class-validator';

export class UpdateShoeDto {
  @IsNotEmpty()
  @IsString()
  name: string;

  @IsNotEmpty()
  @IsDecimal()
  salePrice: number;
}
