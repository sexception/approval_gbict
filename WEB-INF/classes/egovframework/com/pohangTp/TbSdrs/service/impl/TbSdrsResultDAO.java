package egovframework.com.pohangTp.TbSdrs.service.impl;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsPblancDefaultVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsRecsVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsResultVO;


/**
  * @FileName : tbSdrsResultDAO.java
  * @Project : gbict
  * @Date : 2016. 8. 10. 
  * @작성자 : "JeonHanSeok"
  * @변경이력 :
  * @프로그램 설명 :
  */
@Repository("tbSdrsResultDAO")
public class TbSdrsResultDAO extends EgovComAbstractDAO{


    /**
      * @Method Name : insertTbSdrsResult
      * @작성자 : "JeonHanSeok"
      * @작성일 : 2016. 8. 10.
      * @변경이력 : 
      * @Method 설명 : 연구성과관리 - 과제 상세 정보 - 성과 게시물 등록
      * @param vo
      * @return
      * @throws Exception
      */
    public String insertTbSdrsResult(TbSdrsResultVO vo) throws Exception {
        return (String)insert("TbSdrsResultDAO.insertTbSdrsResult", vo);
    }

    /**
	  * @Method Name : selectTbSdrsResult
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 10.
	  * @변경이력 : 
	  * @Method 설명 : 연구성과관리 - 과제 상세 정보 - 성과 게시물 조회
	  * @param searchVO
	  * @return
	  */
	public List<?> selectTbSdrsResult_S(TbSdrsResultVO searchVO) {
		return list("TbSdrsResultDAO.selectTbSdrsResult_S", searchVO);
	}
	
    
	/**
	  * @Method Name : modifyTbSdrsResult
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 10.
	  * @변경이력 : 
	  * @Method 설명 : 연구성과관리 - 과제 상세 정보 - 성과 게시물 수정
	  * @param vo
	  */
	public void modifyTbSdrsResult(TbSdrsResultVO vo){
		update("TbSdrsResultDAO.updateTbSdrsResult", vo);
	}

	/**
	  * @Method Name : deleteTbSdrsResult
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 10.
	  * @변경이력 : 
	  * @Method 설명 : 연구성과관리 - 과제 상세 정보 - 성과 게시물 삭제
	  * @param vo
	  */
	public void deleteTbSdrsResult(TbSdrsResultVO vo) {
		delete("TbSdrsResultDAO.deleteTbSdrsResult", vo);		
	}

	
	/**
	  * @Method Name : selectTbSdrsResult_CNT
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 10.
	  * @변경이력 : 
	  * @Method 설명 :연구성과관리 - 과제 상세 정보 - 성과 게시물 CNT
	  * @param searchVO
	  * @return
	  */
	public int selectTbSdrsResult_CNT(TbSdrsResultVO vo) {
		return (int)select("TbSdrsResultDAO.selectTbSdrsResult_CNT", vo);		
	}

	/**
	  * @Method Name : selectTbSdrsResult_Detail
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 8.
	  * @변경이력 : 
	  * @Method 설명 :연구성과관리 - 과제 상세 정보 - 성과 게시물 상세보기
	  * @param vo
	  * @return
	  */
	public TbSdrsResultVO selectTbSdrsResult_Detail(TbSdrsResultVO vo) {
		// TODO Auto-generated method stub
		return (TbSdrsResultVO) select("TbSdrsResultDAO.selectTbSdrsResult_Detail",vo);
	}


}
