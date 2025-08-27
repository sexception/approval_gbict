package egovframework.com.pohangTp.TbSdrs.service;

import java.util.List;

public interface TbSdrsResultService {
	
	
	
	 /**
     * @Method Name : insertTbSdrsRecs
     * @작성자 : "JeonHanSeok"
     * @작성일 : 2016. 8. 10.
     * @변경이력 : 
     * @Method 설명 : 연구성과관리 - 과제 상세 정보 - 성과 등록
     * @param vo
     * @return
     * @throws Exception
     */
	public void insertTbSdrsResult(TbSdrsResultVO vo) throws Exception;
	 /**
     * @Method Name : insertTbSdrsRecs
     * @작성자 : "JeonHanSeok"
     * @작성일 : 2016. 8. 10.
     * @변경이력 : 
     * @Method 설명 : 연구성과관리 - 과제 상세 정보 - 성과 리스트
     * @param searchVO
     * @return
     * @throws Exception
     */
	public List<?> selectTbSdrsResult_S(TbSdrsResultVO vo);
	 /**
     * @Method Name : insertTbSdrsRecs
     * @작성자 : "JeonHanSeok"
     * @작성일 : 2016. 8. 10.
     * @변경이력 : 
     * @Method 설명 : 연구성과관리 - 과제 상세 정보 - 성과 수정
     * @param vo
     * @return
     * @throws Exception
     */
	public void updateTbSdrsResult(TbSdrsResultVO vo);
	 /**
     * @Method Name : insertTbSdrsRecs
     * @작성자 : "JeonHanSeok"
     * @작성일 : 2016. 8. 10.
     * @변경이력 : 
     * @Method 설명 : 연구성과관리 - 과제 상세 정보 - 성과 삭제
     * @param vo
     * @return
     * @throws Exception
     */
	public void deleteTbSdrsResult(TbSdrsResultVO vo);
	 /**
     * @Method Name : insertTbSdrsRecs
     * @작성자 : "JeonHanSeok"
     * @작성일 : 2016. 8. 10.
     * @변경이력 : 
     * @Method 설명 : 연구성과관리 - 과제 상세 정보 - 성과 CNT
     * @param searchVO
     * @return
     * @throws Exception
     */
	public int selectTbSdrsResult_CNT(TbSdrsResultVO vo) throws Exception;
	 /**
     * @Method Name : insertTbSdrsRecs
     * @작성자 : "JeonHanSeok"
     * @작성일 : 2016. 8. 10.
     * @변경이력 : 
     * @Method 설명 : 연구성과관리 - 과제 상세 정보 - 성과 상세보기
     * @param vo
     * @return
     * @throws Exception
     */
	public TbSdrsResultVO selectTbSdrsResult_Detail(TbSdrsResultVO vo) throws Exception;
}
