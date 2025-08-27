package egovframework.com.pohangTp.TbSdrs.service;

import java.math.BigDecimal;
import java.util.List;
import java.util.Map;

/**
  * @FileName : TbSdrsTaskReqstService.java
  * @Project : gbict
  * @Date : 2016. 8. 3. 
  * @작성자 : "이정우"
  * @변경이력 :
  * @프로그램 설명 : 연구성과관리 과재신청관리 Service
  */
public interface TbSdrsTaskReqstService {

	
	/**
	  * @Method Name : selectTbSdrsComList
	  * @작성자 : "이정우"
	  * @작성일 : 2016. 8. 3.
	  * @변경이력 : 
	  * @Method 설명 :연구성과관리 공통 View
	  * @param vo : taskReqstSeq
	  * @throws Exception
	  */
	TbSdrsComListVO selectTbSdrsComList(BigDecimal taskReqstSeq);
	
	/**
	  * @Method Name : selectTbSdrsTaskReqstList
	  * @작성자 : "이정우"
	  * @작성일 : 2016. 8. 3.
	  * @변경이력 : 
	  * @Method 설명 :연구성과관리의 과제신청 List
	  * @param vo : TbSdrsComListVO
	  * @throws Exception
	  */
	List<?> selectTbSdrsTaskReqstList(TbSdrsComListVO vo) throws Exception;
	
	/**
	  * @Method Name : selectTbSdrsTaskReqstListCnt
	  * @작성자 : "이정우"
	  * @작성일 : 2016. 8. 3.
	  * @변경이력 : 
	  * @Method 설명 :연구성과관리의 과제신청 List 총 건수
	  * @param vo : TbSdrsComListVO
	  * @throws Exception
	  */
	int selectTbSdrsTaskReqstListCnt(TbSdrsComListVO searchVO);
	
	/**
	  * @Method Name : selectTbSdrsTaskReqstListCnt
	  * @작성자 : "이정우"
	  * @작성일 : 2016. 8. 3.
	  * @변경이력 : 
	  * @Method 설명 :연구성과관리의 과제정보 조회
	  * @param vo : TbSdrsComListVO
	  * @throws Exception
	  */
	TbSdrsTaskReqstVO selectTbSdrsTaskReqstInfo(BigDecimal bsnsPblanc);
	
	/**
	  * @Method Name : insertTbSdrsTaskReqst
	  * @작성자 : "이정우"
	  * @작성일 : 2016. 8. 3.
	  * @변경이력 : 
	  * @Method 설명 :연구성과관리의 과제정보 등록
	  * @param vo : TbSdrsComListVO
	  * @throws Exception
	  */
	BigDecimal insertTbSdrsTaskReqst(Map<String, Object> paramMap) throws Exception;
	
	/**
	  * @Method Name : modifyTbSdrsTaskReqst
	  * @작성자 : "이정우"
	  * @작성일 : 2016. 8. 3.
	  * @변경이력 : 
	  * @Method 설명 :연구성과관리의 과제정보 수정
	  * @param vo : TbSdrsComListVO
	  * @throws Exception
	  */
	void modifyTbSdrsTaskReqst(Map<String, Object> paramMap) throws Exception;
	
	/**
	  * @Method Name : selectTbSdrsRelgOagPlnList
	  * @작성자 : "이정우"
	  * @작성일 : 2016. 8. 3.
	  * @변경이력 : 
	  * @Method 설명 :연구성과관리의 과제정보 내 참여정보 List
	  * @param vo : TbSdrsComListVO
	  * @throws Exception
	  */
	List<?> selectTbSdrsRelgOagPlnList(BigDecimal taskReqstSeq);

	/**
	  * @Method Name : deleteTbSdrsRelgOagPln
	  * @작성자 : "이정우"
	  * @작성일 : 2016. 8. 3.
	  * @변경이력 : 
	  * @Method 설명 :연구성과관리의 과제정보 내 참여정보 삭제
	  * @param vo : TbSdrsComListVO
	  * @throws Exception
	  */
	void deleteTbSdrsRelgOagPln(BigDecimal relgoagSeq);
	
		
	/**
	  * @Method Name : selectTbSdrsBsnsActPln
	  * @작성자 : "이정우"
	  * @작성일 : 2016. 8. 3.
	  * @변경이력 : 
	  * @Method 설명 :연구성과관리의 사업계획서 조회
	  * @param vo : TbSdrsComListVO
	  * @throws Exception
	  */
	TbSdrsBsnsActPlnVO selectTbSdrsBsnsActPln(BigDecimal taskReqstSeq);
		
	/**
	  * @Method Name : insertTbSdrsBsnsActPln
	  * @작성자 : "이정우"
	  * @작성일 : 2016. 8. 3.
	  * @변경이력 : 
	  * @Method 설명 :연구성과관리의 사업계획서 등록
	  * @param vo : TbSdrsComListVO
	  * @throws Exception
	  */
	void insertTbSdrsBsnsActPln(Map<String, Object> paramMap) throws Exception;

	/**
	  * @Method Name : modifyTbSdrsBsnsActPln
	  * @작성자 : "이정우"
	  * @작성일 : 2016. 8. 3.
	  * @변경이력 : 
	  * @Method 설명 :연구성과관리의 사업계획서 수정
	  * @param vo : TbSdrsComListVO
	  * @throws Exception
	  */
	void modifyTbSdrsBsnsActPln(Map<String, Object> paramMap) throws Exception;

	/**
	  * @Method Name : selectTbSdrsBsnsActPlnFileList
	  * @작성자 : "이정우"
	  * @작성일 : 2016. 8. 3.
	  * @변경이력 : 
	  * @Method 설명 :연구성과관리의 사업계획서 내 첨부파일 List
	  * @param vo : TbSdrsComListVO
	  * @throws Exception
	  */
	List<?> selectTbSdrsBsnsActPlnFileList(BigDecimal taskReqstSeq);
	
	/**
	  * @Method Name : deleteTbSdrsBsnsActPlnFile
	  * @작성자 : "이정우"
	  * @작성일 : 2016. 8. 3.
	  * @변경이력 : 
	  * @Method 설명 :연구성과관리의 사업계획서 내 첨부파일 삭제
	  * @param vo : TbSdrsComListVO
	  * @throws Exception
	  */
	void deleteTbSdrsBsnsActPlnFile(BigDecimal bsnsActplnFileSeq);
	
	/**
	  * @Method Name : deleteTbSdrsBsnsActPlnFile
	  * @작성자 : "전한석"
	  * @작성일 : 2016. 10. 6.
	  * @변경이력 : 
	  * @Method 설명 :연구성과관리의 신청과제 삭제 
	  * @param vo : TbSdrsComListVO
	  * @throws Exception
	  */
	void deleteTbSdrsTaskReqst(TbSdrsComListVO VO) throws Exception;
	
	/**
	  * @Method Name : updateTbSdrsTaskReqstComplate
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 10. 6.
	  * @변경이력 : 
	  * @Method 설명 :연구성과관리의 진행과제 완료 
	  * @param VO
	  * @throws Exception
	  */
	void updateTbSdrsTaskReqstComplate(TbSdrsComListVO VO) throws Exception;
}
