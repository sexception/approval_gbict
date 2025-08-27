package egovframework.com.pohangTp.TbDti.service.impl;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.pohangTp.TbDti.service.TbDtiDefaultVO;
import egovframework.com.pohangTp.TbDti.service.TbDtiVO;


/**
  * @FileName : TbDtiDAO.java
  * @Project : gbict
  * @Date : 2016. 10. 27
  * @작성자 : "JeonHanSeok"
  * @변경이력 :
  * @프로그램 설명 : 수요조사  DAO
  */
@Repository("tbDtiDAO")
public class TbDtiDAO extends EgovComAbstractDAO{

	
    /**
      * @Method Name : insertTbDti
      * @작성자 : "JeonHanSeok"
      * @작성일 : 2016. 10. 27.
      * @변경이력 : 
      * @Method 설명 :수요조사 insert
      * @param vo
      * @throws Exception
      */
    void insertTbDti(TbDtiVO vo) throws Exception {
    	 insert("TbDtiDAO.insertTbDti_S", vo);
	}    
    
    /**
	 * @Method Name : selectTbDti
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 10. 27.
	 * @변경이력 :
	 * @Method 설명 : 목록을 조회한다
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return 수요조사 List
	 * @throws Exception
	 */    
    List<?> selectTbDti(TbDtiDefaultVO searchVO) throws Exception {
		return list("TbDtiDAO.selectTbDti_S", searchVO);
	}
    
    /**
	 * @Method Name : selectTbDti_cnt
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 20160907
	 * @변경이력 :
	 * @Method 설명 : 총 갯수를 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return selectTbDti 총 갯수
	 * @throws Exception
	 */    
    int selectTbDti_cnt(TbDtiDefaultVO searchVO) throws Exception{
    	return (int) select("TbDtiDAO.selectbDti_cnt", searchVO);
	}    
      
  
    /**
      * @Method Name : selectTbDti_detail
      * @작성자 : "JeonHanSeok"
      * @작성일 : 2016. 10. 27.
      * @변경이력 : 
      * @Method 설명 :수요조사 상세보기
      * @param vo
      * @return
      * @throws Exception
      */
    TbDtiVO selectTbDti_detail(TbDtiVO vo) throws Exception{
    	return (TbDtiVO) select("TbDtiDAO.selectTbDti_detail_S", vo);
	}    
    
    
    /**
	 * @Method Name : selectBsnspblancListTotCnt
	 * @작성자 : 채종욱
	 * @작성일 : 20160811
	 * @변경이력 :
	 * @Method 설명 : 총 갯수를 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return tb_spmgbsnspblanc 총 갯수
	 * @throws Exception
	 */    
    int selectTbDti_totalCnt() throws Exception{
    	return (int) select("TbDtiDAO.selectTbDti_totalCnt");
	}    
    
       
    /**
      * @Method Name : updateTbDti
      * @작성자 : "JeonHanSeok"
      * @작성일 : 2016. 10. 27.
      * @변경이력 : 
      * @Method 설명 :수요조사 수정
      * @param vo
      * @throws Exception
      */
    void updateTbDti(TbDtiVO vo) throws Exception{
    	update("TbDtiDAO.updateTbDti_S",vo);
	}    
    
    
     /**
      * @Method Name : deleteTbDti
      * @작성자 : "JeonHanSeok"
      * @작성일 : 2016. 10. 27.
      * @변경이력 : 
      * @Method 설명 :수요조사 삭재
      * @param vo
      * @throws Exception
      */
    void deleteTbDti(TbDtiVO vo) throws Exception{
    	delete("TbDtiDAO.deleteTbDti",vo);
	}

	public List<?> selectTbDti_company(TbDtiDefaultVO searchVO) {
		// TODO Auto-generated method stub
		return  list("TbDtiDAO.selectTbDti_company", searchVO);
	}

	public int selectTbDti_cnt_company(TbDtiDefaultVO searchVO) {
		// TODO Auto-generated method stub
		return (int) select("TbDtiDAO.selectbDti_cnt_company", searchVO);
	}    
    

	
}
