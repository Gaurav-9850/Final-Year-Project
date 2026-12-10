package com.hospital;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.connection.Dbconn;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.PrintWriter;
import java.sql.Blob;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
/**
 * Servlet implementation class emergency_location
 */
@WebServlet("/emergency_location")
public class emergency_location extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private static final int BUFFER_SIZE = 4096;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public emergency_location() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		try {

			String Username = "";
			String id = request.getParameter("D_id");
			Connection con = Dbconn.conn();
			String sql1 = "SELECT * FROM tblguest where G_ID = ?";
			PreparedStatement stt1 = con.prepareStatement(sql1);
			stt1.setString(1, id);

			ResultSet result1 = stt1.executeQuery();
			if (result1.next()) {
				// gets file name and file blob data
				String fileName = result1.getString("File_Name");
				Blob blob = result1.getBlob("Photo_Data");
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
		String D_ID=request.getParameter("D_ID");
		PrintWriter pw = response.getWriter();
		try {
			Connection conn = Dbconn.conn();
			Statement st = conn.createStatement();
			String Patient_Status = "Accept";
				st.executeUpdate("update tblguest set Patient_Status='"
						+ Patient_Status
						+ "' where G_ID='"
						+ D_ID
						+ "'");
			

			pw.println("<script> alert('Patient Admitted Successfully');</script>");
			RequestDispatcher rd = request
					.getRequestDispatcher("/H_Emergency_Location_DataPage.jsp");
			rd.include(request, response);

		} catch (Exception ex) {
			System.out.println(ex);
		}
	}

}
