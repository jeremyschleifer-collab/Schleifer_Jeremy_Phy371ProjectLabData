//int microphonePin = 7;

void setup() {
  
  // put your setup code here, to run once:
  Serial.begin(9600);
  Serial.println("millis, Value");
  //pinMode(microphonePin, OUTPUT);
}

void loop() {
  // put your main code here, to run repeatedly:
  int sensorValue = analogRead(A0);
   Serial.println(millis());
    
    Serial.println(',');
  Serial.println(sensorValue);
  Serial.println(',');
  delay(100);
  //digitalWrite(microphonePin);
}
