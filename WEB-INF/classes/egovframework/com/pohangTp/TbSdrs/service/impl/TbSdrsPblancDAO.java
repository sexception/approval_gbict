package egovframework.com.pohangTp.TbSdrs.service.impl;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.eplatform.gscc.service.TbCompanyinfoDefaultVO;
import egovframework.com.eplatform.gscc.service.TbCompanyinfoVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsPblancDefaultVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsPblancVO;


/**
  * @FileName : TbSdrsPblancDAO.java
  * @Project : gbict
  * @Date : 2016. 8. 2. 
  * @작성자 : "JeonHanSeok"
  * @변경이력 :
  * @프로그램 설명 :
  */
@Repository("tbSdrsPblancDAO")
public class TbSdrsPblancDAO extends EgovComAbstractDAO{


    /**
      * @Method Name : insertTbSdrsPblanc_S
      * @작성자 : "JeonHanSeok"
      * @작성일 : 2016. 8. 4.
      * @변경이력 : 
      * @Method 설명 : 연구성과관리 - 공고정보 등록
      * @param vo
      * @return
      * @throws Exception
      */
    public String insertTbSdrsPblanc_S(TbSdrsPblancVO vo) throws Exception {
        return (String)insert("TbSdrsPblancDAO.insertTbSdrsPblanc_S", vo);
    }

	/**
	  * @Method Name : selectTbSdrsPblanc_S
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 4.
	  * @변경이력 : 
	  * @Method 설명 : 연구성과관리 - 공고정보 리스트
	  * @param vo
	  * @return
	  */
	public List<?> selectTbSdrsPblanc_S(TbSdrsPblancDefaultVO vo) {
		return list("TbSdrsPblancDAO.selectTbSdrsPblanc_S", vo);
	}

	/**
	  * @Method Name : selectTbSdrsPblanc_cnt
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 4.
	  * @변경이력 : 
	  * @Method 설명 : 연구성과관리 - 공고정보 리스트 cnt
	  * @param vo
	  * @return
	  */
	public int selectTbSdrsPblanc_cnt(TbSdrsPblancDefaultVO vo) {
		return (int)select("TbSdrsPblancDAO.selectTbSdrsPblanc_cnt",vo);
	}

	/**
	  * @Method Name : selectTbSdrsPblanc_Detail
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 4.
	  * @변경이력 : 
	  * @Method 설명 : 연구성과관리 - 공고정보 상세보기
	  * @param vo
	  * @return
	  */
	public TbSdrsPblancVO selectTbSdrsPblanc_Detail(TbSdrsPblancVO vo) {
		// TODO Auto-generated method stub
		return (TbSdrsPblancVO) select("TbSdrsPblancDAO.selectTbSdrsPblanc_Detail" ,vo);
	}
	
	/**
	  * @Method Name : selectTbSdrsPblanc_totalCnt
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 4.
	  * @변경이력 : 
	  * @Method 설명 : 연구성과관리 - 공고정보의 총 갯수
	  * @return
	  */
	public int selectTbSdrsPblanc_totalCnt(){
		return (int)select("TbSdrsPblancDAO.selectTbSdrsPblanc_totalCnt");
	}
	
	/**
	  * @Method Name : modifyTbSdrsPblanc_S
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 4.
	  * @변경이력 : 
	  * @Method 설명 : 연구성과관리 공고정보 수정
	  * @param vo
	  */
	public void modifyTbSdrsPblanc_S(TbSdrsPblancVO vo){
		update("TbSdrsPblancDAO.modifyTbSdrsPblanc_S", vo);
	}

	/**
	  * @Method Name : deleteTbSdrsPblanc_S
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 4.
	  * @변경이력 : 
	  * @Method 설명 : 연구성과관리 공고정보 삭제
	  * @param vo
	  */
	public void deleteTbSdrsPblanc_S(TbSdrsPblancVO vo) {
		delete("TbSdrsPblancDAO.deleteTbSdrsPblanc_S", vo);		
	}
	
	public List<?> selectTbSdrsPblancPopup(TbSdrsPblancDefaultVO vo) {
		return list("TbSdrsPblancDAO.selectTbSdrsPblancPopup", vo);
	}

	/**
	  * @Method Name : selectTbSdrsPblanc_cnt
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 4.
	  * @변경이력 : 
	  * @Method 설명 : 연구성과관리 - 공고정보 리스트 cnt
	  * @param vo
	  * @return
	  */
	public int selectTbSdrsPblancPopup_cnt(TbSdrsPblancDefaultVO vo) {
		return (int)select("TbSdrsPblancDAO.selectTbSdrsPblancPopup_cnt",vo);
	}	
	
}
