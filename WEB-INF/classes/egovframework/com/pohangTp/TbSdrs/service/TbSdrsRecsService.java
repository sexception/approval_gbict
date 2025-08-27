package egovframework.com.pohangTp.TbSdrs.service;

import java.util.List;

/**
 * @FileName : TbSdrsRecsService.java
 * @Project : gbict
 * @Date : 2016. 8. 8.
 * @작성자 : "JeonHanSeok"
 * @변경이력 :
 * @프로그램 설명 : 연구성과관리 - 과제 상세 정보 자료실 인터페이스
 */
public interface TbSdrsRecsService {

	 /**
     * @Method Name : insertTbSdrsRecs
     * @작성자 : "JeonHanSeok"
     * @작성일 : 2016. 8. 7.
     * @변경이력 : 
     * @Method 설명 : 연구성과관리 - 과제 상세 정보 - 자료실 등록
     * @param vo
     * @return
     * @throws Exception
     */
   public void insertTbSdrsRecs(TbSdrsRecsVO vo) throws Exception ;

   /**
	  * @Method Name : selectTbSdrsRecs
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 4.
	  * @변경이력 : 
	  * @Method 설명 : 연구성과관리 - 과제 상세 정보 - 자료실 조회
	  * @param vo
	  * @return
	  */
	public List<?> selectTbSdrsRecs_S(TbSdrsRecsVO vo) throws Exception;
	
   
	/**
	  * @Method Name : modifyTbSdrsRecs
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 4.
	  * @변경이력 : 
	  * @Method 설명 : 연구성과관리 - 과제 상세 정보 - 자료실 수정
	  * @param vo
	  */
	public void updateTbSdrsRecs(TbSdrsRecsVO vo) throws Exception;
	
	/**
	  * @Method Name : deleteTbSdrsRecs
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 4.
	  * @변경이력 : 
	  * @Method 설명 : 연구성과관리 - 과제 상세 정보 - 자료실 게시물 삭제
	  * @param vo
	  */
	public void deleteTbSdrsRecs(TbSdrsRecsVO vo) throws Exception;

	/**
	  * @Method Name : selectTbSdrsRecs_CNT
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 4.
	  * @변경이력 : 
	  * @Method 설명 : 연구성과관리 - 과제 상세 정보 - 자료실 게시물 CNT
	  * @param vo
	  */
	public int selectTbSdrsRecs_CNT(TbSdrsRecsVO searchVO) throws Exception;
	
	
	/**
	  * @Method Name : selectTbSdrsRecs_Detail
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 8.
	  * @변경이력 : 
	  * @Method 설명 : 연구성과관리 - 과제 상세 정보 - 자료실 게시물 상세정보
	  * @param vo
	  * @return
	  * @throws Exception
	  */
	public TbSdrsRecsVO selectTbSdrsRecs_Detail(TbSdrsRecsVO vo) throws Exception;
	

}
