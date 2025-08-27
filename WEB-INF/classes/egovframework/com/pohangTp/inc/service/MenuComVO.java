package egovframework.com.pohangTp.inc.service;


public class MenuComVO {
	/**
	  * @Method Name : selectMenuTotCntList
	  * @작성자 : "전한석"
	  * @작성일 : 2016. 10. 10.
	  * @변경이력 : 
	  * @Method 설명 : menuVO
	  * @param vo : MenuComVO
	  * @throws Exception
	  */
	
	/** 메뉴이름  */
	private String menuNm;
	
	/** 로그인 아이디  */
	private String uniqId;

	public String getMenuNm() {
		return menuNm;
	}

	public void setMenuNm(String menuNm) {
		this.menuNm = menuNm;
	}

	public String getUniqId() {
		return uniqId;
	}

	public void setUniqId(String uniqId) {
		this.uniqId = uniqId;
	}
	
	
}
