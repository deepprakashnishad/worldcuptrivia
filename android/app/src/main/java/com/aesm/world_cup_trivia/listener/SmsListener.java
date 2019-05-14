package com.aesm.world_cup_trivia.listener;

public interface SmsListener {
    public void messageReceived(String sender, String messageText);
}
