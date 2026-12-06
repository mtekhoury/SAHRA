package sahra.db;

import java.time.LocalDate;


public final class Models {

    private Models() { }

    
    public record User(int id, String fullName, String email) { }

    
    public record Group(int id, String name, int createdBy, int memberCount) {
        @Override public String toString() { return name; }
    }

    
    public record Member(int id, String fullName, String email) {
        @Override public String toString() { return fullName + "  (" + email + ")"; }
    }

    
    public record Activity(int id, String name, String type, String area, String address,
                           String atmosphere, double price, String phone) { }

    
    public record Event(int id, int groupId, Integer finalActivityId, String finalName, int createdBy,
                        String title, LocalDate plannedDate, String status, String area, String type,
                        String atmosphere, double minBudget, double maxBudget, boolean fallback) { }

    
    public record Voter(String name, String choice) { }

    
    public record ResultRow(int activityId, String name, String area, String atmosphere,
                            double price, String matchType, int rank, int votes) { }
}
