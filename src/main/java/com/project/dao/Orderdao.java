package com.project.dao;

import java.util.Collections;
import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import com.project.Entities.CustomerOrder;
import com.project.Entities.OrderItem;
import com.project.Entities.User;
import com.project.util.HibernateUtil;

public class Orderdao {

    public boolean saveOrder(CustomerOrder order) {

        Transaction transaction = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            session.persist(order);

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

    public boolean placeOrder(CustomerOrder order, List<OrderItem> orderItems) {

        Transaction transaction = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            session.persist(order);

            for (OrderItem item : orderItems) {
                item.setOrder(order);
                session.persist(item);
            }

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

    public boolean updateOrder(CustomerOrder order) {

        Transaction transaction = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            session.merge(order);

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

    public CustomerOrder getOrderById(int orderId) {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            return session.get(CustomerOrder.class, orderId);

        } catch (Exception e) {

            e.printStackTrace();

            return null;
        }
    }

    public List<CustomerOrder> getOrdersByCustomer(User customer) {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            Query<CustomerOrder> query = session.createQuery(
                    "FROM CustomerOrder WHERE customer.userId = :uid ORDER BY orderDate DESC",
                    CustomerOrder.class);

            query.setParameter("uid", customer.getUserId());

            return query.list();

        } catch (Exception e) {

            e.printStackTrace();

            return Collections.emptyList();
        }
    }

    public List<CustomerOrder> getOrdersByDeliveryBoy(User deliveryBoy) {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            Query<CustomerOrder> query = session.createQuery(
                    "FROM CustomerOrder WHERE assignedDeliveryBoy.userId = :uid ORDER BY orderDate DESC",
                    CustomerOrder.class);

            query.setParameter("uid", deliveryBoy.getUserId());

            return query.list();

        } catch (Exception e) {

            e.printStackTrace();

            return Collections.emptyList();
        }
    }

    public List<CustomerOrder> getPendingDeliveryOrders() {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            Query<CustomerOrder> query = session.createQuery(
                    "FROM CustomerOrder WHERE assignedDeliveryBoy IS NULL AND status='PREPARING' ORDER BY orderDate DESC",
                    CustomerOrder.class);

            return query.list();

        } catch (Exception e) {

            e.printStackTrace();

            return Collections.emptyList();
        }
    }

    public boolean assignDeliveryBoy(int orderId, User deliveryBoy) {

        Transaction transaction = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            CustomerOrder order = session.get(CustomerOrder.class, orderId);

            if (order == null) {
                return false;
            }

            order.setAssignedDeliveryBoy(deliveryBoy);

            session.merge(order);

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

    public boolean updateOrderStatus(int orderId, String status) {

        Transaction transaction = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            CustomerOrder order = session.get(CustomerOrder.class, orderId);

            if (order == null) {
                return false;
            }

            order.setStatus(status);

            session.merge(order);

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

    public List<CustomerOrder> getAllOrders() {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            Query<CustomerOrder> query = session.createQuery(
                    "FROM CustomerOrder ORDER BY orderDate DESC",
                    CustomerOrder.class);

            return query.list();

        } catch (Exception e) {

            e.printStackTrace();

            return Collections.emptyList();
        }
    }

    public Long getOrderCount() {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            Query<Long> query = session.createQuery(
                    "SELECT COUNT(o) FROM CustomerOrder o",
                    Long.class);

            return query.uniqueResult();

        } catch (Exception e) {

            e.printStackTrace();

            return 0L;
        }
    }
}