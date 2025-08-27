package egovframework.com.pohangTp.TbSdrs.service;

import java.util.List;

/**
  * @FileName : TbSdrsPblancService.java
  * @Project : gbict
  * @Date : 2016. 8. 2. 
  * @작성자 : "JeonHanSeok"
  * @변경이력 :
  * @프로그램 설명 : 연구성과관리의 공고정보 등록 인터페이스
  */
public interface TbSdrsPblancService {

	/**
	  * @Method Name : insertTbSdrsPblanc
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 2.
	  * @변경이력 : 
	  * @Method 설명 :연구성과관리의 공고정보 등록
	  * @param vo
	  * @throws Exception
	  */
	void insertTbSdrsPblanc(TbSdrsPblancVO vo) throws Exception;
	
	/**
	  * @Method Name : selectTbSdrsPblanc_S
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 3.
	  * @변경이력 : 
	  * @Method 설명 : 연구성과관리 공고정보 리스트 
	  * @param vo
	  * @return
	  * @throws Exception
	  */
	List<?> selectTbSdrsPblanc_S(TbSdrsPblancDefaultVO vo) throws Exception;
	
	List<?> selectTbSdrsPblancPopup(TbSdrsPblancDefaultVO vo) throws Exception;
	
	/**
	  * @Method Name : selectTbSdrsPblanc_cnt
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 3.
	  * @변경이력 : 
	  * @Method 설명 :연구성과관리 공고정보 리스트 cnt
	  * @param vo
	  * @return
	  * @throws Exception
	  */
	int selectTbSdrsPblanc_cnt(TbSdrsPblancDefaultVO vo) throws Exception;
	int selectTbSdrsPblancPopup_cnt(TbSdrsPblancDefaultVO vo) throws Exception;
	/**
	  * @Method Name : selectTbSdrsPblanc_Detail
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 4.
	  * @변경이력 : 
	  * @Method 설명 : 연구성과관리 공고정보 상세보기
	  * @param vo
	  * @return
	  * @throws Exception
	  */
	TbSdrsPblancVO selectTbSdrsPblanc_Detail(TbSdrsPblancVO vo) throws Exception;
	
	/**
	  * @Method Name : selectTbSdrsPblanc_totalCnt
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 4.
	  * @변경이력 : 
	  * @Method 설명 : 연구성과관리 공고정보 전체 갯수
	  * @return
	  * @throws Exception
	  */
	int selectTbSdrsPblanc_totalCnt() throws Exception;
	
	/**
	  * @Method Name : modifyTbSdrsPblanc_S
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 4.
	  * @변경이력 : 
	  * @Method 설명 : 연구성과관리 공고정보 수정
	  * @throws Exception
	  */
	void modifyTbSdrsPblanc_S(TbSdrsPblancVO vo) throws Exception;
	
	/**
	  * @Method Name : deleteTbSdrsPblanc_S
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 4.
	  * @변경이력 : 
	  * @Method 설명 : 연구성과관리 공고정보 삭제
	  * @param vo
	  * @throws Exception
	  */
	void deleteTbSdrsPblanc_S(TbSdrsPblancVO vo) throws Exception;
}
