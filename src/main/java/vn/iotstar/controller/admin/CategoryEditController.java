package vn.iotstar.controller.admin;

import vn.iotstar.entity.Category;
import vn.iotstar.service.CategoryService;
import vn.iotstar.service.impl.CategoryServiceImpl;
import vn.iotstar.util.Constant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.util.UUID;

@WebServlet(urlPatterns = "/admin/category/edit")
@MultipartConfig(fileSizeThreshold = 1024 * 1024, maxFileSize = 1024 * 1024 * 5, maxRequestSize = 1024 * 1024 * 5 * 5)
public class CategoryEditController extends HttpServlet {
    CategoryService cateService = new CategoryServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idStr = req.getParameter("id");
        if (idStr != null) {
            try {
                Category category = cateService.findById(Integer.parseInt(idStr));
                if (category != null) {
                    req.setAttribute("category", category);
                    req.getRequestDispatcher("/views/admin/category/edit-category.jsp").forward(req, resp);
                } else {
                    resp.sendRedirect(req.getContextPath() + "/admin/category/list");
                }
            } catch (Exception e) {
                e.printStackTrace();
                resp.sendRedirect(req.getContextPath() + "/admin/category/list");
            }
        } else {
            resp.sendRedirect(req.getContextPath() + "/admin/category/list");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        try {
            Category category = new Category();
            
            String categoryIdStr = req.getParameter("categoryId");
            if (categoryIdStr != null && !categoryIdStr.isEmpty()) {
                category.setCategoryId(Integer.parseInt(categoryIdStr));
            }
            
            category.setCategoryName(req.getParameter("categoryName"));
            
            String statusStr = req.getParameter("status");
            if (statusStr != null) {
                category.setStatus(Integer.parseInt(statusStr));
            }

            String urlImage = req.getParameter("urlImage");
            boolean isUploaded = false;

            Part part = req.getPart("icon");
            if (part != null && part.getSize() > 0) {
                String originalFileName = Paths.get(part.getSubmittedFileName()).getFileName().toString();
                int index = originalFileName.lastIndexOf(".");
                String ext = "";
                if (index > 0) {
                    ext = originalFileName.substring(index + 1);
                }
                String fileName = UUID.randomUUID().toString() + (ext.isEmpty() ? "" : "." + ext);
                File dir = new File(Constant.DIR + "/category");
                if (!dir.exists()) {
                    dir.mkdirs();
                }
                File file = new File(dir, fileName);
                part.write(file.getAbsolutePath());
                category.setImages("category/" + fileName);
                isUploaded = true;
            }

            if (!isUploaded && urlImage != null && !urlImage.trim().isEmpty()) {
                category.setImages(urlImage.trim());
            } else if (!isUploaded) {
                // Not uploading and no url provided -> keep old image
                category.setImages(null);
            }

            cateService.update(category);
            resp.sendRedirect(req.getContextPath() + "/admin/category/list");
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", e.getMessage());
            req.getRequestDispatcher("/views/admin/category/edit-category.jsp").forward(req, resp);
        }
    }
}
