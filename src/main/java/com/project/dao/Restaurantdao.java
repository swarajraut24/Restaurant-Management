 package com.project.dao;

import java.util.Collections;
import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import com.project.Entities.Restaurant;
import com.project.util.HibernateUtil;

public class Restaurantdao {

    public boolean saveRestaurant(Restaurant restaurant) {

        Transaction transaction = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            session.persist(restaurant);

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

    public boolean updateRestaurant(Restaurant restaurant) {

        Transaction transaction = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            session.merge(restaurant);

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

    public Restaurant getRestaurantById(int restaurantId) {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            return session.get(Restaurant.class, restaurantId);

        } catch (Exception e) {

            e.printStackTrace();

            return null;
        }
    }

    public List<Restaurant> getAllRestaurants() {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            Query<Restaurant> query = session.createQuery(
                    "FROM Restaurant ORDER BY rating DESC",
                    Restaurant.class);

            return query.list();

        } catch (Exception e) {

            e.printStackTrace();

            return Collections.emptyList();
        }
    }

    public List<Restaurant> getAllActiveRestaurants() {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            Query<Restaurant> query = session.createQuery(
                    "FROM Restaurant WHERE isActive = true ORDER BY rating DESC",
                    Restaurant.class);

            return query.list();

        } catch (Exception e) {

            e.printStackTrace();

            return Collections.emptyList();
        }
    }

    public List<Restaurant> getAllDineInRestaurants() {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            Query<Restaurant> query = session.createQuery(
                    "FROM Restaurant WHERE isActive = true AND offersDineIn = true ORDER BY rating DESC",
                    Restaurant.class);

            return query.list();

        } catch (Exception e) {

            e.printStackTrace();

            return Collections.emptyList();
        }
    }

    public List<Restaurant> searchRestaurant(String keyword) {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            Query<Restaurant> query = session.createQuery(
                    "FROM Restaurant WHERE isActive = true AND (" +
                    "LOWER(name) LIKE :keyword OR " +
                    "LOWER(address) LIKE :keyword OR " +
                    "LOWER(cuisine) LIKE :keyword OR " +
                    "LOWER(pincode) LIKE :keyword) " +
                    "ORDER BY rating DESC",
                    Restaurant.class);

            query.setParameter("keyword", "%" + keyword.toLowerCase() + "%");

            return query.list();

        } catch (Exception e) {

            e.printStackTrace();

            return Collections.emptyList();
        }
    }

    public boolean deactivateRestaurant(int restaurantId) {

        Transaction transaction = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            Restaurant restaurant = session.get(Restaurant.class, restaurantId);

            if (restaurant == null) {
                return false;
            }

            restaurant.setActive(false);

            session.merge(restaurant);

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

    public Long getRestaurantCount() {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            Query<Long> query = session.createQuery(
                    "SELECT COUNT(r) FROM Restaurant r",
                    Long.class);

            return query.uniqueResult();

        } catch (Exception e) {

            e.printStackTrace();

            return 0L;
        }
    }
}