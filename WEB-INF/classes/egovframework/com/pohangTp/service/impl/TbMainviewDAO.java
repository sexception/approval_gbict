package egovframework.com.pohangTp.service.impl;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.pohangTp.service.TbMainviewVO;

/**
 * @Class Name : TbMainviewDAO.java
 * @Description : TbMainview DAO Class
 * @Modification Information
 *
 * @author 이영목
 * @since 20160908
 * @version 1.0
 * @see
 *  
 *  Copyright (C)  All right reserved.
 */

@Repository("tbMainviewDAO")
public class TbMainviewDAO extends EgovComAbstractDAO {

	/**
	 * tb_mainview을 등록한다.
	 * @param vo - 등록할 정보가 담긴 TbMainviewVO
	 * @return 등록 결과
	 * @exception Exception
	 */
    public String insertTbMainview(TbMainviewVO vo) throws Exception {
        return (String)insert("tbMainviewDAO.insertTbMainview_S", vo);
    }

    /**
	 * tb_mainview을 수정한다.
	 * @param vo - 수정할 정보가 담긴 TbMainviewVO
	 * @return void형
	 * @exception Exception
	 */
    public void updateTbMainview(TbMainviewVO vo) throws Exception {
        update("tbMainviewDAO.updateTbMainview_S", vo);
    }

    public void updateTbMainviewIndex(TbMainviewVO vo) throws Exception {
        update("tbMainviewDAO.updateTbMainviewIndex", vo);
    }
    
    public void updateTbMainviewCollapse(TbMainviewVO vo) throws Exception {
        update("tbMainviewDAO.updateTbMainviewCollapse", vo);
    }

    public void updateTbMainviewleftHidden(TbMainviewVO vo) throws Exception {
        update("tbMainviewDAO.updateTbMainviewleftHidden", vo);
    }
    
    
    public void updateTbMainviewrightHidden(TbMainviewVO vo) throws Exception {
		// TODO Auto-generated method stub
    	update("tbMainviewDAO.updateTbMainviewrightHidden", vo);
	}
    /**
	 * tb_mainview을 삭제한다.
	 * @param vo - 삭제할 정보가 담긴 TbMainviewVO
	 * @return void형 
	 * @exception Exception
	 */
    public void deleteTbMainview(TbMainviewVO vo) throws Exception {
        delete("tbMainviewDAO.deleteTbMainview_S", vo);
    }

    /**
	 * tb_mainview을 조회한다.
	 * @param vo - 조회할 정보가 담긴 TbMainviewVO
	 * @return 조회한 tb_mainview
	 * @exception Exception
	 */
    public TbMainviewVO selectTbMainview(TbMainviewVO vo) throws Exception {
        return (TbMainviewVO) select("tbMainviewDAO.selectTbMainview_S", vo);
    }

    /**
	 * tb_mainview 목록을 조회한다.
	 * @param searchMap - 조회할 정보가 담긴 Map
	 * @return tb_mainview 목록
	 * @exception Exception
	 */
    public List<?> selectTbMainviewList(TbMainviewVO searchVO) throws Exception {
        return list("tbMainviewDAO.selectTbMainviewList_D", searchVO);
    }

    /**
	 * tb_mainview 총 갯수를 조회한다.
	 * @param searchMap - 조회할 정보가 담긴 Map
	 * @return tb_mainview 총 갯수
	 * @exception
	 */
    public int selectTbMainviewListTotCnt(TbMainviewVO searchVO) {
        return (Integer)select("tbMainviewDAO.selectTbMainviewListTotCnt_S", searchVO);
    }

}
