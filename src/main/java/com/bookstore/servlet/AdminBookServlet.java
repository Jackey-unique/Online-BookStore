package com.bookstore.servlet;

import com.bookstore.dao.BookDao;
import com.bookstore.model.Book;
import com.bookstore.model.User;
import com.bookstore.util.ViewUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Part;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.math.BigDecimal;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.Locale;
import java.util.UUID;

@WebServlet("/admin/books")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,
    maxFileSize = 5 * 1024 * 1024,
    maxRequestSize = 8 * 1024 * 1024
)
public class AdminBookServlet extends BaseServlet {
    private final BookDao bookDao = new BookDao();
    private static final String COVER_UPLOAD_DIR = "uploads/covers";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!isAdmin(request)) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        prepareCommonData(request);
        String editId = request.getParameter("editId");
        if (editId != null && !editId.isBlank()) {
            request.setAttribute("editingBook", bookDao.findById(Integer.parseInt(editId)));
        }
        request.setAttribute("books", bookDao.findAll());
        ViewUtil.forward("admin.jsp", request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        if (!isAdmin(request)) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String action = request.getParameter("action");
        if ("delete".equals(action)) {
            bookDao.delete(Integer.parseInt(request.getParameter("id")));
            response.sendRedirect(request.getContextPath() + "/admin/books");
            return;
        }

        Book book = new Book();
        book.setTitle(request.getParameter("title"));
        book.setAuthor(request.getParameter("author"));
        book.setPrice(new BigDecimal(request.getParameter("price")));
        book.setStock(Integer.parseInt(request.getParameter("stock")));
        book.setCoverUrl(resolveCoverUrl(request));
        book.setDescription(request.getParameter("description"));
        book.setCategoryId(Integer.parseInt(request.getParameter("categoryId")));

        if ("update".equals(action)) {
            book.setId(Integer.parseInt(request.getParameter("id")));
            if (book.getCoverUrl() == null || book.getCoverUrl().isBlank()) {
                Book existingBook = bookDao.findById(book.getId());
                if (existingBook != null) {
                    book.setCoverUrl(existingBook.getCoverUrl());
                }
            }
            bookDao.update(book);
        } else {
            bookDao.save(book);
        }
        response.sendRedirect(request.getContextPath() + "/admin/books");
    }

    private boolean isAdmin(HttpServletRequest request) {
        Object currentUser = request.getSession().getAttribute("currentUser");
        return currentUser instanceof User user && "ADMIN".equals(user.getRole());
    }

    private String resolveCoverUrl(HttpServletRequest request) throws IOException {
        try {
            Part coverFile = request.getPart("coverFile");
            if (coverFile != null && coverFile.getSize() > 0) {
                return saveCoverFile(request, coverFile);
            }
        } catch (ServletException e) {
            throw new IOException("Failed to read uploaded cover file", e);
        }

        String coverUrl = request.getParameter("coverUrl");
        return coverUrl == null ? "" : coverUrl.trim();
    }

    private String saveCoverFile(HttpServletRequest request, Part part) throws IOException {
        String submittedName = Paths.get(part.getSubmittedFileName()).getFileName().toString();
        String extension = extensionOf(submittedName);
        if (!isAllowedImageExtension(extension)) {
            throw new IOException("Only jpg, jpeg, png, gif, and webp cover files are supported.");
        }

        String fileName = UUID.randomUUID() + extension;
        Path uploadPath = Paths.get(request.getServletContext().getRealPath("/"), COVER_UPLOAD_DIR)
            .toAbsolutePath()
            .normalize();
        Files.createDirectories(uploadPath);

        Path target = uploadPath.resolve(fileName).normalize();
        if (!target.startsWith(uploadPath)) {
            throw new IOException("Invalid upload path.");
        }
        part.write(target.toString());

        return request.getContextPath() + "/" + COVER_UPLOAD_DIR + "/" + fileName;
    }

    private String extensionOf(String fileName) {
        int dotIndex = fileName.lastIndexOf('.');
        if (dotIndex < 0) {
            return "";
        }
        return fileName.substring(dotIndex).toLowerCase(Locale.ROOT);
    }

    private boolean isAllowedImageExtension(String extension) {
        return ".jpg".equals(extension)
            || ".jpeg".equals(extension)
            || ".png".equals(extension)
            || ".gif".equals(extension)
            || ".webp".equals(extension);
    }
}
