package egovframework.com.pohangTp.inc.service;

import java.util.List;

public interface MenuComService {
	/**
	  * @Method Name : selectMenuTotCntList
	  * @작성자 : "이정우"
	  * @작성일 : 2016. 8. 3.
	  * @변경이력 : 
	  * @Method 설명 : 해당 하위메뉴의 총 건수를 조회한다.
	  * @param vo : menuNm
	  * @throws Exception
	  */
	List<?> selectMenuTotCntList(MenuComVO menuComVO);
}
