 package com.project.util;

 import java.util.Properties;
 import jakarta.mail.Session;
 import jakarta.mail.Message;
 import jakarta.mail.PasswordAuthentication;
 import jakarta.mail.Transport;
 import jakarta.mail.internet.InternetAddress;
 import jakarta.mail.internet.MimeMessage;

 public class Otpprovider {

     public static void Sendemailotp(String recipientEmail, String otpCode) {
         String hostString = "smtp.gmail.com";
         
         // Ensure you use your FRESH 16-character App Password here (NO SPACES)
         final String systemEmail = "restaurant8995@gmail.com";
         final String appPassword = "gitm hioo vrzp dsex"; 

         Properties propertiesProps = new Properties();
         propertiesProps.put("mail.smtp.auth", "true");
         propertiesProps.put("mail.smtp.starttls.enable", "true");
         propertiesProps.put("mail.smtp.host", hostString);
         propertiesProps.put("mail.smtp.port", "587");
         
         propertiesProps.put("mail.smtp.connectiontimeout", "5000");
         propertiesProps.put("mail.smtp.timeout", "5000");

         Session sessionSession = Session.getInstance(propertiesProps, new jakarta.mail.Authenticator() {
             @Override
             protected PasswordAuthentication getPasswordAuthentication() {
                 return new PasswordAuthentication(systemEmail, appPassword);
             }
         });

         sessionSession.setDebug(true);

         try {
             Message messageInstance = new MimeMessage(sessionSession);
             messageInstance.setFrom(new InternetAddress(systemEmail, "Bitesync"));
             messageInstance.setRecipients(Message.RecipientType.TO, InternetAddress.parse(recipientEmail));
              
             messageInstance.setSubject(otpCode + " is your Bitesync verification code");
  
             String htmlBody = "<div style=\"font-family: 'Segoe UI', Arial, sans-serif; max-width: 500px; margin: 0 auto; padding: 20px; border: 1px solid #eef2f5; border-radius: 8px; background-color: #ffffff;\">"
                             + "  <div style=\"text-align: center; margin-bottom: 25px;\">"
                             + "    <h2 style=\"color: #e74c3c; margin: 0; font-size: 26px; font-weight: 800;\">Bitesync</h2>"
                             + "    <p style=\"color: #7f8c8d; margin: 5px 0 0 0; font-size: 13px;\">" + otpCode + " is your Bitesync verification code</p>"
                             + "  </div>"
                             + "  <div style=\"text-align: center; padding: 15px; background-color: #f9f9f9; border-radius: 6px; margin-bottom: 20px;\">"
                             + "    <h3 style=\"margin: 0; font-size: 24px; color: #2c3e50; letter-spacing: 2px;\">" + otpCode + "</h3>"
                             + "  </div>"
                             + "  <div style=\"border-top: 1px solid #eef2f5; padding-top: 15px; text-align: center;\">"
                             + "    <p style=\"font-size: 11px; color: #cca1a1; margin: 4px 0 0 0;\">Station Road, Barshi, India</p>"
                             + "  </div>"
                             + "</div>";

             messageInstance.setContent(htmlBody, "text/html; charset=utf-8");
             Transport.send(messageInstance);
             System.out.println("[Email channel] Rich HTML mail dispatched successfully to: " + recipientEmail);
         } catch (Exception e) {
             System.out.println("[Email channel] Error encountered during dispatch:");
             e.printStackTrace();
         }
     }

     public static void Sendsmsotp(String targetMobile, String otpCode) {
         System.out.println("[Sms channel] SMS feature skipped; routing directly via email channel context.");
     }
 }