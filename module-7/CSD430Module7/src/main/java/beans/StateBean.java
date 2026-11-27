package beans;

/**
 * Author: Sheridan Dela Cruz
 * Course: CSD430
 * Module: 7.2
 * Date: November 27, 2026
 * 
 * Description: This JavaBean stores data from the sheridanstatesdata table.
 */

public class StateBean {

    private int stateId;
    private String stateName;
    private String capital;
    private String abbreviation;
    private long population;
    private String region;

    /**
     * Default constructor required for JavaBeans.
     */
    public StateBean() {
    }

    // Getter and Setter for stateId
    public int getStateId() {
        return stateId;
    }

    public void setStateId(int stateId) {
        this.stateId = stateId;
    }

    // Getter and Setter for stateName
    public String getStateName() {
        return stateName;
    }

    public void setStateName(String stateName) {
        this.stateName = stateName;
    }

    // Getter and Setter for capital
    public String getCapital() {
        return capital;
    }

    public void setCapital(String capital) {
        this.capital = capital;
    }

    // Getter and Setter for abbreviation
    public String getAbbreviation() {
        return abbreviation;
    }

    public void setAbbreviation(String abbreviation) {
        this.abbreviation = abbreviation;
    }

    // Getter and Setter for population
    public long getPopulation() {
        return population;
    }

    public void setPopulation(long population) {
        this.population = population;
    }

    // Getter and Setter for region
    public String getRegion() {
        return region;
    }

    public void setRegion(String region) {
        this.region = region;
    }
}