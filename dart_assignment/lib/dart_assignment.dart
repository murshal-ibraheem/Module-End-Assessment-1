import 'dart:async';

abstract class Person {
  String name;
  String id;

  Person(this.name, this.id);

  void displayDetails();
}

abstract class Borrowable {
  Future<void> borrowBook(Book book);
  Future<void> returnBook(Book book);
}

class Book {
  String id;
  String title;
  String author;
  String genre;
  bool isAvailable;

  static int totalBooksIssued = 0;

  Book(this.id, this.title, this.author, this.genre, {this.isAvailable = true});

  Book.named({
    required this.id,
    required this.title,
    required this.author,
    required this.genre,
  }) : isAvailable = true;

  void display() {
    print(
      '[$id] "$title" by $author [$genre] - ${isAvailable ? "Available" : "Issued"}',
    );
  }
}

class Member extends Person implements Borrowable {
  List<Book> borrowedBooks = [];

  Member(super.name, super.id);

  @override
  void displayDetails() {
    print('Member: $name, ID: $id');
  }

  @override
  Future<void> borrowBook(Book book) async {
    if (book.isAvailable) {
      print('$name is borrowing "${book.title}"...');
      await Future.delayed(Duration(seconds: 1));
      borrowedBooks.add(book);
      book.isAvailable = false;
      Book.totalBooksIssued++;
      print('$name successfully borrowed "${book.title}".\n');
    } else {
      print('Sorry, "${book.title}" is currently not available.\n');
    }
  }

  @override
  Future<void> returnBook(Book book) async {
    if (borrowedBooks.contains(book)) {
      print('$name is returning "${book.title}"...');
      await Future.delayed(Duration(seconds: 1));
      borrowedBooks.remove(book);
      book.isAvailable = true;
      print('$name successfully returned "${book.title}".\n');
    } else {
      print('$name has not borrowed "${book.title}".\n');
    }
  }
}

class Library {
  List<Book> books = [];
  List<Member> members = [];
  Map<String, List<String>> borrowRecords = {};

  Library();

  factory Library.filtered({String? genre, String? author}) {
    var library = Library();
    library.books = library.books.where((book) {
      return (genre == null || book.genre == genre) &&
          (author == null || book.author == author);
    }).toList();
    return library;
  }

  void addBook(Book book) {
    books.add(book);
  }

  void addMember(Member member) {
    members.add(member);
    borrowRecords[member.id] = [];
  }

  void showBooks() {
    print('\n  Available Books:');
    for (var book in books) {
      book.display();
    }
  }

  void showMembers() {
    print('\n Registered Members:');
    for (var member in members) {
      member.displayDetails();
    }
  }

  void showBorrowRecords() {
    print('\n Borrow Records:');
    borrowRecords.forEach((memberId, bookIds) {
      print('Member ID: $memberId -> Books: $bookIds');
    });
  }

  void updateBorrowRecord(
    String memberId,
    String bookId, {
    required bool isBorrowing,
  }) {
    if (borrowRecords.containsKey(memberId)) {
      if (isBorrowing) {
        borrowRecords[memberId]!.add(bookId);
      } else {
        borrowRecords[memberId]!.remove(bookId);
      }
    }
  }

  void searchBooks({String? author, String? genre}) {
    print('\n Search Results:');
    for (var book in books) {
      if ((author == null || book.author == author) &&
          (genre == null || book.genre == genre)) {
        book.display();
      }
    }
  }
}
