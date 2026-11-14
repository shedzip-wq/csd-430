/**
 * Sheridan Dela Cruz
 * November 13, 2026
 * Module 4.2
 * 
 * TravelBean stores information about European destinations
 * that have been visited. This bean is used by the JSP page
 * to hold travel data and display it in an HTML table.
 *
 */

package beans;

import java.io.Serializable;

public class TravelBean implements Serializable {

    /**
     * Name of the destination city.
     */
    private String destination;

    /**
     * Country where the destination is located.
     */
    private String country;

    /**
     * Famous landmark associated with the destination.
     */
    private String landmark;

    /**
     * Year the destination was visited.
     */
    private String yearVisited;

    /**
     * Favorite local food enjoyed during the trip.
     */
    private String favoriteFood;

    /**
     * Default constructor for TravelBean.
     */
    public TravelBean() {
    }

    /**
     * Returns the destination name.
     * @return destination
     */
    public String getDestination() {
        return destination;
    }

    /**
     * Sets the destination name.
     * @param destination city name
     */
    public void setDestination(String destination) {
        this.destination = destination;
    }

    /**
     * Returns the country.
     * @return country
     */
    public String getCountry() {
        return country;
    }

    /**
     * Sets the country.
     * @param country country name
     */
    public void setCountry(String country) {
        this.country = country;
    }

    /**
     * Returns the landmark.
     * @return landmark
     */
    public String getLandmark() {
        return landmark;
    }

    /**
     * Sets the landmark.
     * @param landmark landmark name
     */
    public void setLandmark(String landmark) {
        this.landmark = landmark;
    }

    /**
     * Returns the year visited.
     * @return year visited
     */
    public String getYearVisited() {
        return yearVisited;
    }

    /**
     * Sets the year visited.
     * @param yearVisited year of travel
     */
    public void setYearVisited(String yearVisited) {
        this.yearVisited = yearVisited;
    }

    /**
     * Returns the favorite food.
     * @return favorite food
     */
    public String getFavoriteFood() {
        return favoriteFood;
    }

    /**
     * Sets the favorite food.
     * @param favoriteFood local food name
     */
    public void setFavoriteFood(String favoriteFood) {
        this.favoriteFood = favoriteFood;
    }
}