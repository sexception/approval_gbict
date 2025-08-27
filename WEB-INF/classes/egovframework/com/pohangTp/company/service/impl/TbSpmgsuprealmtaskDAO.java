package egovframework.com.pohangTp.company.service.impl;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractDAO;
import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.pohangTp.company.service.TbSpmgcomlistVO;
import egovframework.com.pohangTp.company.service.TbSpmgsuprealmtaskVO;

/**
 * @Class Name : TbSpmgsuprealmtaskDAO.java
 * @Description : TbSpmgsuprealmtask DAO Class
 * @Modification Information
 *
 * @author 이영목
 * @since 20160826
 * @version 1.0
 * @see
 *  
 *  Copyright (C)  All right reserved.
 */

@Repository("tbSpmgsuprealmtaskDAO")
public class TbSpmgsuprealmtaskDAO extends EgovComAbstractDAO {

	/**
	 * tb_spmgsuprealmtask을 등록한다.
	 * @param vo - 등록할 정보가 담긴 TbSpmgsuprealmtaskVO
	 * @return 등록 결과
	 * @exception Exception
	 */
    public String insertTbSpmgsuprealmtask(TbSpmgsuprealmtaskVO vo) throws Exception {
        return (String)insert("tbSpmgsuprealmtaskDAO.insertTbSpmgsuprealmtask_S", vo);
    }

    /**
	 * tb_spmgsuprealmtask을 수정한다.
	 * @param vo - 수정할 정보가 담긴 TbSpmgsuprealmtaskVO
	 * @return void형
	 * @exception Exception
	 */
    public void updateTbSpmgsuprealmtask(TbSpmgsuprealmtaskVO vo) throws Exception {
        update("tbSpmgsuprealmtaskDAO.updateTbSpmgsuprealmtask_S", vo);
    }

    /**
	 * tb_spmgsuprealmtask을 삭제한다.
	 * @param vo - 삭제할 정보가 담긴 TbSpmgsuprealmtaskVO
	 * @return void형 
	 * @exception Exception
	 */
    public void deleteTbSpmgsuprealmtask(TbSpmgsuprealmtaskVO vo) throws Exception {
        delete("tbSpmgsuprealmtaskDAO.deleteTbSpmgsuprealmtask_S", vo);
    }

    /**
	 * tb_spmgsuprealmtask을 조회한다.
	 * @param vo - 조회할 정보가 담긴 TbSpmgsuprealmtaskVO
	 * @return 조회한 tb_spmgsuprealmtask
	 * @exception Exception
	 */
    public TbSpmgsuprealmtaskVO selectTbSpmgsuprealmtask(TbSpmgsuprealmtaskVO vo) throws Exception {
        return (TbSpmgsuprealmtaskVO) select("tbSpmgsuprealmtaskDAO.selectTbSpmgsuprealmtask_S", vo);
    }

    public List<TbSpmgsuprealmtaskVO> selectTbSpmgsuprealmtaskList(TbSpmgcomlistVO vo) throws Exception {
        return (List<TbSpmgsuprealmtaskVO>)list("tbSpmgsuprealmtaskDAO.selectTbSpmgsuprealmtaskList", vo);
    }

	public void deleteTbSpmgsuprealmtask_all(TbSpmgsuprealmtaskVO vo) {
		// TODO Auto-generated method stub
		delete("tbSpmgsuprealmtaskDAO.deleteTbSpmgsuprealmtask_all",vo);
	}

    
}
