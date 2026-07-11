public class CommonUtil {

    // Returns today's date plus one year
    public static Date getOneYearFromToday() {
        return Date.today().addYears(1);
    }

    // Returns today's date plus the specified number of days
    public static Date getSLAEndDate(Integer days) {
        return Date.today().addDays(days);
    }

}