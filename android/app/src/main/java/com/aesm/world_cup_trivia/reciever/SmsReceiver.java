package com.aesm.world_cup_trivia.reciever;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.telephony.SmsMessage;
import android.util.Log;

import com.aesm.world_cup_trivia.listener.SmsListener;
import com.aesm.world_cup_trivia.utils.MyConstants;

public class SmsReceiver extends BroadcastReceiver {
    private static SmsListener mListener;

    private final String TAG = this.getClass().getSimpleName();

    @Override
    public void onReceive(Context context, Intent intent)
    {
        Bundle extras = intent.getExtras();

        String strMessage = "";

        if ( extras != null )
        {
            Object[] smsextras = (Object[]) extras.get( "pdus" );

            for ( int i = 0; i < smsextras.length; i++ )
            {
                SmsMessage smsmsg = SmsMessage.createFromPdu((byte[])smsextras[i]);

                String strMsgBody = smsmsg.getMessageBody().toString();
                String strMsgSrc = smsmsg.getOriginatingAddress();
                mListener.messageReceived(strMsgSrc, strMsgBody);
            }
        }
    }

    public static void bindListener(SmsListener listener) {
        mListener = listener;
    }
}