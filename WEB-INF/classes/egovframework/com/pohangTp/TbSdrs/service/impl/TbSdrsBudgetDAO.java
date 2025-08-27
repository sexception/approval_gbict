package egovframework.com.pohangTp.TbSdrs.service.impl;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsBudgetVO;


/**
  * @FileName : TbSdrsBudgetDAO.java
  * @Project : gbict
  * @Date : 2016. 8. 9. 
  * @작성자 : "JeonHanSeok"
  * @변경이력 :
  * @프로그램 설명 : 연구성과관리의 과제상세정보 - 예산정보 DAO
  */
@Repository("tbSdrsBudgetDAO")
public class TbSdrsBudgetDAO extends EgovComAbstractDAO{


    /**
      * @Method Name : insertTbSdrsBudget_S
      * @작성자 : "JeonHanSeok"
      * @작성일 : 2016. 8. 9.
      * @변경이력 : 
      * @Method 설명 : 연구성과관리의 과제상세정보 - 예산정보 등록
      * @param vo
      * @return
      * @throws Exception
      */
    public String insertTbSdrsBudget_S(TbSdrsBudgetVO vo) throws Exception {
        return (String)insert("TbSdrsBudgetDAO.insertTbSdrsBudget_S", vo);
    }

    /**
	  * @Method Name : selectTbSdrsBudget_S
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 9.
	  * @변경이력 : 
	  * @Method 설명 : 연구성과관리의 과제상세정보 - 예산정보 조회
	  * @param vo
	  * @return
	  */
	public List<?> selectTbSdrsBudget_S(TbSdrsBudgetVO vo) {
		return list("TbSdrsBudgetDAO.selectTbSdrsBudget_S", vo);
	}
	
    
	/**
	  * @Method Name : modifyTbSdrsBudget_S
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 9.
	  * @변경이력 : 
	  * @Method 설명 : 연구성과관리의 과제상세정보 - 예산정보 수정
	  * @param vo
	  */
	public void modifyTbSdrsBudget_S(TbSdrsBudgetVO vo){
		update("TbSdrsBudgetDAO.modifyTbSdrsBudget_S", vo);
	}

	/**
	  * @Method Name : deleteTbSdrsBudget_S
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 8. 9.
	  * @변경이력 : 
	  * @Method 설명 : 연구성과관리의 과제상세정보 - 예산정보 삭제
	  * @param vo
	  */
	public void deleteTbSdrsBudget_S(TbSdrsBudgetVO vo) {
		delete("TbSdrsBudgetDAO.deleteTbSdrsBudget_S", vo);		
	}

}
