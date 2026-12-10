package com.connection;

import java.util.Properties;
import javax.mail.*;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;


public class email {
	
	
	
	public static void appointment_reject_mail(String msg,String toEmail)
	{
		String fromEmail = "blockchainproject122@gmail.com";
	       // String toEmail =  Change to recipient's email
	        String host = "smtp.gmail.com";
	        final String username = "blockchainproject122@gmail.com";
	        final String password = "utve svfa pjnc oqmf"; // Use the app password

	        Properties properties = new Properties();
	        properties.put("mail.smtp.host", host);
	        properties.put("mail.smtp.port", "587");
	        properties.put("mail.smtp.auth", "true");
	        properties.put("mail.smtp.starttls.enable", "true");

	        Session session = Session.getInstance(properties, new Authenticator() {
	            protected PasswordAuthentication getPasswordAuthentication() {
	                return new PasswordAuthentication(username, password);
	            }
	        });

	        try {
	            MimeMessage message = new MimeMessage(session);
	            message.setFrom(new InternetAddress(fromEmail));
	            message.setRecipient(Message.RecipientType.TO, new InternetAddress(toEmail));
	            message.setSubject("Appointment Request");
	            
	            message.setText(msg);

	            Transport.send(message);
	            System.out.println("Email sent successfully!");
	        } catch (MessagingException e) {
	            e.printStackTrace();
	        }
	}
	
	public static void appointment_bill_mail(String msg,String toEmail)
	{
		String fromEmail = "blockchainproject122@gmail.com";
	       // String toEmail =  Change to recipient's email
	        String host = "smtp.gmail.com";
	        final String username = "blockchainproject122@gmail.com";
	        final String password = "utve svfa pjnc oqmf"; // Use the app password

	        Properties properties = new Properties();
	        properties.put("mail.smtp.host", host);
	        properties.put("mail.smtp.port", "587");
	        properties.put("mail.smtp.auth", "true");
	        properties.put("mail.smtp.starttls.enable", "true");

	        Session session = Session.getInstance(properties, new Authenticator() {
	            protected PasswordAuthentication getPasswordAuthentication() {
	                return new PasswordAuthentication(username, password);
	            }
	        });

	        try {
	            MimeMessage message = new MimeMessage(session);
	            message.setFrom(new InternetAddress(fromEmail));
	            message.setRecipient(Message.RecipientType.TO, new InternetAddress(toEmail));
	            message.setSubject("Remaining Bill Amount");
	            
	            message.setText(msg);

	            Transport.send(message);
	            System.out.println("Email sent successfully!");
	        } catch (MessagingException e) {
	            e.printStackTrace();
	        }
	}
	public static void Forgot_Password_mail(String msg,String toEmail,String role)
	{
		String fromEmail = "sansofttechnology05@gmail.com";
	       // String toEmail =  Change to recipient's email
	        String host = "smtp.gmail.com";
	        final String username = "sansofttechnology05@gmail.com";
	        final String password = "tzca zewp jhnr gokw"; // Use the app password

	        Properties properties = new Properties();
	        properties.put("mail.smtp.host", host);
	        properties.put("mail.smtp.port", "587");
	        properties.put("mail.smtp.auth", "true");
	        properties.put("mail.smtp.starttls.enable", "true");

	        Session session = Session.getInstance(properties, new Authenticator() {
	            protected PasswordAuthentication getPasswordAuthentication() {
	                return new PasswordAuthentication(username, password);
	            }
	        });

	        try {
	            MimeMessage message = new MimeMessage(session);
	            message.setFrom(new InternetAddress(fromEmail));
	            message.setRecipient(Message.RecipientType.TO, new InternetAddress(toEmail));
	            message.setSubject("Password Reset Request "+role);
	            String m="Your Login Password\t"+msg;
	            message.setText(m);

	            Transport.send(message);
	            System.out.println("Email sent successfully!");
	        } catch (MessagingException e) {
	            e.printStackTrace();
	        }
	}
	
	
	
	
	public static void mailsend(String msg, String toEmail)
	{
		String fromEmail = "sansofttechnology05@gmail.com";
       // String toEmail =  Change to recipient's email
        String host = "smtp.gmail.com";
        final String username = "sansofttechnology05@gmail.com";
        final String password = "tzca zewp jhnr gokw"; // Use the app password

        Properties properties = new Properties();
        properties.put("mail.smtp.host", host);
        properties.put("mail.smtp.port", "587");
        properties.put("mail.smtp.auth", "true");
        properties.put("mail.smtp.starttls.enable", "true");

        Session session = Session.getInstance(properties, new Authenticator() {
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(username, password);
            }
        });

        try {
            MimeMessage message = new MimeMessage(session);
            message.setFrom(new InternetAddress(fromEmail));
            message.setRecipient(Message.RecipientType.TO, new InternetAddress(toEmail));
            message.setSubject("Insurance Claim Details");
            message.setText(msg);

            Transport.send(message);
            System.out.println("Email sent successfully!");
        } catch (MessagingException e) {
            e.printStackTrace();
        }
	}
	
	public static void main(String[] args) {
		mailsend("test", "jitusunsofttech@gmail.com");
    }

}
