package com.project.dao;

import java.util.Collections;
import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import com.project.Entities.MenuItem;
import com.project.util.HibernateUtil;

public class MenuItemDAO {

    public boolean saveMenuItem(MenuItem item) {

        Transaction transaction = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            session.persist(item);

            transaction.commit();

            return true;

        } catch (Exception e) {

            if (transaction != null) {
                transaction.rollback();
            }

            e.printStackTrace();

            return false;
        }
    }

    public boolean updateMenuItem(MenuItem item) {

        Transaction transaction = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            session.merge(item);

            transaction.commit();

            return true;

        } catch (Exception e) {

            if (transaction != null) {
                transaction.rollback();
            }

            e.printStackTrace();

            return false;
        }
    }

    public MenuItem getMenuItemById(int itemId) {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            return session.get(MenuItem.class, itemId);

        } catch (Exception e) {

            e.printStackTrace();

            return null;
        }
    }

    public List<MenuItem> getMenubyrestaurant(int restaurantId) {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            Query<MenuItem> query = session.createQuery(
                    "FROM MenuItem WHERE restaurant.restaurantId = :rid AND isAvailable = true ORDER BY name",
                    MenuItem.class);

            query.setParameter("rid", restaurantId);

            return query.list();

        } catch (Exception e) {

            e.printStackTrace();

            return Collections.emptyList();
        }
    }

    public List<MenuItem> getMenuItemsByCategory(String category) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<MenuItem> query = session.createQuery(
                    "FROM MenuItem WHERE LOWER(category) = LOWER(:cat) AND isAvailable = true ORDER BY name",
                    MenuItem.class);
            query.setParameter("cat", category);
            return query.list();
        } catch (Exception e) {
            e.printStackTrace();
            return Collections.emptyList();
        }
    }


    public List<MenuItem> searchMenuItems(int restaurantId, String keyword) {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            Query<MenuItem> query = session.createQuery(
                    "FROM MenuItem WHERE restaurant.restaurantId = :rid "
                            + "AND isAvailable = true "
                            + "AND (LOWER(name) LIKE :keyword "
                            + "OR LOWER(category) LIKE :keyword) "
                            + "ORDER BY name",
                    MenuItem.class);

            query.setParameter("rid", restaurantId);
            query.setParameter("keyword", "%" + keyword.toLowerCase() + "%");

            return query.list();

        } catch (Exception e) {

            e.printStackTrace();

            return Collections.emptyList();
        }
    }

    public boolean deactivateMenuItem(int itemId) {

        Transaction transaction = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            MenuItem item = session.get(MenuItem.class, itemId);

            if (item == null) {
                return false;
            }

            item.setAvailable(false);

            session.merge(item);

            transaction.commit();

            return true;

        } catch (Exception e) {

            if (transaction != null) {
                transaction.rollback();
            }

            e.printStackTrace();

            return false;
        }
    }

    public Long getMenuItemCount() {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            Query<Long> query = session.createQuery(
                    "SELECT COUNT(m) FROM MenuItem m",
                    Long.class);

            return query.uniqueResult();

        } catch (Exception e) {

            e.printStackTrace();

            return 0L;
        }
    }
}