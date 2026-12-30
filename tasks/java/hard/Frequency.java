// Java - Hard
import java.util.LinkedHashMap;
import java.util.Map;

public class Frequency {

    public static void main(String[] args) {
        int[] numbers = {1, 2, 2, 3, 1, 4, 2};

        Map<Integer, Integer> frequencyMap = new LinkedHashMap<>();

        for (int number : numbers) {
            frequencyMap.put(number, frequencyMap.getOrDefault(number, 0) + 1);
        }

        System.out.println("Frequency of each element:");
        for (Map.Entry<Integer, Integer> entry : frequencyMap.entrySet()) {
            System.out.println(entry.getKey() + ": " + entry.getValue());
        }
    }
}
