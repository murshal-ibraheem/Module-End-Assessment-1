
import 'package:dart_assignment/dart_assignment.dart';

void main() async {
  Library library = Library();

  String userRole = 'admin';

  if (userRole == 'admin') {
    library.addBook(Book('B1', 'Title1', 'Author1', 'Drama'));
    library.addBook(Book('B2', 'Title2', 'Author2', 'Classic'));
    library.addBook(Book.named(id: 'B3', title: 'Title3', author: 'Author3', genre: 'Drama'));

   
    Member member1 = Member('Book1', 'M1');
    Member member2 = Member('Book2', 'M2');
    library.addMember(member1);
    library.addMember(member2);
  }

  library.showBooks();
  library.showMembers();

  Member currentMember = library.members.first;

  await currentMember.borrowBook(library.books[0]);
  library.updateBorrowRecord(currentMember.id, library.books[0].id, isBorrowing: true);

  await currentMember.returnBook(library.books[0]);
  library.updateBorrowRecord(currentMember.id, library.books[0].id, isBorrowing: false);

  library.showBooks();
  library.showBorrowRecords();


  library.searchBooks(author: 'Harper Lee');
  library.searchBooks(genre: 'Fiction');

  print('\n Total Books Issued: ${Book.totalBooksIssued}');
}
