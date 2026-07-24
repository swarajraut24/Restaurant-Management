package com.project.dao;

import java.util.Collections;
import java.util.List;

import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;

import com.project.Entities.Address;
import com.project.Entities.User;
import com.project.util.HibernateUtil;

public class AddressDao {

    public boolean saveAddress(Address address) {

        Transaction transaction = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            session.persist(address);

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

    public boolean updateAddress(Address address) {

        Transaction transaction = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            session.merge(address);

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

    public Address getAddressById(int addressId) {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            return session.get(Address.class, addressId);

        } catch (Exception e) {

            e.printStackTrace();

            return null;
        }
    }

    public List<Address> getAddressesByUser(User user) {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            Query<Address> query = session.createQuery(
                    "FROM Address WHERE user.userId = :uid",
                    Address.class);

            query.setParameter("uid", user.getUserId());

            return query.list();

        } catch (Exception e) {

            e.printStackTrace();

            return Collections.emptyList();
        }
    }

    public boolean deleteAddress(int addressId) {

        Transaction transaction = null;

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            transaction = session.beginTransaction();

            Address address = session.get(Address.class, addressId);

            if (address == null) {
                return false;
            }

            session.remove(address);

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