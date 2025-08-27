package egovframework.com.pohangTp.TbSpmg.service.impl;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.pohangTp.TbSpmg.service.BsnspblancDefaultVO;
import egovframework.com.pohangTp.TbSpmg.service.BsnspblancVO;
import egovframework.com.pohangTp.TbSpmg.service.TbBsnsProgressCmtVO;


/**
* @FileName : BsnspblancDAO.java
* @Project : gbict
* @최초작성일 : 20160811
* @작성자 : 채종욱"
* @변경이력 :
* @프로그램 설명: 공고 관리의 리턴을 위한 Service interface
*/
@Repository("bsnspblancDAO")
public class BsnspblancDAO extends EgovComAbstractDAO {    
	
	/**
	 * @Method Name : insertBsnspblanc_s
	 * @작성자 : 채종욱
	 * @작성일 : 20160811
	 * @변경이력 :
	 * @Method 설명 : 지원사업 공고관리 insert
	 * @param 등록할 정보가 담긴 bsnspblancVO
	 * @return 등록 결과
	 * @throws Exception
	 */
	public String insertBsnspblanc_S(BsnspblancVO vo) throws Exception {
	       return (String)insert("BsnspblancDAO.insertBsnspblanc_S", vo);
	}
	
	/**
	 * tb_spmgbsnspblanc 목록을 조회한다.
	 * @param searchMap - 조회할 정보가 담긴 Map
	 * @return tb_spmgbsnspblanc 목록
	 * @exception Exception
	 */
	public List<?> selectBsnspblanc_S(BsnspblancDefaultVO vo) {
		return list("BsnspblancDAO.selectBsnspblanc_S", vo);
	}

	public int selectTbSdrsPblanc_cnt(BsnspblancDefaultVO vo) {
		return (int)select("BsnspblancDAO.selectBsnspblanc_cnt",vo);
	}	
	
	public List<?> selectBsnspblanc_progres(BsnspblancDefaultVO vo) {
		return list("BsnspblancDAO.selectBsnspblanc_progres", vo);
	}

	public int selectBsnspblanc_progres_cnt(BsnspblancDefaultVO vo) {
		return (int)select("BsnspblancDAO.selectBsnspblanc_progres_cnt",vo);
	}	
	
	public List<?> selectBsnspblanc_complt(BsnspblancDefaultVO vo) {
		return list("BsnspblancDAO.selectBsnspblanc_complt", vo);
	}

	public int selectBsnspblanc_complt_cnt(BsnspblancDefaultVO vo) {
		return (int)select("BsnspblancDAO.selectBsnspblanc_complt_cnt",vo);
	}	
	
	
	/**
	 * tb_spmgbsnspblanc을 조회한다.
	 * @param vo - 조회할 정보가 담긴 TbSpmgbsnspblancVO
	 * @return 조회한 tb_spmgbsnspblanc
	 * @exception Exception
	 */
	public BsnspblancVO selectBsnspblanc_Detail(BsnspblancVO vo) {
		// TODO Auto-generated method stub
		return (BsnspblancVO) select("BsnspblancDAO.selectBsnspblanc_Detail" ,vo);
	}
	
	/**
	 * tb_spmgbsnspblanc 총 갯수를 조회한다.
	 * @param searchMap - 조회할 정보가 담긴 Map
	 * @return tb_spmgbsnspblanc 총 갯수
	 * @exception
	 */
	public int selectBsnspblanc_totalCnt(){
		return (int)select("BsnspblancDAO.selectBsnspblanc_totalCnt");
	}
	
	
	/**
	 * tb_spmgbsnspblanc을 수정한다.
	 * @param vo - 수정할 정보가 담긴 TbSpmgbsnspblancVO
	 * @return void형
	 * @exception Exception
	 */
	public void updateBsnspblanc_S(BsnspblancVO vo){
		update("BsnspblancDAO.updateBsnspblanc_S", vo);
	}
	/**
	 * tb_spmgbsnspblanc을 수정한다.(사업완료)
	 * @param vo - 수정할 정보가 담긴 TbSpmgbsnspblancVO
	 * @return void형
	 * @exception Exception
	 */
	public void updateBsnspblanc_Apply(BsnspblancVO vo){
		update("BsnspblancDAO.updateBsnspblanc_Apply", vo);
	}
	/**
	 * tb_spmgbsnspblanc을 삭제한다.
	 * @param vo - 삭제할 정보가 담긴 TbSpmgbsnspblancVO
	 * @return void형 
	 * @exception Exception
	 */	
	public void deleteBsnspblanc_S(BsnspblancVO vo) {
		delete("BsnspblancDAO.deleteBsnspblanc_S", vo);		
	}

	public int selectBsnspblanc_checkAuth(BsnspblancVO vo) {
		// TODO Auto-generated method stub
		return (int) select("BsnspblancDAO.selectBsnspblanc_checkAuth",vo);
	}

	public int selectIsTask(BsnspblancVO vo) {
		// TODO Auto-generated method stub
		return (int) select("BsnspblancDAO.selectIsTask",vo);
	}
	
	public void insertBsnsProgressCmt(TbBsnsProgressCmtVO tbBsnsProgressCmtVO) {
		// TODO Auto-generated method stub
		insert("BsnspblancDAO.insertBsnsProgressCmt",tbBsnsProgressCmtVO);
	}

	
	public void updateBsnsProgressCmt(TbBsnsProgressCmtVO tbBsnsProgressCmtVO) {
		// TODO Auto-generated method stub
		update("BsnspblancDAO.updateBsnsProgressCmt",tbBsnsProgressCmtVO);
	}

	
	public void deleteBsnsProgressCmt(TbBsnsProgressCmtVO tbBsnsProgressCmtVO) {
		// TODO Auto-generated method stub
		delete("BsnspblancDAO.deleteBsnsProgressCmt",tbBsnsProgressCmtVO);
	}

	
	public List<?> selectBsnsProgressCmt(TbBsnsProgressCmtVO tbBsnsProgressCmtVO) {
		// TODO Auto-generated method stub
		return list("BsnspblancDAO.selectBsnsProgressCmt",tbBsnsProgressCmtVO);
	}

	
	public List<?> selectBsnsProgressCmtGroupBy() {
		// TODO Auto-generated method stub
		return list("BsnspblancDAO.selectBsnsProgressCmtGroupBy");
	}

}
