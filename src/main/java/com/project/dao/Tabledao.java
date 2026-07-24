package com.project.dao;

import java.util.Collections;
import java.util.Date;
import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import com.project.Entities.RestaurantTable;
import com.project.util.HibernateUtil;

public class Tabledao {

    public boolean saveTable(RestaurantTable table) {

        Transaction transaction = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            session.persist(table);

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

    public boolean updateTable(RestaurantTable table) {

        Transaction transaction = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            session.merge(table);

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

    public RestaurantTable getTableById(int tableId) {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            return session.get(RestaurantTable.class, tableId);

        } catch (Exception e) {

            e.printStackTrace();

            return null;
        }
    }

    public List<RestaurantTable> getFreeTablesByRestaurant(int restaurantId) {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            Query<RestaurantTable> query = session.createQuery(
                    "FROM RestaurantTable WHERE restaurant.restaurantId = :rid AND status = 'FREE' ORDER BY tableNumber ASC",
                    RestaurantTable.class);

            query.setParameter("rid", restaurantId);

            return query.list();

        } catch (Exception e) {

            e.printStackTrace();

            return Collections.emptyList();
        }
    }

    public List<RestaurantTable> getAllTablesByRestaurant(int restaurantId) {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            Query<RestaurantTable> query = session.createQuery(
                    "FROM RestaurantTable WHERE restaurant.restaurantId = :rid ORDER BY tableNumber ASC",
                    RestaurantTable.class);

            query.setParameter("rid", restaurantId);

            return query.list();

        } catch (Exception e) {

            e.printStackTrace();

            return Collections.emptyList();
        }
    }

    public boolean bookTable(int tableId, Date reservedUntil) {

        Transaction transaction = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            RestaurantTable table = session.get(RestaurantTable.class, tableId);

            if (table == null) {
                return false;
            }

            table.setStatus("RESERVED");
            table.setReservedUntil(reservedUntil);

            session.merge(table);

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

    public boolean releaseTable(int tableId) {

        Transaction transaction = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            RestaurantTable table = session.get(RestaurantTable.class, tableId);

            if (table == null) {
                return false;
            }

            table.setStatus("FREE");
            table.setReservedUntil(null);

            session.merge(table);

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

    public boolean deleteTable(int tableId) {

        Transaction transaction = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            RestaurantTable table = session.get(RestaurantTable.class, tableId);

            if (table == null) {
                return false;
            }

            session.remove(table);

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
}