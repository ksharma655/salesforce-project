/*public class MostOccuranceNumber {
    public static Integer findMostOccurrenceNumber(String str) {
        
        
        Map<Integer, Integer> digitCounts = new Map<Integer, Integer>();
        
        // Iterate over each character in the string
        for (Integer i = 0; i < str.length(); i++) {
            Integer digit = Integer.valueOf(String.valueOf(str.charAt(i)));
            
            // Update count for the current digit
            if (digitCounts.containsKey(digit)) {
                digitCounts.put(digit, digitCounts.get(digit) + 1);
            } else {
                digitCounts.put(digit, 1);
            }
        }
        
        // Find the digit with the maximum count
        Integer maxDigit = null;
        Integer maxCount = 0;
        for (Integer digit : digitCounts.keySet()) {
            if (digitCounts.get(digit) > maxCount) {
                maxDigit = digit;
                maxCount = digitCounts.get(digit);
            }
        }
        System.debug('maxDigit--->'+maxDigit);
        return maxDigit;
        
    }
    
    
}*/
/*public class MostOccuranceNumber {
    public static Integer findMostOccurrenceNumber(String str) {
        
        Map<String, Integer> digitCounts = new Map<String, Integer>();
        
        // Iterate over each character in the string
        for (Integer i = 0; i < str.length(); i++) {
            String digit = String.valueOf(str.charAt(i));
            System.debug('digit--->'+digit);
            
            // Update count for the current digit
            if (digitCounts.containsKey(digit)) {
                digitCounts.put(digit, digitCounts.get(digit) + 1);
                System.debug('In if --->>'+digitCounts);
            } else {
                digitCounts.put(digit, 1);
                System.debug('In else --->>'+digitCounts);
            }
        }
        
        // Find the digit with the maximum count
        Integer maxCount = 0;
        String maxDigit = null;
        for (String digit : digitCounts.keySet()) {
            Integer count = digitCounts.get(digit);
            if (count > maxCount) {
                maxCount = count;
                maxDigit = digit;
            }
        }
        
        // Convert the character digit to Integer
        if (maxDigit != null) {
            //System.debug('Integer.valueOf(maxDigit)---->'+Integer.valueOf(maxDigit));
            //return Integer.valueOf(maxDigit);
            Integer num = Integer.valueOf(maxDigit);
            return num;
        } else {
            return null; // If no digit found
        }
    }
}*/
public class MostOccuranceNumber {
    public static Integer findMostOccurrenceNumber(String str) {
        
        Map<String, Integer> digitCounts = new Map<String, Integer>();
        
        // Iterate over each character in the string
        for (Integer i = 0; i < str.length(); i++) {
            String digit = String.valueOf(str.substring(i, i+1));
            
            // Update count for the current digit
            if (digitCounts.containsKey(digit)) {
                digitCounts.put(digit, digitCounts.get(digit) + 1);
            } else {
                digitCounts.put(digit, 1);
            }
        }
        
        // Find the digit with the maximum count
        Integer maxCount = 0;
        String maxDigit = null;
        for (String digit : digitCounts.keySet()) {
            Integer count = digitCounts.get(digit);
            if (count > maxCount) {
                maxCount = count;
                maxDigit = digit;
            }
        }
        
        // Convert the string digit to Integer
        if (maxDigit != null) {
            System.debug('Integer.valueOf(maxDigit)---->'+Integer.valueOf(maxDigit));
            return Integer.valueOf(maxDigit);
        } else {
            return null; // If no digit found
        }
    }
}