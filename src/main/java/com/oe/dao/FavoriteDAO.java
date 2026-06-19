package com.oe.dao;

import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import jakarta.persistence.EntityTransaction;

import com.oe.entity.Favorite;
import com.oe.entity.Video;
import com.oe.utils.JpaUtils;
import java.util.List;

public class FavoriteDAO {

    /**
     * Tìm kiếm bản ghi Favorite dựa vào UserId và VideoId
     * Dùng để kiểm tra xem User đã "Like" Video này chưa
     */
    public Favorite findByUserIdAndVideoId(String userId, String videoId) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            String jpql = "SELECT f FROM Favorite f WHERE f.user.id = :userId AND f.video.id = :videoId";
            TypedQuery<Favorite> query = em.createQuery(jpql, Favorite.class);
            query.setParameter("userId", userId);
            query.setParameter("videoId", videoId);
            List<Favorite> list = query.getResultList();
            
            // Trả về phần tử đầu tiên nếu tìm thấy, ngược lại trả về null
            return list.isEmpty() ? null : list.get(0);
        } finally {
            em.close();
        }
    }

    /**
     * Thêm mới một bản ghi Favorite (Thực hiện chức năng Like)
     */
    public void create(Favorite favorite) {
        EntityManager em = JpaUtils.getEntityManager();
        EntityTransaction trans = em.getTransaction();
        try {
            trans.begin();
            em.persist(favorite);
            trans.commit();
        } catch (Exception e) {
            trans.rollback();
            throw e; // Đẩy lỗi ra ngoài để Servlet hoặc Hệ thống log lại
        } finally {
            em.close();
        }
    }

    /**
     * Xóa một bản ghi Favorite dựa vào ID (Thực hiện chức năng Unlike)
     */
    public void delete(Long id) {
        EntityManager em = JpaUtils.getEntityManager();
        EntityTransaction trans = em.getTransaction();
        try {
            trans.begin();
            Favorite fav = em.find(Favorite.class, id);
            if (fav != null) {
                em.remove(fav); // Xóa khỏi danh sách yêu thích
            }
            trans.commit();
        } catch (Exception e) {
            trans.rollback();
            throw e;
        } finally {
            em.close();
        }
    }
    
    /**
     * Tìm danh sách các đối tượng Favorite của một User
     */
    public List<Favorite> findVideosLikedByUser(String userId) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            String jpql = "SELECT f FROM Favorite f WHERE f.user.id = :userId";
            TypedQuery<Favorite> query = em.createQuery(jpql, Favorite.class);
            query.setParameter("userId", userId);
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    /**
     * Lấy trực tiếp danh sách các đối tượng Video mà User đã thích
     * Giúp xử lý hiển thị ở giao diện JSP nhanh và ngắn gọn hơn
     */
    public List<Video> findFavoriteVideosByUserId(String userId) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            String jpql = "SELECT f.video FROM Favorite f WHERE f.user.id = :userId";
            TypedQuery<Video> query = em.createQuery(jpql, Video.class);
            query.setParameter("userId", userId);
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    /**
     * HÀM ĐÃ THÊM: Đếm tổng số lượt thích (Like) của một Video dựa trên Video ID
     * Dùng để hiển thị số lượng tương tác (ví dụ: 10 lượt thích) ra ngoài giao diện
     */
    public Long countLikesByVideoId(String videoId) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            // Câu lệnh JPQL thực hiện đếm (COUNT) số dòng trong bảng Favorites ứng với mã videoId truyền vào
            String jpql = "SELECT COUNT(f) FROM Favorite f WHERE f.video.id = :videoId";
            TypedQuery<Long> query = em.createQuery(jpql, Long.class);
            query.setParameter("videoId", videoId);
            return query.getSingleResult();
        } finally {
            em.close();
        }
    }
}