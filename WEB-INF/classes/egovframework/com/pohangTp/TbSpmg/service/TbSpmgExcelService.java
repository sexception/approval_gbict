package egovframework.com.pohangTp.TbSpmg.service;

import java.util.List;

import egovframework.com.pohangTp.TbDti.service.TbDtiTaskVO;

/**
* @FileName : TbSpmgExcelService.java
* @Project : gbict
* @최초작성일 : 20160919
* @작성자 : JeonHanSeok
* @변경이력 :
* @프로그램 설명: 지원사업관리 - 엑셀 다운로드
*/
public interface TbSpmgExcelService {
	
	/**
	  * @Method Name : selectTbSpmgExcelList
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 9. 1.
	  * @변경이력 : 
	  * @Method 설명 : 지원사업관리 - 엑셀 다운로드
	  * @param excelVO
	  * @return
	  * @throws Exception
	  */
	List<?> selectTbSpmgExcelList(TbSpmgExcelVO excelVO) throws Exception;
	
	/**
	  * @Method Name : selectTbSpmgExcelList
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 10. 31.
	  * @변경이력 : 
	  * @Method 설명 : 지원사업관리 - 수요조사 엑셀 다운로드
	  * @param excelVO
	  * @return
	  * @throws Exception
	  */
	List<?> selectTbDtiExcelList(TbDtiTaskVO excelVO) throws Exception;
	
	
	/**
	  * @Method Name : selectTbDtiExcelList
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 11. 5.
	  * @변경이력 : 
	  * @Method 설명 : 지원사업관리 - 평가관리 평가현황 리스트
	  * @param excelVO
	  * @return
	  * @throws Exception
	  */
	List<?> selectTbSpmgEvlExcelList(TbSpmgEvlVO tbSpmgEvlVO) throws Exception;
}
