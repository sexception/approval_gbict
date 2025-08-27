package egovframework.com.eplatform.gscc.service.impl;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractDAO;
import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.eplatform.gscc.service.TbBusinessNoticeBoardVO;
import egovframework.com.eplatform.gscc.service.TbBusinessNoticeBoard;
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

@Repository("TbBusinessNoticeServiceDAO")
public class TbBusinessNoticeServiceDAO extends EgovComAbstractDAO{

	/**
	 * tb_companyinfo을 등록한다.
	 * @param vo - 등록할 정보가 담긴 TbCompanyinfoVO
	 * @return 등록 결과
	 * @exception Exception
	 */
    public void insertBusinessNotice(TbBusinessNoticeBoard vo) throws Exception {
       long nttId = (long)select("TbBusinessNoticeServiceDAO.selectMaxNttId");
       vo.setNttId(nttId);
       insert("TbBusinessNoticeServiceDAO.insertBusinessNoticeBbs", vo);
       insert("TbBusinessNoticeServiceDAO.insertBusinessNoticeBusi", vo);
    }

    /**
	 * tb_companyinfo을 수정한다.
	 * @param vo - 수정할 정보가 담긴 TbCompanyinfoVO
	 * @return void형
	 * @exception Exception
	 */
    public void updateBusinessNotice(TbBusinessNoticeBoard vo) throws Exception {
        update("TbBusinessNoticeServiceDAO.updateBusinessNoticeBbs", vo);
        update("TbBusinessNoticeServiceDAO.updateBusinessNoticeBusi", vo);
    }

    /**
	 * tb_companyinfo을 삭제한다.
	 * @param vo - 삭제할 정보가 담긴 TbCompanyinfoVO
	 * @return void형 
	 * @exception Exception
	 */
    public void deleteBusinessNotice(TbBusinessNoticeBoard vo) throws Exception {
        delete("TbBusinessNoticeServiceDAO.deleteBusinessNoticeBbs", vo);
    }

    /**
	 * tb_companyinfo을 조회한다.
	 * @param vo - 조회할 정보가 담긴 TbCompanyinfoVO
	 * @return 조회한 tb_companyinfo
	 * @exception Exception
	 */
    public TbBusinessNoticeBoardVO selectBusinessNotice(TbBusinessNoticeBoardVO vo) throws Exception {
        return (TbBusinessNoticeBoardVO) select("TbBusinessNoticeServiceDAO.selectBusinessNotice", vo);
    }

    /**
	 * tb_companyinfo 목록을 조회한다.
	 * @param searchMap - 조회할 정보가 담긴 Map
	 * @return tb_companyinfo 목록
	 * @exception Exception
	 */
    public List<?> selectBusinessNoticeList(TbBusinessNoticeBoardVO vo) throws Exception {
        return list("TbBusinessNoticeServiceDAO.selectBusinessNoticeList", vo);
    }

    /**
	 * tb_companyinfo 총 갯수를 조회한다.
	 * @param searchMap - 조회할 정보가 담긴 Map
	 * @return tb_companyinfo 총 갯수
	 * @exception
	 */
    public int selectBusinessNoticeListTotCnt(TbBusinessNoticeBoardVO vo) throws Exception{
        return (Integer)select("TbBusinessNoticeServiceDAO.selectBusinessNoticeListTotCnt", vo);
    }

//    public long selectTbCompanyinfoID() {
//		// TODO Auto-generated method stub
//		return (long)select("tbCompanyinfoDAO.selectTbCompanyinfoID");
//	}
}
