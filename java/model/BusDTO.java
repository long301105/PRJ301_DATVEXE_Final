/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author Tung Nguyen
 */
public class BusDTO {
    private int bus_id;
    private String license_plate;
    private String bus_name;
    private String bus_type;
    private int total_seats;
    private String status;

    public BusDTO() {
    }

    public BusDTO(int bus_id, String license_plate, String bus_name, String bus_type, int total_seats, String status) {
        this.bus_id = bus_id;
        this.license_plate = license_plate;
        this.bus_name = bus_name;
        this.bus_type = bus_type;
        this.total_seats = total_seats;
        this.status = status;
    }

    public BusDTO(String license_plate, String bus_name, String bus_type, int total_seats, String status) {
        this.license_plate = license_plate;
        this.bus_name = bus_name;
        this.bus_type = bus_type;
        this.total_seats = total_seats;
        this.status = status;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public int getBus_id() {
        return bus_id;
    }

    public void setBus_id(int bus_id) {
        this.bus_id = bus_id;
    }

    public String getLicense_plate() {
        return license_plate;
    }

    public void setLicense_plate(String license_plate) {
        this.license_plate = license_plate;
    }

    public String getBus_name() {
        return bus_name;
    }

    public void setBus_name(String bus_name) {
        this.bus_name = bus_name;
    }

    public String getBus_type() {
        return bus_type;
    }

    public void setBus_type(String bus_type) {
        this.bus_type = bus_type;
    }

    public int getTotal_seats() {
        return total_seats;
    }

    public void setTotal_seats(int total_seats) {
        this.total_seats = total_seats;
    }
    
    
}
