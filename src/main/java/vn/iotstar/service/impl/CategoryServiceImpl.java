package vn.iotstar.service.impl;

import vn.iotstar.dao.CategoryDao;
import vn.iotstar.dao.impl.CategoryDaoImpl;
import vn.iotstar.entity.Category;
import vn.iotstar.service.CategoryService;
import vn.iotstar.util.Constant;
import java.io.File;
import java.util.List;

public class CategoryServiceImpl implements CategoryService {
    CategoryDao categoryDao = new CategoryDaoImpl();

    @Override
    public void insert(Category category) {
        if (category.getCategoryName() == null || category.getCategoryName().trim().isEmpty()) {
            throw new IllegalArgumentException("Tên Category không được rỗng");
        }
        categoryDao.insert(category);
    }

    @Override
    public void update(Category category) {
        Category oldCategory = categoryDao.findById(category.getCategoryId());
        if (oldCategory != null) {
            oldCategory.setCategoryName(category.getCategoryName());
            oldCategory.setStatus(category.getStatus());
            
            if (category.getImages() != null) {
                // Có cập nhật hình ảnh (upload mới hoặc nhập URL mới)
                String oldImage = oldCategory.getImages();
                
                // Cập nhật ảnh mới
                oldCategory.setImages(category.getImages());
                
                // Nếu ảnh cũ là file local (không bắt đầu bằng http/https) thì xóa file local
                if (oldImage != null && !oldImage.isEmpty() 
                        && !oldImage.startsWith("http://") 
                        && !oldImage.startsWith("https://")) {
                    File file = new File(Constant.DIR + File.separator + oldImage);
                    if (file.exists()) {
                        file.delete();
                    }
                }
            }
            categoryDao.update(oldCategory);
        }
    }

    @Override
    public void delete(int categoryId) throws Exception {
        Category category = categoryDao.findById(categoryId);
        if (category != null && category.getImages() != null) {
            String image = category.getImages();
            if (!image.startsWith("http://") && !image.startsWith("https://")) {
                File file = new File(Constant.DIR + File.separator + image);
                if (file.exists()) {
                    file.delete();
                }
            }
        }
        categoryDao.delete(categoryId);
    }

    @Override
    public Category findById(int categoryId) {
        return categoryDao.findById(categoryId);
    }

    @Override
    public Category findByCategoryName(String name) {
        return categoryDao.findByCategoryName(name);
    }

    @Override
    public List<Category> findAll() {
        return categoryDao.findAll();
    }

    @Override
    public List<Category> searchByName(String keyword) {
        return categoryDao.searchByName(keyword);
    }

    @Override
    public List<Category> findAll(int page, int pageSize) {
        return categoryDao.findAll(page, pageSize);
    }

    @Override
    public int count() {
        return categoryDao.count();
    }
}
