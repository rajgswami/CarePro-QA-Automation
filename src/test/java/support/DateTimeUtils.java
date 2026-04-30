package support;

import java.time.LocalDateTime;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.Locale;
import java.time.ZoneId;

/**
 * @author Azope
 */
public class DateTimeUtils {
    DateTimeFormatter FORMATTER = DateTimeFormatter.ofPattern("MM/dd/yyyy HH:mm");
    DateTimeFormatter FORMATTER1 = DateTimeFormatter.ofPattern("MM/dd/yyyy");
    DateTimeFormatter FORMATTER2 = DateTimeFormatter.ofPattern("MM/dd/yyyy HH:mm:s a");
    DateTimeFormatter FORMATTER3 = DateTimeFormatter.ofPattern("yyyy-MM-dd");
    DateTimeFormatter FORMATTER4 = DateTimeFormatter.ofPattern("M/d/yyyy");

    /**
     * Get local current date and time
     * @return Date and Time in the format MM/dd/yyyy hh:mm
     * @author Azope
     */
    public String getCurrentDateTime(){
        LocalDateTime localDateTime = LocalDateTime.now();
        return FORMATTER.format(localDateTime);
    }
    /**
     * Add min to local current date and time
     * @return Date and Time in the format MM/dd/yyyy hh:mm
     * @author Azope
     */

    public String addMinToCurrentDateTime(long min){
        LocalDateTime localDateTime = LocalDateTime.now().plusMinutes(min);
        return FORMATTER.format(localDateTime);
    }

    /**
     * Add mdaysin to local current date and time
     * @return Date and Time in the format MM/dd/yyyy hh:mm
     * @author Azope
     */

    public String addDaysToCurrentDateTime(long day){
        LocalDateTime localDateTime = LocalDateTime.now().plusDays(day);
        return FORMATTER.format(localDateTime);
    }

     /**
     * Subtract days from to local current date and time
     * @return Date and Time in the format MM/dd/yyyy hh:mm
     * @author Azope
     */

    public String subtractDaysToCurrentDateTime(long day){
        LocalDateTime localDateTime = LocalDateTime.now().minusDays(day);
        return FORMATTER.format(localDateTime);
    }

    /**
     * Get current Date
     * @return Date  in the format MM/dd/yyyy 
     * @author Sbagul
     */

    public String getCurrentDate(){
        LocalDateTime localDateTime = LocalDateTime.now();
        return FORMATTER1.format(localDateTime);
    }

     /**
     * Subtract days from to local current date
     * @return Date  in the format MM/dd/yyyy 
     * @author azope
     */

    public String subtractDayCurrentDate(long day){
        LocalDateTime localDateTime = LocalDateTime.now().minusDays(day);
        return FORMATTER1.format(localDateTime);
    }

    /**
     * Subtract days from to local current date
     * @return Date  in the format M/d/yyyy 
     * @author jpatil
     */

     public String subtractDayFromCurrentDate(long day){
        LocalDateTime localDateTime = LocalDateTime.now().minusDays(day);
        return FORMATTER4.format(localDateTime);
    }

    /**
     * Add days from to local current date
     * @return Date  in the format MM/dd/yyyy 
     */

     public String addDaysCurrentDate(long day){
        LocalDateTime localDateTime = LocalDateTime.now().plusDays(day);
        return FORMATTER1.format(localDateTime);
    }

    /**
     * Convert Date into MM/dd/yyyy
     * @return Date  in the format MM/dd/yyyy 
     * @author Azope
     */

    public String getDate(String date){
        LocalDate specificDate = LocalDate.parse(date, DateTimeFormatter.ofPattern("yyyy-MM-dd"));
        return FORMATTER1.format(specificDate);
    }

    /**
     * Convert Date from MM/dd/yyyyy to yyyy-MM-dd
     * @return Date  in the format yyyy-MM-dd 
     * @author Krushna
     */

     public String getDateInYMD(String date){
        LocalDate specificDate = LocalDate.parse(date, DateTimeFormatter.ofPattern("MM/dd/yyyy"));
        return FORMATTER3.format(specificDate);
    }

    /**
     * Get current Date in MM/dd/yyyy HH:mm:ss a
     * @return Date  in the format MM/dd/yyyy 
     * @author NIKITA
     */
    public String getCurrentDateTimeAMPM(){

        LocalDateTime localDateTime = LocalDateTime.now();

        return FORMATTER2.format(localDateTime);

    }

     /**
     * get current Date into yyyy/MM/dd HH:mm:ss
     * @return Date  in the format yyyy/MM/dd HH:mm:ss
     * @author Azope
     */
    public String getCurrentDateTimeInEST(){
        LocalDateTime localDateTime = LocalDateTime.now(ZoneId.of( "EST",ZoneId.SHORT_IDS ));
        return DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm").format(localDateTime);
    }
    
    /**
     * Convert Date into Identifi Date Format
     * @return Date  in the Identifi application format
     * @author Azope
     */
    public String getDateInIdentifiFormat(String date){

        System.out.println(date);
        String dateFormatter = date.indexOf('.')>0 ? "yyyy-MM-dd'T'HH:mm:ss.[SSS][SS]" :"yyyy-MM-dd'T'HH:mm:ss";
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern(dateFormatter,Locale.getDefault());
        String strLocalDate = date.length() > 22 ? date.substring(0, 22) : date;
        LocalDateTime localDate = LocalDateTime.parse(strLocalDate, formatter);
        String resultDate = DateTimeFormatter.ofPattern("MM/dd/yyyy hh:mm:ss a").format(localDate);
        System.out.println(resultDate);
        return resultDate;

    }

    /**

     * Add days to given date and time

     * @return Date  in the format MM/dd/yyyy

     * @author Azope

     */
     public String addDaysToGivenDateTime(String date,long day){

        LocalDate specificDate = LocalDate.parse(date, DateTimeFormatter.ofPattern("MM/dd/yyyy")).plusDays(day);

        return FORMATTER1.format(specificDate);

    }

    /**
     * Convert Date from yyyy/MM/dd to Long Date(e.g. Mar 23,2023)
     * @return Long Date(e.g. Mar 23,2023)
     * @author 
     */

     public String getLongDate(String date){
        String date1 = date.split(" ")[0];
        LocalDate specificDate = LocalDate.parse(date1, DateTimeFormatter.ofPattern("yyyy-MM-dd"));
        DateTimeFormatter FORMAT = DateTimeFormatter.ofPattern("MMM dd, yyyy");
        return FORMAT.format(specificDate);
    }
}
