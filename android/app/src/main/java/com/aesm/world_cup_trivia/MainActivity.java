package com.aesm.world_cup_trivia;

import android.Manifest;
import android.content.ComponentName;
import android.content.pm.PackageManager;
import android.os.Build;
import android.os.Bundle;
import android.support.v4.app.ActivityCompat;
import android.support.v4.content.ContextCompat;

import com.aesm.world_cup_trivia.reciever.SmsReceiver;
import com.aesm.world_cup_trivia.utils.MyConstants;

import io.flutter.app.FlutterActivity;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugins.GeneratedPluginRegistrant;

public class MainActivity extends FlutterActivity {
    final int SMS_RESULT = 245;

    boolean readyToRecieveSMS;

    static final String CHANNEL = "flutter.native/helper";

    @Override
    public void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);

        GeneratedPluginRegistrant.registerWith(this);

        new MethodChannel(getFlutterView(), CHANNEL).setMethodCallHandler(
                (call, result) -> {
                    if (call.method.equals("helloFromNativeCode")) {
                        String greetings = helloFromNativeCode();
                        result.success(greetings);
                    }else if(call.method.equals("getOTPFromSMS")){
                        readyToRecieveSMS = true;
                        getOtpFromSMS(result);
                    }
                }
        );
    }

    private String helloFromNativeCode() {
        return "Hello from Native Android Code";
    }

    void getOtpFromSMS(MethodChannel.Result result){
        if (ContextCompat.checkSelfPermission(MainActivity.this, Manifest.permission.READ_SMS) != PackageManager.PERMISSION_GRANTED) {
            ActivityCompat.requestPermissions(MainActivity.this, new String[]{Manifest.permission.READ_SMS, Manifest.permission.RECEIVE_SMS}, 101);
        }

        PackageManager pm = getPackageManager();
        ComponentName componentName = new ComponentName(this, SmsReceiver.class);
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.JELLY_BEAN_MR2){
            pm.setComponentEnabledSetting(componentName, PackageManager.COMPONENT_ENABLED_STATE_ENABLED,
                    PackageManager.DONT_KILL_APP);
        }

        SmsReceiver.bindListener((sender, messageText) -> {
            if(sender.equalsIgnoreCase(MyConstants.SENDER_ID) &&
                messageText.matches(MyConstants.OTP_MESSAGE_FORMAT)){
                String pin = messageText.substring(0, MyConstants.OTP_LENGTH);
                if(Build.VERSION.SDK_INT >= Build.VERSION_CODES.JELLY_BEAN_MR2)
                    pm.setComponentEnabledSetting(componentName, PackageManager.COMPONENT_ENABLED_STATE_DISABLED,
                        PackageManager.DONT_KILL_APP);

                if(readyToRecieveSMS)
                    result.success(pin);

                readyToRecieveSMS = false;
            }
        });
    }
}
