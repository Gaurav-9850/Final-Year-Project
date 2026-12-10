package com.Patient;

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.PrintWriter;
import java.sql.Blob;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import com.connection.Dbconn;

/**
 * Servlet implementation class user_documents
 */
@WebServlet("/user_documents")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 50, // 50MB
maxFileSize = 1024 * 2048 * 100, // 100 MB

maxRequestSize = 1024 * 2048 * 1000)
public class user_documents extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private static final int BUFFER_SIZE = 4096;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public user_documents() {
        super();
        // TODO Auto-generated constructor stub
    }
    String getFileName(Part filePart) {
		for (String cd : filePart.getHeader("content-disposition").split(";")) {
			if (cd.trim().startsWith("filename")) {
				String fileName = cd.substring(cd.indexOf('=') + 1).trim()
						.replace("\"", "");
				return fileName.substring(fileName.lastIndexOf('/') + 1)
						.substring(fileName.lastIndexOf('\\') + 1);
				// return cd.substring(cd.indexOf('=') + 1).trim().replace("\"",
				// "") ;
			}

		}

		return null;

	}
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		try {

			String Username = "";
			String id = request.getParameter("D_id");
			Connection con = Dbconn.conn();
			String sql1 = "SELECT * FROM tbldoctor_documents where id = ?";
			PreparedStatement stt1 = con.prepareStatement(sql1);
			stt1.setString(1, id);

			ResultSet result1 = stt1.executeQuery();
			if (result1.next()) {
				// gets file name and file blob data
				String fileName = result1.getString("File_Name_Data");
				Blob blob = result1.getBlob("documents_data");
				InputStream inputStream = blob.getBinaryStream();
				int fileLength = inputStream.available();

				System.out.println("fileLength = " + fileLength);

				ServletContext context = getServletContext();

				// sets MIME type for the file download
				String mimeType = context.getMimeType(fileName);
				if (mimeType == null) {
					mimeType = "application/octet-stream";
				}

				// set content properties and header attributes for the response
				response.setContentType(mimeType);
				response.setContentLength(fileLength);
				String headerKey = "Content-Disposition";
				String headerValue = String.format(
						"attachment; filename=\"%s\"", fileName);
				response.setHeader(headerKey, headerValue);

				// writes the file to the client
				OutputStream outStream = response.getOutputStream();

				byte[] buffer = new byte[BUFFER_SIZE];
				int bytesRead = -1;

				while ((bytesRead = inputStream.read(buffer)) != -1) {
					outStream.write(buffer, 0, bytesRead);
				}

				inputStream.close();
				outStream.close();
			} else {
				// no file found
				// response.getWriter().print("File not found for the id: " +
				// fileName);
			}
		} catch (Exception ex) {
			ex.printStackTrace();
			response.getWriter().print("SQL Error: " + ex.getMessage());
		}
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		PrintWriter pw = response.getWriter();
		InputStream inputStream = null;
		Connection con;
		String Did=request.getParameter("id");
		Part filePart = request.getPart("file1");
		HttpSession session = request.getSession(true);
		String UEmail_ID = (String) session.getAttribute("Email_Id");
		String Full_Name = (String) session.getAttribute("Full_Name");
		String Mobile = (String) session.getAttribute("Mobile");
		String fileName = getFileName(filePart);
		long size = filePart.getSize();
		inputStream = filePart.getInputStream();
		System.out.print("File" + filePart);
		System.out.print("\nFileName:-" + fileName);
		System.out.print("\nFileSize:-" + size);
		
		try {
			DateTimeFormatter dtf = DateTimeFormatter.ofPattern("yyyy/MM/dd HH:mm:ss");  
			   LocalDateTime now = LocalDateTime.now();  
			   System.out.println(dtf.format(now));  
			   String Date_And_Time=dtf.format(now);
			con = Dbconn.conn();
			String sql = "INSERT INTO tbluser_documents(user_email_ID,User_Name,User_Mobile_No,File_Name_Data,DateTime_Data,documents_data,doctor_email_ID) values (?,?,?,?,?,?,?)";
			PreparedStatement statement = con.prepareStatement(sql);
			statement.setString(1,UEmail_ID);
			statement.setString(2,Full_Name);
			statement.setString(3,Mobile);
			statement.setString(4, fileName);
			statement.setString(5, Date_And_Time);
			statement.setBlob(6, inputStream);
			statement.setString(7, Did);
			
			
			statement.executeUpdate();
			
			pw.println("<html><script>alert('File Uploaded Sucessfully');</script><body>");
			pw.println("");
			pw.println("</body></html>");
			RequestDispatcher rd = request
					.getRequestDispatcher("/User_Upload_Patient_infoPage.jsp");
			rd.include(request, response);

		} catch (Exception e) {
			System.out.println(e);
		}
	}

}
