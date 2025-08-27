package egovframework.com.pohangTp.TbSdrs.service.impl;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.pohangTp.TbSdrs.service.TbPartcptnVO;


/**
  * @FileName : TbPartcptnDAO.java
  * @Project : gbict
  * @Date : 2016. 8. 2. 
  * @작성자 : "JeonHanSeok"
  * @변경이력 :
  * @프로그램 설명 :
  */
@Repository("tbPartcptnDAO")
public class TbPartcptnDAO extends EgovComAbstractDAO{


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
    public String insertTbPartcptn_S(TbPartcptnVO vo) throws Exception {
        return (String)insert("TbPartcptnDAO.insertTbPartcptn_S", vo);
    }

    /**
	  * @Method Name : selectTbPartcptn_S
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 4.
	  * @변경이력 : 
	  * @Method 설명 : 연구성과관리 - 과제 상세 정보 - 참여율 조회
	  * @param vo
	  * @return
	  */
	public List<?> selectTbSdrsPartcptn_S(TbPartcptnVO vo) {
		return list("TbPartcptnDAO.selectTbSdrsPartcptn_S", vo);
	}
	
    
	/**
	  * @Method Name : modifyTbPartcptn_S
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 4.
	  * @변경이력 : 
	  * @Method 설명 : 연구성과관리 - 과제 상세 정보 - 참여율 수정
	  * @param vo
	  */
	public void modifyTbPartcptn_S(TbPartcptnVO vo){
		update("TbPartcptnDAO.modifyTbPartcptn_S", vo);
	}

	/**
	  * @Method Name : deleteTbPartcptn_S
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 4.
	  * @변경이력 : 
	  * @Method 설명 : 연구성과관리 - 과제 상세 정보 - 참여율 삭제
	  * @param vo
	  */
	public void deleteTbPartcptn_S(TbPartcptnVO vo) {
		delete("TbPartcptnDAO.deleteTbPartcptn_S", vo);		
	}

	/**
	  * @Method Name : selectTbSdrsPartcptnLast
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 10. 18.
	  * @변경이력 : 
	  * @Method 설명 : 연구성과관리 - 과제 상세 정보 - 최종참여율 조회
	  * @param vo
	  * @return
	  */
	public List<?> selectTbSdrsPartcptnLast(TbPartcptnVO vo) {
		// TODO Auto-generated method stub
		return list("TbPartcptnDAO.selectTbSdrsPartcptnLast", vo);
	}
	
	/**
	  * @Method Name : selectTbSdrsPartcptnID
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 10. 18.
	  * @변경이력 : 
	  * @Method 설명 : 연구성과관리 - 과제 상세 정보 - 등록인원 조회 
	  * @param vo
	  * @return
	  */
	public int selectTbSdrsPartcptnID(TbPartcptnVO vo) {
		// TODO Auto-generated method stub
		return (int) select("TbPartcptnDAO.selectTbSdrsPartcptnID", vo);
	}

	public List<TbPartcptnVO> selectPopupTbPartcptn_S(TbPartcptnVO vo) {
		// TODO Auto-generated method stub
		return (List<TbPartcptnVO>) list("TbPartcptnDAO.selectPopupTbPartcptn_S", vo);
	}

	public int selectPopupTbPartcptn_cnt(TbPartcptnVO searchVO) {
		// TODO Auto-generated method stub
		return (int) select("TbPartcptnDAO.selectPopupTbPartcptn_cnt", searchVO);
	}

	public List<TbPartcptnVO> selectTbPartcptn_Group(TbPartcptnVO vo) {
		// TODO Auto-generated method stub
		return (List<TbPartcptnVO>) list("TbPartcptnDAO.selectTbPartcptn_Group", vo);
	}

	public int selectPopupTbPartcptn_lastList_cnt(TbPartcptnVO searchVO) {
		// TODO Auto-generated method stub
		return (int) select("TbPartcptnDAO.selectPopupTbPartcptn_lastList_cnt", searchVO);
	}

	public List<TbPartcptnVO> selectPopupTbPartcptn_lastList(TbPartcptnVO vo) {
		// TODO Auto-generated method stub
		return (List<TbPartcptnVO>) list("TbPartcptnDAO.selectPopupTbPartcptn_lastList", vo);
	}

}
