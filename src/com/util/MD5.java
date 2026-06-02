package com.util;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

public class MD5 {

    /**
     * MD5加密方法
     * @param input 需要加密的字符串
     * @return 加密后的32位字符串
     */
    public static String encrypt(String input) {
        try {
            MessageDigest md = MessageDigest.getInstance("MD5");
            byte[] messageDigest = md.digest(input.getBytes());
            StringBuilder hexString = new StringBuilder();
            for (byte b : messageDigest) {
                String hex = Integer.toHexString(0xFF & b);
                if (hex.length() == 1) {
                    hexString.append('0');
                }
                hexString.append(hex);
            }
            return hexString.toString();
        } catch (NoSuchAlgorithmException e) {
            e.printStackTrace();
            return null;
        }
    }

    /**
     * 验证密码是否匹配
     * @param input 输入的密码
     * @param encrypted 加密后的密码
     * @return 是否匹配
     */
    public static boolean verify(String input, String encrypted) {
        return encrypt(input).equals(encrypted);
    }
}