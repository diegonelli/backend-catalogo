import { Column, Entity, PrimaryGeneratedColumn } from 'typeorm';

@Entity('shoes')
export class Shoe {
  @PrimaryGeneratedColumn()
  id: number;

  @Column()
  name: string;

  @Column()
  type: string;

  @Column({ name: 'original_price', type: 'decimal' })
  originalPrice: number;

  @Column({ name: 'sale_price', type: 'decimal' })
  salePrice: number;

  @Column({ name: 'image_url', type: 'text' })
  imageUrl: string;

  @Column({ name: 'available_sizes', type: 'text', array: true })
  availableSizes: string[];

  @Column()
  color: string;

  @Column()
  collection: string;
}
