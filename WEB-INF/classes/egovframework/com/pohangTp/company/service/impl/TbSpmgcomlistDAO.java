package egovframework.com.pohangTp.company.service.impl;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractDAO;
import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.pohangTp.company.service.TbSpmgcomlistVO;
import egovframework.com.pohangTp.company.service.TbSpmgcomlistDefaultVO;

/**
 * @Class Name : TbSpmgcomlistDAO.java
 * @Description : TbSpmgcomlist DAO Class
 * @Modification Information
 *
 * @author 이영목
 * @since 20160528
 * @version 1.0
 * @see
 *  
 *  Copyright (C)  All right reserved.
 */

@Repository("tbSpmgcomlistDAO")
public class TbSpmgcomlistDAO extends EgovComAbstractDAO {

	/**
	 * tb_spmgcomlist을 등록한다.
	 * @param vo - 등록할 정보가 담긴 TbSpmgcomlistVO
	 * @return 등록 결과
	 * @exception Exception
	 */
    public String insertTbSpmgcomlist(TbSpmgcomlistVO vo) throws Exception {
        return (String)insert("tbSpmgcomlistDAO.insertTbSpmgcomlist_S", vo);
    }

    /**
	 * tb_spmgcomlist을 수정한다.
	 * @param vo - 수정할 정보가 담긴 TbSpmgcomlistVO
	 * @return void형
	 * @exception Exception
	 */
    public void updateTbSpmgcomlist(TbSpmgcomlistVO vo) throws Exception {
        update("tbSpmgcomlistDAO.updateTbSpmgcomlist_S", vo);
    }

    /**
	 * tb_spmgcomlist을 삭제한다.
	 * @param vo - 삭제할 정보가 담긴 TbSpmgcomlistVO
	 * @return void형 
	 * @exception Exception
	 */
    public void deleteTbSpmgcomlist(TbSpmgcomlistVO vo) throws Exception {
        delete("tbSpmgcomlistDAO.deleteTbSpmgcomlist_S", vo);
    }

    /**
	 * tb_spmgcomlist을 조회한다.
	 * @param vo - 조회할 정보가 담긴 TbSpmgcomlistVO
	 * @return 조회한 tb_spmgcomlist
	 * @exception Exception
	 */
    public TbSpmgcomlistVO selectTbSpmgcomlist(TbSpmgcomlistVO vo) throws Exception {
        return (TbSpmgcomlistVO) select("tbSpmgcomlistDAO.selectTbSpmgcomlist_S", vo);
    }

    /**
	 * tb_spmgcomlist 목록을 조회한다.
	 * @param searchMap - 조회할 정보가 담긴 Map
	 * @return tb_spmgcomlist 목록
	 * @exception Exception
	 */
    public List<?> selectTbSpmgcomlistList(TbSpmgcomlistVO searchVO) throws Exception {
        return list("tbSpmgcomlistDAO.selectTbSpmgcomlistList_D", searchVO);
    }

    /**
	 * tb_spmgcomlist 총 갯수를 조회한다.
	 * @param searchMap - 조회할 정보가 담긴 Map
	 * @return tb_spmgcomlist 총 갯수
	 * @exception
	 */
    public int selectTbSpmgcomlistListTotCnt(TbSpmgcomlistVO searchVO) {
        return (Integer)select("tbSpmgcomlistDAO.selectTbSpmgcomlistListTotCnt_S", searchVO);
    }

}
