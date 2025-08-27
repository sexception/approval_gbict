package egovframework.com.cmm.util;

import java.text.StringCharacterIterator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import egovframework.com.cmm.service.EgovUserDetailsService;


/**
  * @FileName : SubWidthReplace.java
  * @Project : gbict
  * @Date : 2016. 6. 23. 
  * @작성자 : 전한석
  * @변경이력 :
  * @프로그램 설명 : 한글/영문 관계없이 width사이즈만큼 자르기 위한 클래스
  */
public class SubWidthReplace {

	public static Map<Integer, Integer> asciiMap = new HashMap<Integer, Integer>();
	
	/**
	  * @Method Name : subWidth
	  * @작성일 : 2016. 6. 23.
	  * @변경이력 : 
	  * @Method 설명 :한글/영문 관계없이 width사이즈만큼 자르기 위한 메서드
	  * @param str (자르고자하는 문자열)
	  * @param maxWidth (자르고자하는 width사이즈)
	  * @param tail (자른 글자 뒤에 붙는 문자열)
	  * @return
	  * @throws Exception
	  */
	public static String subWidth(String str, int maxWidth, String tail) throws Exception {
		if (str == null || str.length() < 1) {
			return "";
		}
		if(maxWidth < 1) {
			return "";
		}
		StringCharacterIterator sci = new StringCharacterIterator(str);
		StringBuffer buffer = new StringBuffer();
		int ascii = sci.first();
		Object widthObj = null;
		int width = 0;
		while(ascii < 65535) {
			widthObj = asciiMap.get(ascii);
			if(widthObj != null) {
				width += (Integer)widthObj;
			} else {
				if(ascii > 127) {
					width += 12;
				} else {
					width += 6;
				}
			}
			
			if(width > maxWidth) {
				if(tail != null && tail.length() > 0) {
					buffer.append(tail);
				}
				break;
			} else {
				buffer.append((char)ascii);
			}
			ascii = sci.next();
		}
		return buffer.toString();
	}

}
