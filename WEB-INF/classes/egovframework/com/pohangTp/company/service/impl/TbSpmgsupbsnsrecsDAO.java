package egovframework.com.pohangTp.company.service.impl;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractDAO;
import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.pohangTp.company.service.TbSpmgsupbsnsrecsVO;
import egovframework.com.pohangTp.company.service.TbSpmgsupbsnsrecsDefaultVO;

/**
 * @Class Name : TbSpmgsupbsnsrecsDAO.java
 * @Description : TbSpmgsupbsnsrecs DAO Class
 * @Modification Information
 *
 * @author 이영목
 * @since 20160831
 * @version 1.0
 * @see
 *  
 *  Copyright (C)  All right reserved.
 */

@Repository("tbSpmgsupbsnsrecsDAO")
public class TbSpmgsupbsnsrecsDAO extends EgovComAbstractDAO {

	/**
	 * tb_spmgsupbsnsrecs을 등록한다.
	 * @param vo - 등록할 정보가 담긴 TbSpmgsupbsnsrecsVO
	 * @return 등록 결과
	 * @exception Exception
	 */
    public String insertTbSpmgsupbsnsrecs(TbSpmgsupbsnsrecsVO vo) throws Exception {
        return (String)insert("tbSpmgsupbsnsrecsDAO.insertTbSpmgsupbsnsrecs_S", vo);
    }

    /**
	 * tb_spmgsupbsnsrecs을 수정한다.
	 * @param vo - 수정할 정보가 담긴 TbSpmgsupbsnsrecsVO
	 * @return void형
	 * @exception Exception
	 */
    public void updateTbSpmgsupbsnsrecs(TbSpmgsupbsnsrecsVO vo) throws Exception {
        update("tbSpmgsupbsnsrecsDAO.updateTbSpmgsupbsnsrecs_S", vo);
    }

    /**
	 * tb_spmgsupbsnsrecs을 삭제한다.
	 * @param vo - 삭제할 정보가 담긴 TbSpmgsupbsnsrecsVO
	 * @return void형 
	 * @exception Exception
	 */
    public void deleteTbSpmgsupbsnsrecs(TbSpmgsupbsnsrecsVO vo) throws Exception {
        delete("tbSpmgsupbsnsrecsDAO.deleteTbSpmgsupbsnsrecs_S", vo);
    }

    /**
	 * tb_spmgsupbsnsrecs을 조회한다.
	 * @param vo - 조회할 정보가 담긴 TbSpmgsupbsnsrecsVO
	 * @return 조회한 tb_spmgsupbsnsrecs
	 * @exception Exception
	 */
    public TbSpmgsupbsnsrecsVO selectTbSpmgsupbsnsrecs(TbSpmgsupbsnsrecsVO vo) throws Exception {
        return (TbSpmgsupbsnsrecsVO) select("tbSpmgsupbsnsrecsDAO.selectTbSpmgsupbsnsrecs_S", vo);
    }

    /**
	 * tb_spmgsupbsnsrecs 목록을 조회한다.
	 * @param searchMap - 조회할 정보가 담긴 Map
	 * @return tb_spmgsupbsnsrecs 목록
	 * @exception Exception
	 */
    public List<?> selectTbSpmgsupbsnsrecsList(TbSpmgsupbsnsrecsVO searchVO) throws Exception {
        return list("tbSpmgsupbsnsrecsDAO.selectTbSpmgsupbsnsrecsList_D", searchVO);
    }

    /**
	 * tb_spmgsupbsnsrecs 총 갯수를 조회한다.
	 * @param searchMap - 조회할 정보가 담긴 Map
	 * @return tb_spmgsupbsnsrecs 총 갯수
	 * @exception
	 */
    public int selectTbSpmgsupbsnsrecsListTotCnt(TbSpmgsupbsnsrecsVO searchVO) {
        return (Integer)select("tbSpmgsupbsnsrecsDAO.selectTbSpmgsupbsnsrecsListTotCnt_S", searchVO);
    }
    
    /**
   	 * tb_spmgsupbsnsrecs을 수정한다.(조회수 증가)
   	 * @param vo - 수정할 정보가 담긴 TbSpmgsupbsnsrecsVO
   	 * @return void형
   	 * @exception Exception
   	 */
    public void updateTbSpmgsupbsnsrecs_rdcntUp(TbSpmgsupbsnsrecsVO vo) throws Exception {
        update("tbSpmgsupbsnsrecsDAO.updateTbSpmgsupbsnsrecs_rdcntUp", vo);
    }

}
