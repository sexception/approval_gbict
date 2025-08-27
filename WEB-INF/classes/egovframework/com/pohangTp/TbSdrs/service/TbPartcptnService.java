package egovframework.com.pohangTp.TbSdrs.service;

import java.util.List;

/**
 * @FileName : TbSdrsPblancService.java
 * @Project : gbict
 * @Date : 2016. 8. 4.
 * @작성자 : "JeonHanSeok"
 * @변경이력 :
 * @프로그램 설명 : 연구성과관리 - 과제 상세 정보 참여율 인터페이스
 */
public interface TbPartcptnService {

	/**
	 * @Method Name : insertTbPartcptn_S
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 4.
	 * @변경이력 :
	 * @Method 설명 : 연구성과관리 - 과제 상세 정보 - 참여율 등록
	 * @param vo
	 * @return
	 * @throws Exception
	 */
	public String insertTbPartcptn_S(TbPartcptnVO vo) throws Exception;

	/**
	 * @Method Name : selectTbPartcptnVO_S
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 4.
	 * @변경이력 :
	 * @Method 설명 : 연구성과관리 - 과제 상세 정보 - 참여율 조회
	 * @param vo
	 * @return
	 * @throws Exception
	 */
	List<?> selectTbSdrsPartcptn_S(TbPartcptnVO vo) throws Exception;
	
	/**
	  * @Method Name : selectTbSdrsPartcptnLast
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 10. 18.
	  * @변경이력 : 
	  * @Method 설명 :설명 : 연구성과관리 - 과제 상세 정보 - 최종참여율 조회
	  * @param vo
	  * @return
	  * @throws Exception
	  */
	List<?> selectTbSdrsPartcptnLast(TbPartcptnVO vo) throws Exception;


	/**
	 * @Method Name : modifyTbPartcptn_S
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 4.
	 * @변경이력 :
	 * @Method 설명 : 연구성과관리 - 과제 상세 정보 - 참여율 수정
	 * @param vo
	 */
	public void modifyTbPartcptn_S(TbPartcptnVO vo) throws Exception;

	/**
	 * @Method Name : deleteTbPartcptn_S
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 4.
	 * @변경이력 :
	 * @Method 설명 : 연구성과관리 - 과제 상세 정보 - 참여율 삭제
	 * @param vo
	 */
	public void deleteTbPartcptn_S(TbPartcptnVO vo) throws Exception;

	/**
	  * @Method Name : selectPopupTbPartcptn_S
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 11. 2.
	  * @변경이력 : 
	  * @Method 설명 :연구성과관리 - 과제 상세 정보 - 참여율 사용자 검색팝업 리스트
	  * @param vo
	  * @return
	  * @throws Exception
	  */
	List<TbPartcptnVO> selectPopupTbPartcptn_S(TbPartcptnVO vo) throws Exception;

	/**
	  * @Method Name : selectPopupTbPartcptn_cnt
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 11. 3.
	  * @변경이력 : 
	  * @Method 설명 :연구성과관리 - 과제 상세 정보 - 참여율 사용자 검색팝업 리스트(cnt)
	  * @param searchVO
	  * @return
	  */
	public int selectPopupTbPartcptn_cnt(TbPartcptnVO searchVO);

	
	/**
	  * @Method Name : selectTbPartcptn_Group
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 11. 4.
	  * @변경이력 : 
	  * @Method 설명 : 참여율 참여인원 조회
	  * @param vo
	  * @return
	  * @throws Exception
	  */
	public List<TbPartcptnVO> selectTbPartcptn_Group(TbPartcptnVO vo) throws Exception;
	
	/**
	  * @Method Name : selectPopupTbPartcptn_lastList
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 11. 6.
	  * @변경이력 : 
	  * @Method 설명 :참여율 참여인원 개별조회 
	  * @param vo
	  * @return
	  * @throws Exception
	  */
	public List<TbPartcptnVO> selectPopupTbPartcptn_lastList(TbPartcptnVO vo) throws Exception;
	
	/**
	  * @Method Name : selectPopupTbPartcptn_lastList_cnt
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 11. 6.
	  * @변경이력 : 
	  * @Method 설명 :참여율 참여인원 개별조회 cnt
	  * @param searchVO
	  * @return
	  */
	public int selectPopupTbPartcptn_lastList_cnt(TbPartcptnVO searchVO);
}
