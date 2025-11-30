/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import model.TicketDTO;
import utils.DBUtils;

/**
 *
 * @author Tung Nguyen
 */
public class TicketDAO {

    public TicketDAO() {
    }

    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;

//    public boolean createTicket(TicketDTO ticket) {
//        boolean isCreated = false;
//        String sql = "INSERT INTO [dbo].[Tickets] (BookingID, ScheduleSeatID, PassengerName, PassengerPhone, TicketCode, Status) VALUES (?, ?, ?, ?, ?, ?)";
//        
//        try {
//            conn = DBUtils.getConnection();
//            ps = conn.prepareStatement(sql);
//            ps.setInt(1, 0);
//            ps.setInt(2, 0);
//            ps.setString(3, 0);
//            ps.setString(4, 0);
//            ps.setString(5, 0);
//            ps.setString(6, 0);
//            
//            int rowAffected = ps.executeUpdate();
//            isCreated = rowAffected > 0;
//        } catch (Exception e) {
//        } finally {
//        }
//        return isCreated;
//    }
}
