package egovframework.com.pohangTp.TbSpmg.service.impl;

import java.math.BigDecimal;
import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.pohangTp.TbSpmg.service.TbSpmgSuprealmVO;

@Repository("tbSpmgSuprealmDAO")
public class TbSpmgSuprealmDAO extends EgovComAbstractDAO {	
	
	/**
	 * @Method Name : insertTbSpmgSuprealm
	 * @작성자 : 채종욱
	 * @작성일 : 20160819
	 * @변경이력 :
	 * @Method 설명 : 
	 * @param 
	 * @return void
	 * @throws Exception
	 */
	public String insertTbSpmgSuprealm_S(TbSpmgSuprealmVO vo) throws Exception{
		return (String)insert("TbSpmgSuprealmDAO.insertTbSpmgSuprealm_S", vo);
	}
	
	/**
	 * @Method Name : selectTbSpmgSuprealm_s
	 * @작성자 : 채종욱
	 * @작성일 : 20160819
	 * @변경이력 :
	 * @Method 설명 : 
	 * @param 
	 * @return 
	 * @throws Exception
	 */
	public List<?> selectTbSpmgSuprealm_s(BigDecimal bsnsPblanc) throws Exception {
		return list ("TbSpmgSuprealmDAO.selectTbSpmgSuprealm_s", bsnsPblanc);		
	}
	
	/**
	 * @Method Name : updateTbSpmgSuprealm_s
	 * @작성자 : 채종욱
	 * @작성일 : 20160811
	 * @변경이력 :
	 * @Method 설명 : 
	 * @param 
	 * @return void형
	 * @throws Exception
	 */
	public void updateTbSpmgSuprealm_s(TbSpmgSuprealmVO vo) throws Exception{
		update("TbSpmgSuprealmDAO.updateTbSpmgSuprealm_s", vo);
	}	
	
	/**
	 * @Method Name : deleteTbSpmgSuprealm_s
	 * @작성자 : 채종욱
	 * @작성일 : 20160811
	 * @변경이력 :
	 * @Method 설명 : 
	 * @param 
	 * @return void형
	 * @throws Exception
	 */
	public void deleteTbSpmgSuprealm_s(TbSpmgSuprealmVO vo) throws Exception{
		delete("TbSpmgSuprealmDAO.deleteTbSpmgSuprealm_s", vo);
	}
	
	/**
	 * @Method Name : selectTbSpmgSuprealm_option
	 * @작성자 : 채종욱
	 * @작성일 : 20160823
	 * @변경이력 :
	 * @Method 설명 : 지원유형을 select-option에 넣기 위해 불러오는 부분
	 * @param 
	 * @return 
	 * @throws Exception
	 */
	public List<?> selectTbSpmgSuprealm_option(BigDecimal bsnsPblanc) throws Exception{
		return list ("TbSpmgSuprealmDAO.selectTbSpmgSuprealm_option", bsnsPblanc);
	}

	public void deleteTbSpmgSuprealm_all(BigDecimal vo) {
		// TODO Auto-generated method stub
		delete("TbSpmgSuprealmDAO.deleteTbSpmgSuprealm_all",vo);
	}
	
	

}
