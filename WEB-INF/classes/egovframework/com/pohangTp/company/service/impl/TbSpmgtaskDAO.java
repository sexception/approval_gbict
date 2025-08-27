package egovframework.com.pohangTp.company.service.impl;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractDAO;
import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.pohangTp.company.service.TbSpmgcomlistVO;
import egovframework.com.pohangTp.company.service.TbSpmgtaskVO;
import egovframework.com.pohangTp.company.service.TbSpmgtaskDefaultVO;

/**
 * @Class Name : TbSpmgtaskDAO.java
 * @Description : TbSpmgtask DAO Class
 * @Modification Information
 *
 * @author 이영목
 * @since 20160828
 * @version 1.0
 * @see Copyright (C) All right reserved.
 */

@Repository("tbSpmgtaskDAO")
public class TbSpmgtaskDAO extends EgovComAbstractDAO {

	/**
	 * tb_spmgtask을 등록한다.
	 * 
	 * @param vo
	 *            - 등록할 정보가 담긴 TbSpmgtaskVO
	 * @return 등록 결과
	 * @exception Exception
	 */
	public String insertTbSpmgtask(TbSpmgtaskVO vo) throws Exception {
		return (String) insert("tbSpmgtaskDAO.insertTbSpmgtask_S", vo);
	}

	/**
	 * tb_spmgtask을 수정한다.
	 * 
	 * @param vo
	 *            - 수정할 정보가 담긴 TbSpmgtaskVO
	 * @return void형
	 * @exception Exception
	 */
	public void updateTbSpmgtask(TbSpmgtaskVO vo) throws Exception {
		update("tbSpmgtaskDAO.updateTbSpmgtask_S", vo);
	}

	public void updateTbSpmgtaskApply(TbSpmgtaskVO vo) throws Exception {
		update("tbSpmgtaskDAO.updateTbSpmgtaskApply", vo);
	}

	/**
	 * tb_spmgtask을 삭제한다.
	 * 
	 * @param vo
	 *            - 삭제할 정보가 담긴 TbSpmgtaskVO
	 * @return void형
	 * @exception Exception
	 */
	public void deleteTbSpmgtask(TbSpmgtaskVO vo) throws Exception {
		delete("tbSpmgtaskDAO.deleteTbSpmgtask_S", vo);
	}

	/**
	 * tb_spmgtask을 조회한다.
	 * 
	 * @param vo
	 *            - 조회할 정보가 담긴 TbSpmgtaskVO
	 * @return 조회한 tb_spmgtask
	 * @exception Exception
	 */
	public TbSpmgtaskVO selectTbSpmgtask(TbSpmgcomlistVO vo) throws Exception {
		return (TbSpmgtaskVO) select("tbSpmgtaskDAO.selectTbSpmgtask_S", vo);
	}

	/**
	 * tb_spmgtask 목록을 조회한다.
	 * 
	 * @param searchMap
	 *            - 조회할 정보가 담긴 Map
	 * @return tb_spmgtask 목록
	 * @exception Exception
	 */
	public List<?> selectTbSpmgtaskList(TbSpmgtaskDefaultVO searchVO) throws Exception {
		return list("tbSpmgtaskDAO.selectTbSpmgtaskList_D", searchVO);
	}

	/**
	 * tb_spmgtask 총 갯수를 조회한다.
	 * 
	 * @param searchMap
	 *            - 조회할 정보가 담긴 Map
	 * @return tb_spmgtask 총 갯수
	 * @exception
	 */
	public int selectTbSpmgtaskListTotCnt(TbSpmgtaskDefaultVO searchVO) {
		return (Integer) select("tbSpmgtaskDAO.selectTbSpmgtaskListTotCnt_S", searchVO);
	}

	/**
	 * tb_spmgtask 목록을 조회한다.
	 * 
	 * @param searchMap
	 *            - 조회할 정보가 담긴 Map
	 * @return tb_spmgtask 목록
	 * @exception Exception
	 */
	public List<?> selectTbSpmgTask_ProgessiveList(TbSpmgtaskVO vo) throws Exception {
		return list("tbSpmgtaskDAO.selectTbSpmgTask_ProgessiveList", vo);
	}

	/**
	 * tb_spmgtask 총 갯수를 조회한다.
	 * 
	 * @param searchMap
	 *            - 조회할 정보가 담긴 Map
	 * @return tb_spmgtask 총 갯수
	 * @exception
	 */
	public int selectTbSpmgTask_ProgessiveList_cnt(TbSpmgtaskVO vo) {
		return (Integer) select("tbSpmgtaskDAO.selectTbSpmgTask_ProgessiveList_cnt", vo);
	}

	public int selectTbSpmgtask_ReceptList_Cnt(TbSpmgtaskVO tbSpmgtaskVO) {
		// TODO Auto-generated method stub
		return (int) select("tbSpmgtaskDAO.selectTbSpmgtask_ReceptList_Cnt", tbSpmgtaskVO);
	}

	public List<?> selectTbSpmgtask_ReceptList(TbSpmgtaskVO tbSpmgtaskVO) {
		// TODO Auto-generated method stub
		return list("tbSpmgtaskDAO.selectTbSpmgtask_ReceptList", tbSpmgtaskVO);
	}

	public void updateTbSpmgtaskChange(TbSpmgtaskVO vo) {
		// TODO Auto-generated method stub
		update("tbSpmgtaskDAO.updateTbSpmgtaskChange",vo);
	}

	public List<?> selectTbSpmgTaskCompleteList(TbSpmgtaskVO tbSpmgtaskVO) throws Exception {
		// TODO Auto-generated method stub
		return list("tbSpmgtaskDAO.selectTbSpmgTaskCompleteList", tbSpmgtaskVO);
	}

	public int selectTbSpmgTaskCompleteList_cnt(TbSpmgtaskVO tbSpmgtaskVO) throws Exception {
		// TODO Auto-generated method stub
		return  (int) select("tbSpmgtaskDAO.selectTbSpmgTaskCompleteList_cnt", tbSpmgtaskVO);
	}
	
	public void updateTbSpmgEvlTask(TbSpmgtaskVO vo) {
		// TODO Auto-generated method stub
		update("tbSpmgEvlDAO.updateTbSpmgEvlTask",vo);
	}
}
