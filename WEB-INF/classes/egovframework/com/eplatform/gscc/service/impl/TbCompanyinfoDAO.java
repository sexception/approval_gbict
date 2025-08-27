package egovframework.com.eplatform.gscc.service.impl;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractDAO;
import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.eplatform.gscc.service.TbCompanyinfoVO;
import egovframework.com.eplatform.gscc.service.TbCompanyinfoDefaultVO;

/**
 * @Class Name : TbCompanyinfoDAO.java
 * @Description : TbCompanyinfo DAO Class
 * @Modification Information
 *
 * @author 이영목
 * @since 20160615
 * @version 1.0
 * @see
 *  
 *  Copyright (C)  All right reserved.
 */

@Repository("tbCompanyinfoDAO")
public class TbCompanyinfoDAO extends EgovComAbstractDAO{

	/**
	 * tb_companyinfo을 등록한다.
	 * @param vo - 등록할 정보가 담긴 TbCompanyinfoVO
	 * @return 등록 결과
	 * @exception Exception
	 */
    public String insertTbCompanyinfo(TbCompanyinfoVO vo) throws Exception {
        return (String)insert("tbCompanyinfoDAO.insertTbCompanyinfo_S", vo);
    }

    /**
	 * tb_companyinfo을 수정한다.
	 * @param vo - 수정할 정보가 담긴 TbCompanyinfoVO
	 * @return void형
	 * @exception Exception
	 */
    public void updateTbCompanyinfo(TbCompanyinfoVO vo) throws Exception {
        update("tbCompanyinfoDAO.updateTbCompanyinfo_S", vo);
    }

    /**
	 * tb_companyinfo을 삭제한다.
	 * @param vo - 삭제할 정보가 담긴 TbCompanyinfoVO
	 * @return void형 
	 * @exception Exception
	 */
    public void deleteTbCompanyinfo(TbCompanyinfoVO vo) throws Exception {
        delete("tbCompanyinfoDAO.deleteTbCompanyinfo_S", vo);
    }

    /**
	 * tb_companyinfo을 조회한다.
	 * @param vo - 조회할 정보가 담긴 TbCompanyinfoVO
	 * @return 조회한 tb_companyinfo
	 * @exception Exception
	 */
    public TbCompanyinfoVO selectTbCompanyinfo(TbCompanyinfoVO vo) throws Exception {
        return (TbCompanyinfoVO) select("tbCompanyinfoDAO.selectTbCompanyinfo_S", vo);
    }

    /**
	 * tb_companyinfo 목록을 조회한다.
	 * @param searchMap - 조회할 정보가 담긴 Map
	 * @return tb_companyinfo 목록
	 * @exception Exception
	 */
    public List<?> selectTbCompanyinfoList(TbCompanyinfoDefaultVO searchVO) throws Exception {
        return list("tbCompanyinfoDAO.selectTbCompanyinfoList_D", searchVO);
    }

    /**
	 * tb_companyinfo 총 갯수를 조회한다.
	 * @param searchMap - 조회할 정보가 담긴 Map
	 * @return tb_companyinfo 총 갯수
	 * @exception
	 */
    public int selectTbCompanyinfoListTotCnt(TbCompanyinfoDefaultVO searchVO) {
        return (Integer)select("tbCompanyinfoDAO.selectTbCompanyinfoListTotCnt_S", searchVO);
    }

    public long selectTbCompanyinfoID() {
		// TODO Auto-generated method stub
		return (long)select("tbCompanyinfoDAO.selectTbCompanyinfoID");
	}
}
