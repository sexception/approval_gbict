package egovframework.com.pohangTp.fund.service.impl;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.pohangTp.fund.service.FundVO;
import egovframework.com.pohangTp.fund.service.TbLocalfundVO;

/**
 * @Class Name : TbLocalfundDAO.java
 * @Description : TbLocalfund DAO Class
 * @Modification Information
 *
 * @author 이영목
 * @since 20170328
 * @version 1.0
 * @see
 *  
 *  Copyright (C)  All right reserved.
 */

@Repository("tbLocalfundDAO")
public class TbLocalfundDAO extends EgovComAbstractDAO {

	/**
	 * tb_localfund을 등록한다.
	 * @param vo - 등록할 정보가 담긴 TbLocalfundVO
	 * @return 등록 결과
	 * @exception Exception
	 */
    public String insertTbLocalfund(TbLocalfundVO vo) throws Exception {
        return (String)insert("tbLocalfundDAO.insertTbLocalfund_S", vo);
    }

    /**
	 * tb_localfund을 수정한다.
	 * @param vo - 수정할 정보가 담긴 TbLocalfundVO
	 * @return void형
	 * @exception Exception
	 */
    public void updateTbLocalfund(TbLocalfundVO vo) throws Exception {
        update("tbLocalfundDAO.updateTbLocalfund_S", vo);
    }

    /**
	 * tb_localfund을 삭제한다.
	 * @param vo - 삭제할 정보가 담긴 TbLocalfundVO
	 * @return void형 
	 * @exception Exception
	 */
    public void deleteTbLocalfund(TbLocalfundVO vo) throws Exception {
        delete("tbLocalfundDAO.deleteTbLocalfund_S", vo);
    }

    /**
	 * tb_localfund을 조회한다.
	 * @param vo - 조회할 정보가 담긴 TbLocalfundVO
	 * @return 조회한 tb_localfund
	 * @exception Exception
	 */
    public TbLocalfundVO selectTbLocalfund(TbLocalfundVO vo) throws Exception {
        return (TbLocalfundVO) select("tbLocalfundDAO.selectTbLocalfund_S", vo);
    }

    /**
	 * tb_localfund 목록을 조회한다.
	 * @param searchMap - 조회할 정보가 담긴 Map
	 * @return tb_localfund 목록
	 * @exception Exception
	 */
    public List<?> selectTbLocalfundList(TbLocalfundVO searchVO) throws Exception {
        return list("tbLocalfundDAO.selectTbLocalfundList_D", searchVO);
    }

    /**
	 * tb_localfund 총 갯수를 조회한다.
	 * @param searchMap - 조회할 정보가 담긴 Map
	 * @return tb_localfund 총 갯수
	 * @exception
	 */
    public int selectTbLocalfundListTotCnt(TbLocalfundVO searchVO) {
        return (Integer)select("tbLocalfundDAO.selectTbLocalfundListTotCnt_S", searchVO);
    }
    
    public String selectMngNm(TbLocalfundVO tbLocalfundVO) throws Exception{
		return (String) select("tbLocalfundDAO.selectMngNm",tbLocalfundVO);
	}
	
	public List<?> selectCodes() throws Exception {
		return list("tbLocalfundDAO.selectCodes");
	}
	public List<?> selectCom108Codes() throws Exception {
		return list("tbLocalfundDAO.selectCom108Codes");
	}
	public void insertTbLocalfund_S(TbLocalfundVO tbLocalfundVO) throws Exception{
		insert("tbLocalfundDAO.insertTbLocalfund_S",tbLocalfundVO);
	}
	
	public void updateTbLocalfund_atchFile(TbLocalfundVO vo) throws Exception {
	     update("tbLocalfundDAO.updateTbLocalfund_atchFile", vo);
    }
	
	public TbLocalfundVO selectTbLocalFund(TbLocalfundVO tbLocalfundVO) throws Exception{
		return (TbLocalfundVO) select("tbLocalfundDAO.selectTbLocalfund_S",tbLocalfundVO);
	}
	
	public void updateTbLocalFund_approState(TbLocalfundVO tbLocalfundVO) throws Exception{
		update("tbLocalfundDAO.updateTbLocalFund_approState", tbLocalfundVO);
	}
	public List<?> selectFindManager(TbLocalfundVO tbLocalfundVO) throws Exception {
		return list("tbLocalfundDAO.selectFindManager",tbLocalfundVO);
	}
	public int selectFindManagerCnt(TbLocalfundVO tbLocalfundVO)throws Exception {
		return (int) select("tbLocalfundDAO.selectFindManagerCnt",tbLocalfundVO);
	}

}
