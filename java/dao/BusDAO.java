/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import model.BusDTO;
import utils.DBUtils;

/**
 *
 * @author Tung Nguyen
 */
public class BusDAO {

    public BusDAO() {
    }
    
    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    
    private static final String GET_ALL = "SELECT * FROM [dbo].[Bus]";
    private static final String CREATE = "INSERT INTO [dbo].[Bus] ([license_plate],[bus_name],[bus_type],[total_seats],[status]) VALUES (?,?,?,?,?)";
    private static final String UPDATE = "UPDATE [dbo].[Bus] SET [status] = ? WHERE [license_plate] = ?";
    
    public List<BusDTO> getAllBus(){
        List<BusDTO> busList = new ArrayList<>();
        BusDTO bus = null;
        
        String sql = GET_ALL + " ORDER BY [bus_name] DESC";
        try {
            conn = DBUtils.getConnection();
            ps = conn.prepareStatement(sql);
            rs = ps.executeQuery();
            
            while(rs.next()){
                bus = new BusDTO();
                bus.setBus_id(rs.getInt("bus_id"));
                bus.setLicense_plate(rs.getString("license_plate"));
                bus.setBus_name(rs.getString("bus_name"));
                bus.setBus_type(rs.getString("bus_type"));
                bus.setTotal_seats(rs.getInt("total_seats"));
                bus.setStatus(rs.getString("status"));
                
                busList.add(bus);
            }
        } catch (Exception e) {
            System.out.println("Error in get all bus: "+e.getMessage());
        } finally {
            DBUtils.closeResources(conn, ps, rs);
        }
        return busList;
    }
    
    public List<BusDTO> getBusByNameNStatus(String name, String status){
        List<BusDTO> busList = new ArrayList<>();
        BusDTO bus = null;
        
        String sql = GET_ALL + " WHERE bus_name LIKE ? AND status = ?";
        try {
            conn = DBUtils.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setString(1, "%"+name+"%");
            ps.setString(2, status);
            rs = ps.executeQuery();
            
            while(rs.next()){
                bus = new BusDTO();
                bus.setBus_id(rs.getInt("bus_id"));
                bus.setLicense_plate(rs.getString("license_plate"));
                bus.setBus_name(rs.getString("bus_name"));
                bus.setBus_type(rs.getString("bus_type"));
                bus.setTotal_seats(rs.getInt("total_seats"));
                bus.setStatus(rs.getString("status"));
                
                busList.add(bus);
            }
        } catch (Exception e) {
            System.out.println("Error in get bus by name and status: "+e.getMessage());
        } finally {
            DBUtils.closeResources(conn, ps, rs);
        }
        return busList;
    }
    
    public List<BusDTO> getBusByStatus(String status){
        List<BusDTO> busList = new ArrayList<>();
        BusDTO bus = null;
        
        String sql = GET_ALL + " WHERE status = ? ORDER BY [bus_name] DESC";
        try {
            conn = DBUtils.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setString(1, status);
            rs = ps.executeQuery();
            
            while(rs.next()){
                bus = new BusDTO();
                bus.setBus_id(rs.getInt("bus_id"));
                bus.setLicense_plate(rs.getString("license_plate"));
                bus.setBus_name(rs.getString("bus_name"));
                bus.setBus_type(rs.getString("bus_type"));
                bus.setTotal_seats(rs.getInt("total_seats"));
                bus.setStatus(rs.getString("status"));
                
                busList.add(bus);
            }
        } catch (Exception e) {
            System.out.println("Error in get bus by status: "+e.getMessage());
        } finally {
            DBUtils.closeResources(conn, ps, rs);
        }
        return busList;
    }
    
    public BusDTO getBusByPlate(String plate){
        BusDTO bus = null;
        
        String sql = GET_ALL + " WHERE license_plate = ?";
        try {
            conn = DBUtils.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setString(1, plate);
            rs = ps.executeQuery();
            
            if(rs.next()){
                bus = new BusDTO();
                bus.setBus_id(rs.getInt("bus_id"));
                bus.setLicense_plate(rs.getString("license_plate"));
                bus.setBus_name(rs.getString("bus_name"));
                bus.setBus_type(rs.getString("bus_type"));
                bus.setTotal_seats(rs.getInt("total_seats"));
                bus.setStatus(rs.getString("status"));
            }
        } catch (Exception e) {
            System.out.println("Error in get bus by plate: "+e.getMessage());
        } finally {
            DBUtils.closeResources(conn, ps, rs);
        }
        return bus;
    }
    
    public boolean addBus(BusDTO newBus){
        boolean isSuccess = false;
        
        try {
            conn = DBUtils.getConnection();
            ps = conn.prepareStatement(CREATE);
            ps.setString(1, newBus.getLicense_plate());
            ps.setString(2, newBus.getBus_name());
            ps.setString(3, newBus.getBus_type());
            ps.setInt(4, newBus.getTotal_seats());
            ps.setString(5, newBus.getStatus());
            
            int rowAffected = ps.executeUpdate();
            isSuccess = rowAffected > 0;
        } catch (Exception e) {
            System.out.println("Error in addBus: "+e.getMessage());
        } finally {
            DBUtils.closeResources(conn, ps);
        }
        
        return isSuccess;
    }

    public boolean updateStatusByPlate(String plate, String status) {
        boolean isUpdated = false;
        try {
            conn = DBUtils.getConnection();
            ps = conn.prepareStatement(UPDATE);
            ps.setString(1, status);
            ps.setString(2, plate);
            
            int rowAffected = ps.executeUpdate();
            isUpdated = rowAffected > 0;
        } catch (Exception e) {
            System.out.println("Error updating status: " + e.getMessage());
        } finally {
            DBUtils.closeResources(conn, ps);
        }
        
        return isUpdated;
    }
    
}
