package com.aesm.world_cup_trivia.service;

import android.app.Service;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.IBinder;
import android.support.annotation.Nullable;
import android.util.Log;

import com.aesm.world_cup_trivia.reciever.SmsReceiver;

public class MySmsService extends Service {

    private SmsReceiver mSMSreceiver = new SmsReceiver();;
    private IntentFilter mIntentFilter;


    @Override
    public void onDestroy()
    {
        super.onDestroy();

        // Unregister the SMS receiver
        unregisterReceiver(mSMSreceiver);
    }

    @Nullable
    @Override
    public IBinder onBind(Intent intent) {
        return null;
    }

    @Override
    public int onStartCommand(Intent intent, int flags, int startId) {
        registerReceiver(mSMSreceiver, new IntentFilter("android.provider.Telephony.SMS_RECEIVED"));

        return START_STICKY;
    }

    @Override
    public boolean onUnbind(Intent intent) {
        Log.i("Service Unbound", "In unbind");
        return super.onUnbind(intent);
    }
}
