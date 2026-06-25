import 'package:equatable/equatable.dart';

class PaginationMeta extends Equatable {
  const PaginationMeta({
    this.page = 1,
    this.pageSize = 20,
    this.totalItems = 0,
    this.totalPages = 0,
  });

  final int page;
  final int pageSize;
  final int totalItems;
  final int totalPages;

  bool get hasNext => page < totalPages;
  bool get hasPrevious => page > 1;

  @override
  List<Object?> get props => [page, pageSize, totalItems, totalPages];
}
