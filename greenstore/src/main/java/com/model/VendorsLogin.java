package com.model;

import java.sql.Timestamp;

public class VendorsLogin {
    private int id;
    private String Username;
    private String password;
    private String email;
    private String PANcard;
    private String companyName;
    private String phone;
    private String address;
    private String businessType;
    private String taxId;
    private String status;
    private Timestamp registrationDate;
    private String adminNotes;
    private String rejectionReason;
    private boolean permanentBlock;
    
    // ============ CONSTRUCTORS ============
    
    // Default constructor
    public VendorsLogin() {}
    
    // Login constructor
    public VendorsLogin(String Username, String password) {
        this.Username = Username;
        this.password = password;
    }
    
    // Basic registration constructor
    public VendorsLogin(String Username,String email,String password,String PANcard,String companyName, String phone) {
        this.Username = Username;
        this.email = email;
        this.password = password;
        this.PANcard=PANcard;
        this.companyName = companyName;
        this.phone = phone;
    }
    
    // Full registration constructor
    public VendorsLogin(String Username, String email, String password, String PANcard,String companyName, 
                       String phone, String address, String businessType, String taxId) {
        this.Username = Username;
        this.email = email;
        this.password = password;
        this.PANcard=PANcard;
        this.companyName = companyName;
        this.phone = phone;
        this.address = address;
        this.businessType = businessType;
        this.taxId = taxId;
    }
    
    // Complete constructor with all fields
    public VendorsLogin(int id, String Username, String email, String password, String PANcard, String companyName, 
                       String phone, String address, String businessType, String taxId, String status, 
                       Timestamp registrationDate, String adminNotes, String rejectionReason, boolean permanentBlock) {
        this.id = id;
        this.Username = Username;
        this.email = email;
        this.password = password;
        this.PANcard=PANcard;
        this.companyName = companyName;
        this.phone = phone;
        this.address = address;
        this.businessType = businessType;
        this.taxId = taxId;
        this.status = status;
        this.registrationDate = registrationDate;
        this.adminNotes = adminNotes;
        this.rejectionReason = rejectionReason;
        this.permanentBlock = permanentBlock;
    }
    
    // ============ GETTERS & SETTERS ============
    public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getUsername() {
		return Username;
	}

	public void setUsername(String Username) {
		this.Username = Username;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getPANcard() {
		return PANcard;
	}

	public void setPANcard(String pANcard) {
		PANcard = pANcard;
	}

	public String getCompanyName() {
		return companyName;
	}

	public void setCompanyName(String companyName) {
		this.companyName = companyName;
	}

	public String getPhone() {
		return phone;
	}

	public void setPhone(String phone) {
		this.phone = phone;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}
   
    
    public String getBusinessType() { 
        return businessType; 
    }
    
    public void setBusinessType(String businessType) { 
        this.businessType = businessType; 
    }
    
    public String getTaxId() { 
        return taxId; 
    }
    
    public void setTaxId(String taxId) { 
        this.taxId = taxId; 
    }

    public String getStatus() { 
        return status; 
    }
    
    public void setStatus(String status) { 
        this.status = status; 
    }
    
    public Timestamp getRegistrationDate() { 
        return registrationDate; 
    }
    
    public void setRegistrationDate(Timestamp registrationDate) { 
        this.registrationDate = registrationDate; 
    }
    
    public String getAdminNotes() { 
        return adminNotes; 
    }
    
    public void setAdminNotes(String adminNotes) { 
        this.adminNotes = adminNotes; 
    }
    
    public String getRejectionReason() { 
        return rejectionReason; 
    }
    
    public void setRejectionReason(String rejectionReason) { 
        this.rejectionReason = rejectionReason; 
    }
    
    public boolean isPermanentBlock() { 
        return permanentBlock; 
    }
    
    public void setPermanentBlock(boolean permanentBlock) { 
        this.permanentBlock = permanentBlock; 
    }

    // ============ UTILITY METHODS ============
    
    @Override
    public String toString() {
        return "VendorsLogin{" +
                "id=" + id +
                ", Username='" + Username + '\'' +
                ", email='" + email + '\'' +
                ", PANcard='" + PANcard + '\'' +
                ", companyName='" + companyName + '\'' +
                ", phone='" + phone + '\'' +
                ", status='" + status + '\'' +
                ", registrationDate=" + registrationDate +
                '}';
    }
    
    // Validation method for registration
    public boolean isValidForRegistration() {
        return Username != null && !Username.trim().isEmpty() &&
               password != null && !password.trim().isEmpty() &&
               email != null && !email.trim().isEmpty() &&
               PANcard != null && !PANcard.trim().isEmpty() &&
               companyName != null && !companyName.trim().isEmpty() &&
               phone != null && !phone.trim().isEmpty();
    }
    
    // Validation method for login
    public boolean isValidForLogin() {
        return Username != null && !Username.trim().isEmpty() &&
               password != null && !password.trim().isEmpty();
    }
    
    // Check if vendor is approved
    public boolean isApproved() {
        return "approved".equalsIgnoreCase(status);
    }
    
    // Check if vendor is pending
    public boolean isPending() {
        return "pending".equalsIgnoreCase(status);
    }
    
    // Check if vendor is rejected
    public boolean isRejected() {
        return "rejected".equalsIgnoreCase(status);
    }
    
    // Method to get display status
    public String getDisplayStatus() {
        if (status == null) return "Unknown";
        switch (status.toLowerCase()) {
            case "approved": return "Approved ✅";
            case "pending": return "Pending ⏳";
            case "rejected": return "Rejected ❌";
            default: return status;
        }
    }

}