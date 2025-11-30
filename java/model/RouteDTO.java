package model;

public class RouteDTO {
    private int route_id;
    private int departure;
    private int destination;
    private float distance_km;

    public RouteDTO() {
    }

    public RouteDTO(int route_id, int departure, int destination, float distance_km) {
        this.route_id = route_id;
        this.departure = departure;
        this.destination = destination;
        this.distance_km = distance_km;
    }

    public RouteDTO(int departure, int destination, float distance_km) {
        this.departure = departure;
        this.destination = destination;
        this.distance_km = distance_km;
    }
    
    

    public int getRoute_id() {
        return route_id;
    }

    public void setRoute_id(int route_id) {
        this.route_id = route_id;
    }

    public int getDeparture() {
        return departure;
    }

    public void setDeparture(int departure) {
        this.departure = departure;
    }

    public int getDestination() {
        return destination;
    }

    public void setDestination(int destination) {
        this.destination = destination;
    }

    public float getDistance_km() {
        return distance_km;
    }

    public void setDistance_km(float distance_km) {
        this.distance_km = distance_km;
    }

   
}
