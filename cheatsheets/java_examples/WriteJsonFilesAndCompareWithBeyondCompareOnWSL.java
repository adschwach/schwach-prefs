class WriteJsonFilesAndCompareWithBeyondCompareOnWSL {
    private static final ObjectMapper MAPPER = new ObjectMapper();

    // This depends on the following JQ script which the code expects at /home/aschwa602/opt/bin/json_sort_format.sh
    /*
    #!/bin/bash

    function json-sort-format {
        tmp_json_file="/tmp/${FUNCNAME[0]}_$(echo $(($(date +%s%N)/1000000))).json"
        jq -S . "$1" >  $tmp_json_file && mv $tmp_json_file $1
    }

    json-sort-format $1
    */

    public static void main(String[] args) throws IOException {
        SomeOrderResponseObject expectedOrderResponse = null; // Some code gets the expected object here/above
        SomeOrderResponseObject actualOrderResponse = null;   // Some code gets the actual object here/above
        
        // Write the Expected json file and use a JQ script to sort/format it
        //TODO: Probably could acheive the same thing with Jackson/MAPPER somehow. Should do that instead
        File testExpectedFile = new File("/tmp/testExpected.json");
        MAPPER.writeValue(testExpectedFile, expectedOrderResponse);
        System.out.println("OrderResponse Expected: " + new String (Files.readAllBytes(Paths.get(testExpectedFile.getAbsolutePath()))));
        Runtime.getRuntime().exec("/home/aschwa602/opt/bin/json_sort_format.sh " + testExpectedFile.getAbsolutePath());
        
        // Write the Actual json file and use a JQ script to sort/format it
        //TODO: Probably could acheive the same thing with Jackson/MAPPER somehow. Should do that instead
        File testActualFile = new File("/tmp/testActual.json");
        MAPPER.writeValue(testActualFile, actualOrderResponse);
        System.out.println("OrderResponse Actual:   " + new String (Files.readAllBytes(Paths.get(testActualFile.getAbsolutePath()))));
        Runtime.getRuntime().exec("/home/aschwa602/opt/bin/json_sort_format.sh " + testActualFile.getAbsolutePath());
        
        // Start the BeyondCompare Process to compare the two files
        Process proc = new ProcessBuilder(
                "/mnt/c/Program Files/Beyond Compare 4/BCompare.exe",
                "\\\\wsl$\\Ubuntu\\tmp\\testActual.json",
                "\\\\wsl$\\Ubuntu\\tmp\\testExpected.json"
        ).start();
        
        // Stall the thread while the BeyondCompare application is alive, making it easy to continue on after a comparison is confirmed good
        while (proc.isAlive()) {
            try {
                Thread.sleep(1000);
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
        }
        
        System.out.println("Wrote json files for comparison");
    }
}
// Only 1 exists