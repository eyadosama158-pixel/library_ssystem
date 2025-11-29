import '../models/book.dart';
import '../models/category.dart';
import '../models/author.dart';
import '../models/member.dart';
import '../models/loan.dart';
import '../models/fine.dart';

final List<Category> mockCategories = [
  Category(id: 1, title: 'Fiction', description: 'Stories and novels'),
  Category(id: 2, title: 'Science', description: 'Scientific books'),
  Category(id: 3, title: 'History', description: 'Historical books'),
  Category(id: 4, title: 'Technology', description: 'Computers and Tech'),
  Category(id: 5, title: 'Art', description: 'Art and Design'),
  Category(id: 6, title: 'Cooking', description: 'Cookbooks and Recipes'),
  Category(id: 7, title: 'Travel', description: 'Travel Guides'),
  Category(id: 8, title: 'Biographies', description: 'Life Stories'),
];

final List<Author> mockAuthors = [
  Author(id: 1, firstName: 'Ahmed', lastName: 'Ali'),
  Author(id: 2, firstName: 'Sara', lastName: 'Mahmoud'),
  Author(id: 3, firstName: 'John', lastName: 'Smith'),
];

final List<Book> mockBooks = [
  Book(
    id: 1,
    title: 'The Great Gatsby',
    price: 15.99,
    publicationYear: 1925,
    availableCopies: 3,
    totalCopies: 5,
    authorId: 1,
    categoryId: 1,
    imageUrl:
        'https://upload.wikimedia.org/wikipedia/commons/7/7a/The_Great_Gatsby_Cover_1925_Retouched.jpg',
  ),
  Book(
    id: 2,
    title: 'Clean Code',
    price: 34.50,
    publicationYear: 2008,
    availableCopies: 2,
    totalCopies: 2,
    authorId: 2,
    categoryId: 2,
    imageUrl:
        'https://m.media-amazon.com/images/I/41xShlnTZTL._SX376_BO1,204,203,200_.jpg',
  ),
  Book(
    id: 3,
    title: 'A Brief History of Time',
    price: 12.00,
    publicationYear: 1988,
    availableCopies: 4,
    totalCopies: 4,
    authorId: 3,
    categoryId: 3,
    imageUrl:
        'https://m.media-amazon.com/images/I/51+GySc8ExL._SX333_BO1,204,203,200_.jpg',
  ),
];

final List<Member> mockMembers = [
  Member(
    id: 1,
    name: 'Eyad',
    email: 'eyad@example.com',
    phoneNumber: '01000000000',
    address: 'Alexandria',
    membershipDate: DateTime(2024, 1, 10),
    status: MemberStatus.active,
  ),
  Member(
    id: 2,
    name: 'Omar',
    email: 'omar@example.com',
    phoneNumber: '01011111111',
    address: 'Cairo',
    membershipDate: DateTime(2023, 11, 5),
    status: MemberStatus.active,
  ),
];

final List<Loan> mockLoans = [];
final List<Fine> mockFines = [];
