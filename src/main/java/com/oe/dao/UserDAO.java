package com.oe.dao;

import com.oe.entity.User;
import com.oe.utils.JpaUtils;
import jakarta.persistence.EntityManager;

public class UserDAO {
    public User findById(String id) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            return em.find(User.class, id);
        } finally {
            em.close();
        }
    }
}