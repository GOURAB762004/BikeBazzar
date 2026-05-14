
package newpackage;


public class BikeComparison {
    private String bike1Name, bike1Image, brand1;
    private String bike2Name, bike2Image, brand2;
    private String label;

    private int engine1, engine2;
    private int torque1, torque2;
    private int weight1, weight2;
    private int mileage1, mileage2;
    private int power1, power2;
    private String brakes1, brakes2;
    private String description1, description2;

    public BikeComparison() {}

    public BikeComparison(String brand1, String bike1Name, String bike1Image,
                          String brand2, String bike2Name, String bike2Image,
                          String label,
                          int engine1, int engine2,
                          int torque1, int torque2,
                          int weight1, int weight2,
                          int mileage1, int mileage2,
                          int power1, int power2,
                          String brakes1, String brakes2,
                          String description1, String description2) {
        this.brand1 = brand1;
        this.bike1Name = bike1Name;
        this.bike1Image = bike1Image;
        this.brand2 = brand2;
        this.bike2Name = bike2Name;
        this.bike2Image = bike2Image;
        this.label = label;
        this.engine1 = engine1;
        this.engine2 = engine2;
        this.torque1 = torque1;
        this.torque2 = torque2;
        this.weight1 = weight1;
        this.weight2 = weight2;
        this.mileage1 = mileage1;
        this.mileage2 = mileage2;
        this.power1 = power1;
        this.power2 = power2;
        this.brakes1 = brakes1;
        this.brakes2 = brakes2;
        this.description1 = description1;
        this.description2 = description2;
    }

    // Getters
    public String getBike1Name() { return bike1Name; }
    public String getBike1Image() { return bike1Image; }
    public String getBrand1() { return brand1; }
    public String getBike2Name() { return bike2Name; }
    public String getBike2Image() { return bike2Image; }
    public String getBrand2() { return brand2; }
    public String getLabel() { return label; }

    public int getEngine1() { return engine1; }
    public int getEngine2() { return engine2; }
    public int getTorque1() { return torque1; }
    public int getTorque2() { return torque2; }
    public int getWeight1() { return weight1; }
    public int getWeight2() { return weight2; }
    public int getMileage1() { return mileage1; }
    public int getMileage2() { return mileage2; }
    public int getPower1() { return power1; }
    public int getPower2() { return power2; }
    public String getBrakes1() { return brakes1; }
    public String getBrakes2() { return brakes2; }
    public String getDescription1() { return description1; }
    public String getDescription2() { return description2; }
}