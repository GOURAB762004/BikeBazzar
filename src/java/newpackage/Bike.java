package newpackage;

public class Bike {
    private int id;
    private String brand;
    private String modelName;
    private String image;
    private String price;
    private String mileage;
    private String description;
    private String category;
    private int engineCC;
    private int torque;
    private int kerbWeight;
    private int power;
    private String brakes;

    public Bike() {}

    public Bike(int id, String brand, String modelName, String image, String price, String mileage,
                String description, String category, int engineCC, int torque,
                int kerbWeight, int power, String brakes) {
        this.id = id;
        this.brand = brand;
        this.modelName = modelName;
        this.image = image;
        this.price = price;
        this.mileage = mileage;
        this.description = description;
        this.category = category;
        this.engineCC = engineCC;
        this.torque = torque;
        this.kerbWeight = kerbWeight;
        this.power = power;
        this.brakes = brakes;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getBrand() { return brand; }
    public void setBrand(String brand) { this.brand = brand; }

    public String getModelName() { return modelName; }
    public void setModelName(String modelName) { this.modelName = modelName; }

    public String getImage() { return image; }
    public void setImage(String image) { this.image = image; }

    public String getPrice() { return price; }
    public void setPrice(String price) { this.price = price; }

    public String getMileage() { return mileage; }
    public void setMileage(String mileage) { this.mileage = mileage; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public int getEngineCC() { return engineCC; }
    public void setEngineCC(int engineCC) { this.engineCC = engineCC; }

    public int getTorque() { return torque; }
    public void setTorque(int torque) { this.torque = torque; }

    public int getKerbWeight() { return kerbWeight; }
    public void setKerbWeight(int kerbWeight) { this.kerbWeight = kerbWeight; }

    public int getPower() { return power; }
    public void setPower(int power) { this.power = power; }

    public String getBrakes() { return brakes; }
    public void setBrakes(String brakes) { this.brakes = brakes; }
}
