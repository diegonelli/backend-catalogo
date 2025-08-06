import { Test, TestingModule } from '@nestjs/testing';
import { ShoeService } from '../../src/modules/shoes/services/shoe.service';
import { getRepositoryToken } from '@nestjs/typeorm';
import { Shoe } from '../../src/modules/shoes/domain/shoe.entity';
import { Repository } from 'typeorm';

const mockShoeRepository = {
  find: jest.fn(),
  update: jest.fn(),
  delete: jest.fn(),
};

describe('ShoeService', () => {
  let service: ShoeService;
  let repo: Repository<Shoe>;

  beforeEach(async () => {
    const module: TestingModule = await Test.createTestingModule({
      providers: [
        ShoeService,
        {
          provide: getRepositoryToken(Shoe),
          useValue: mockShoeRepository,
        },
      ],
    }).compile();

    service = module.get<ShoeService>(ShoeService);
    repo = module.get<Repository<Shoe>>(getRepositoryToken(Shoe));
  });

  it('should be defined', () => {
    expect(service).toBeDefined();
  });

  it('should return all shoes', async () => {
    const result = [{ id: 1, name: 'Test Shoe' }];
    mockShoeRepository.find.mockResolvedValue(result);

    expect(await service.findAll()).toEqual(result);
    expect(mockShoeRepository.find).toHaveBeenCalled();
  });

  it('should update a shoe', async () => {
    const updateDto = { name: 'Updated Shoe', salePrice: 99.99 };
    await service.update(1, updateDto);

    expect(mockShoeRepository.update).toHaveBeenCalledWith(1, updateDto);
  });

  it('should delete shoes in bulk', async () => {
    const dto = { ids: [1, 2, 3] };
    await service.bulkDelete(dto);

    expect(mockShoeRepository.delete).toHaveBeenCalledWith({ id: expect.any(Object) });
  });
});
