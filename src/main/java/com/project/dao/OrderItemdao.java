 package com.project.dao;

import java.util.Collections;
import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import com.project.Entities.OrderItem;
import com.project.util.HibernateUtil;

public class OrderItemdao {

    public boolean saveOrderItem(OrderItem item) {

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

    public boolean updateOrderItem(OrderItem item) {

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

    public OrderItem getOrderItemById(int orderItemId) {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            return session.get(OrderItem.class, orderItemId);

        } catch (Exception e) {

            e.printStackTrace();

            return null;
        }
    }

    public List<OrderItem> getOrderItemsByOrder(int orderId) {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            Query<OrderItem> query = session.createQuery(
                    "FROM OrderItem WHERE order.orderId = :oid ORDER BY orderItemId",
                    OrderItem.class);

            query.setParameter("oid", orderId);

            return query.list();

        } catch (Exception e) {

            e.printStackTrace();

            return Collections.emptyList();
        }
    }
}