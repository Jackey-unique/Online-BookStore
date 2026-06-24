package com.bookstore.dao;

import com.bookstore.model.Book;
import com.bookstore.util.DBUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class BookDao {
    public List<Book> findAll() {
        String sql = """
            select b.*, c.name as category_name
            from books b
            join categories c on b.category_id = c.id
            order by b.id
            """;
        return queryBooks(sql, null);
    }

    public List<Book> findByCategory(int categoryId) {
        String sql = """
            select b.*, c.name as category_name
            from books b
            join categories c on b.category_id = c.id
            where c.id = ?
            order by b.id
            """;
        return queryBooks(sql, statement -> statement.setInt(1, categoryId));
    }

    public Book findById(int id) {
        String sql = """
            select b.*, c.name as category_name
            from books b
            join categories c on b.category_id = c.id
            where b.id = ?
            """;
        List<Book> books = queryBooks(sql, statement -> statement.setInt(1, id));
        return books.isEmpty() ? null : books.get(0);
    }

    public void save(Book book) {
        String sql = "insert into books(title, author, price, stock, cover_url, description, category_id) values (?, ?, ?, ?, ?, ?, ?)";
        try (Connection connection = DBUtil.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            fillBookStatement(book, statement);
            statement.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    public void update(Book book) {
        String sql = "update books set title=?, author=?, price=?, stock=?, cover_url=?, description=?, category_id=? where id=?";
        try (Connection connection = DBUtil.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            fillBookStatement(book, statement);
            statement.setInt(8, book.getId());
            statement.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    public void delete(int id) {
        String sql = "delete from books where id = ?";
        try (Connection connection = DBUtil.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setInt(1, id);
            statement.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    private void fillBookStatement(Book book, PreparedStatement statement) throws SQLException {
        statement.setString(1, book.getTitle());
        statement.setString(2, book.getAuthor());
        statement.setBigDecimal(3, book.getPrice());
        statement.setInt(4, book.getStock());
        statement.setString(5, book.getCoverUrl());
        statement.setString(6, book.getDescription());
        statement.setInt(7, book.getCategoryId());
    }

    private List<Book> queryBooks(String sql, StatementSetter setter) {
        List<Book> books = new ArrayList<>();
        try (Connection connection = DBUtil.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            if (setter != null) {
                setter.accept(statement);
            }
            try (ResultSet rs = statement.executeQuery()) {
                while (rs.next()) {
                    books.add(mapBook(rs));
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return books;
    }

    private Book mapBook(ResultSet rs) throws SQLException {
        Book book = new Book();
        book.setId(rs.getInt("id"));
        book.setTitle(rs.getString("title"));
        book.setAuthor(rs.getString("author"));
        book.setPrice(rs.getBigDecimal("price"));
        book.setStock(rs.getInt("stock"));
        book.setCoverUrl(rs.getString("cover_url"));
        book.setDescription(rs.getString("description"));
        book.setCategoryId(rs.getInt("category_id"));
        book.setCategoryName(rs.getString("category_name"));
        return book;
    }

    @FunctionalInterface
    private interface StatementSetter {
        void accept(PreparedStatement statement) throws SQLException;
    }
}
