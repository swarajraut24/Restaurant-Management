 package hibernateconfiguaration;

import org.hibernate.Session;
import org.hibernate.Transaction;

 
import com.project.util.HibernateUtil;

public class TestApp {

    public static void main(String[] args) {

        Session session = HibernateUtil.getSessionFactory().openSession();

        Transaction tx = session.beginTransaction();

        tx.commit();

        session.close();

        System.out.println("Data inserted successfully...");
    }
}