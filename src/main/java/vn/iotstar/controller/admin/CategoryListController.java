package vn.iotstar.controller.admin;

import vn.iotstar.entity.Category;
import vn.iotstar.service.CategoryService;
import vn.iotstar.service.impl.CategoryServiceImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = "/admin/category/list")
public class CategoryListController extends HttpServlet {
    CategoryService cateService = new CategoryServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String keyword = req.getParameter("keyword");
        String pageStr = req.getParameter("page");
        int page = 1;
        int pageSize = 5;

        if (pageStr != null) {
            try {
                page = Integer.parseInt(pageStr);
            } catch (NumberFormatException e) {
                page = 1;
            }
        }
        
        List<Category> cateList;
        int totalItems = 0;
        
        if (keyword != null && !keyword.trim().isEmpty()) {
            cateList = cateService.searchByName(keyword.trim());
            totalItems = cateList.size(); // Simple approach for searched items
            // If pagination is required for search, it can be added here, 
            // but for simplicity we show all searched items or sublist them.
            if (cateList.size() > pageSize) {
                int start = (page - 1) * pageSize;
                int end = Math.min(start + pageSize, cateList.size());
                if(start < cateList.size()){
                    cateList = cateList.subList(start, end);
                } else {
                    cateList.clear();
                }
            }
        } else {
            cateList = cateService.findAll(page, pageSize);
            totalItems = cateService.count();
        }
        
        int totalPages = (int) Math.ceil((double) totalItems / pageSize);
        if (totalPages == 0) totalPages = 1;
        
        if (page > totalPages) {
            page = totalPages;
        }

        req.setAttribute("cateList", cateList);
        req.setAttribute("currentPage", page);
        req.setAttribute("totalPages", totalPages);
        req.setAttribute("keyword", keyword);
        req.getRequestDispatcher("/views/admin/category/list-category.jsp").forward(req, resp);
    }
}
