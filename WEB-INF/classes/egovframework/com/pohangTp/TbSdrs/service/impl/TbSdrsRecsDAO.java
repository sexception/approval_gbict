package egovframework.com.pohangTp.TbSdrs.service.impl;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsRecsVO;


/**
  * @FileName : tbSdrsRecsDAO.java
  * @Project : gbict
  * @Date : 2016. 8. 7. 
  * @작성자 : "JeonHanSeok"
  * @변경이력 :
  * @프로그램 설명 :
  */
@Repository("tbSdrsRecsDAO")
public class TbSdrsRecsDAO extends EgovComAbstractDAO{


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
    public String insertTbSdrsRecs(TbSdrsRecsVO vo) throws Exception {
        return (String)insert("tbSdrsRecsDAO.insertTbSdrsRecs", vo);
    }

    /**
	  * @Method Name : selectTbSdrsRecs
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 4.
	  * @변경이력 : 
	  * @Method 설명 : 연구성과관리 - 과제 상세 정보 - 자료실 조회
	  * @param vo
	  * @return
	  */
	public List<?> selectTbSdrsRecs_S(TbSdrsRecsVO vo) {
		return list("tbSdrsRecsDAO.selectTbSdrsRecs_S", vo);
	}
	
    
	/**
	  * @Method Name : modifyTbSdrsRecs
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 4.
	  * @변경이력 : 
	  * @Method 설명 : 연구성과관리 - 과제 상세 정보 - 자료실 수정
	  * @param vo
	  */
	public void updateTbSdrsRecs(TbSdrsRecsVO vo){
		update("tbSdrsRecsDAO.updateTbSdrsRecs", vo);
	}

	/**
	  * @Method Name : deleteTbSdrsRecs
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 4.
	  * @변경이력 : 
	  * @Method 설명 : 연구성과관리 - 과제 상세 정보 - 자료실 삭제
	  * @param vo
	  */
	public void deleteTbSdrsRecs(TbSdrsRecsVO vo) {
		delete("tbSdrsRecsDAO.deleteTbSdrsRecs", vo);		
	}

	
	/**
	  * @Method Name : selectTbSdrsRecs_CNT
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 8.
	  * @변경이력 : 
	  * @Method 설명 :연구성과관리 - 과제 상세 정보 - 자료실 게시물 CNT
	  * @param vo
	  * @return
	  */
	public int selectTbSdrsRecs_CNT(TbSdrsRecsVO vo) {
		return (int)select("tbSdrsRecsDAO.selectTbSdrsRecs_CNT", vo);		
	}

	/**
	  * @Method Name : selectTbSdrsRecs_Detail
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 8.
	  * @변경이력 : 
	  * @Method 설명 :연구성과관리 - 과제 상세 정보 - 자료실 게시물 상세보기
	  * @param vo
	  * @return
	  */
	public TbSdrsRecsVO selectTbSdrsRecs_Detail(TbSdrsRecsVO vo) {
		// TODO Auto-generated method stub
		return (TbSdrsRecsVO) select("tbSdrsRecsDAO.selectTbSdrsRecs_Detail",vo);
	}

	/**
	  * @Method Name : updateTbSdrsRecs_rdcntUp
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 8.
	  * @변경이력 : 
	  * @Method 설명 :연구성과관리 - 과제 상세 정보 - 자료실 게시물 조회수 증가
	  * @param vo
	  */
	public void updateTbSdrsRecs_rdcntUp(TbSdrsRecsVO vo) {
		update("tbSdrsRecsDAO.updateTbSdrsRecs_rdcntUp", vo);
		
	}

}
