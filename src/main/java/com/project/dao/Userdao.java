 package com.project.dao;
import org.hibernate.query.Query;  
import org.hibernate.Session;
import org.hibernate.Transaction;
import com.project.Entities.User;
import com.project.util.HibernateUtil;
public class Userdao {
	
	public boolean updateUser(User Userinstance) {

	    Transaction Transactiontransaction = null;

	    try (Session Sessionsession = HibernateUtil.getSessionFactory().openSession()) {

	        Transactiontransaction = Sessionsession.beginTransaction();

	        Sessionsession.merge(Userinstance);

	        Transactiontransaction.commit();

	        return true;

	    } catch (Exception E) {

	        if (Transactiontransaction != null) {
	            Transactiontransaction.rollback();
	        }

	        E.printStackTrace();

	        return false;
	    }
	}
	
    public boolean Registeruser(User Userinstance) {
        Session Sessionsession = null;
        Transaction Transactiontransaction = null;
        try {
            Sessionsession = HibernateUtil.getSessionFactory().openSession();
            Transactiontransaction = Sessionsession.beginTransaction();
            Sessionsession.save(Userinstance);
            // Set creation timestamp if not already set
            if (Userinstance.getCreatedAt() == null) {
                Userinstance.setCreatedAt(new java.util.Date());
            }
            Transactiontransaction.commit();
            return true;
        } 
        catch (Exception E) {
        	
            System.out.println("error");
            
            E.printStackTrace();
            if (Transactiontransaction != null) {
            	
                Transactiontransaction.rollback();
            }
            return false;
        } 
        
        finally {
            if (Sessionsession != null) {
                Sessionsession.close();
            }
        }
    }
  
    public User Logincheck(String login) {

        try (Session session = HibernateUtil.getSessionFactory().openSession()) {

            Query<User> query = session.createQuery(
                    "FROM User WHERE (username = :login OR emailId = :login) AND isActive = true",
                    User.class);

            query.setParameter("login", login);

            return query.uniqueResult();

        } catch (Exception e) {

            e.printStackTrace();

            return null;
        }
    }
    public Long getUserCount() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Long> query = session.createQuery("SELECT count(u) FROM User u", Long.class);
            return query.uniqueResult();
        } catch (Exception e) {
            e.printStackTrace();
            return 0L;
        }
    }
    
    public User getUserByEmail(String Emailparameter) {

        try (Session Sessionsession = HibernateUtil.getSessionFactory().openSession()) {

            Query<User> Queryquery = Sessionsession.createQuery(
                    "FROM User WHERE emailId = :email AND isActive = true",
                    User.class);

            Queryquery.setParameter("email", Emailparameter);

            return Queryquery.uniqueResult();

        } catch (Exception E) {

            E.printStackTrace();

            return null;
        }
    }
    
    public User LogincheckByUsernameOrEmail(String Loginparameter) {

        try (Session Sessionsession = HibernateUtil.getSessionFactory().openSession()) {

            Query<User> Queryquery = Sessionsession.createQuery(
                    "FROM User WHERE (username = :login OR emailId = :login) AND isActive = true",
                    User.class);

            Queryquery.setParameter("login", Loginparameter);

            return Queryquery.uniqueResult();

        } catch (Exception E) {

            E.printStackTrace();

            return null;
        }
    }
}
