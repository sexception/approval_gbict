package egovframework.com.pohangTp.TbSdrs.service.impl;

import java.math.BigDecimal;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsBsnsActPlnFileVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsBsnsActPlnVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsComListVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsRelgOagVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsTaskReqstVO;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;

/**
 * @FileName : TbSdrsTaskReqstService.java
 * @Project : gbict
 * @Date : 2016. 8. 3. 
 * @작성자 : "이정우"
 * @변경이력 :
 * @프로그램 설명 : 연구성과관리 과재신청관리 DAO
 */

@Repository("tbSdrsTaskReqstDAO")
public class TbSdrsTaskReqstDAO extends EgovComAbstractDAO{
    
	
	public TbSdrsComListVO selectTbSdrsComList(BigDecimal taskReqstSeq) {
		return (TbSdrsComListVO) select ("tbSdrsTaskReqstDAO.selectTbSdrsComList", taskReqstSeq);
	}

    public List<?> selectTbSdrsTaskReqstList(TbSdrsComListVO vo) throws Exception {
    	return list ("tbSdrsTaskReqstDAO.selectTbSdrsTaskReqstList", vo);
    }

	public int selectTbSdrsTaskReqstListCnt(TbSdrsComListVO vo) {
		return (Integer) select ("tbSdrsTaskReqstDAO.selectTbSdrsTaskReqstListCnt", vo);
	}
	
	public TbSdrsTaskReqstVO selectTbSdrsTaskReqstInfo(BigDecimal taskReqstSeq) {
		return (TbSdrsTaskReqstVO) select ("tbSdrsTaskReqstDAO.selectTbSdrsTaskReqstInfo", taskReqstSeq);
	}
	
	public void insertTbSdrsTaskReqst(TbSdrsTaskReqstVO tbSdrsTaskReqstVO) throws Exception {
		
		insert("tbSdrsTaskReqstDAO.insertTbSdrsTaskReqst", tbSdrsTaskReqstVO);
	}
	
	public void insertTbSdrsRelgOag(TbSdrsRelgOagVO tbSdrsRelgOagVO) throws Exception {
		insert("tbSdrsTaskReqstDAO.insertTbSdrsRelgOag", tbSdrsRelgOagVO);
	}

	public void modifyTbSdrsTaskReqst(TbSdrsTaskReqstVO tbSdrsTaskReqstVO) throws Exception {
		update("tbSdrsTaskReqstDAO.modifyTbSdrsTaskReqst", tbSdrsTaskReqstVO);
		
	}
	
	public List<?> selectTbSdrsRelgOagPlnList(BigDecimal taskReqstSeq) {
		return list ("tbSdrsTaskReqstDAO.selectTbSdrsRelgOagPlnList", taskReqstSeq);
	}

	public void deleteTbSdrsRelgOagPln(BigDecimal relgoagSeq) {
		delete("tbSdrsTaskReqstDAO.deleteTbSdrsRelgOagPln", relgoagSeq);
	}

	public TbSdrsBsnsActPlnVO selectTbSdrsBsnsActPln(BigDecimal taskReqstSeq) {
		return (TbSdrsBsnsActPlnVO) select ("tbSdrsTaskReqstDAO.selectTbSdrsBsnsActPln", taskReqstSeq);
	}
	
	
	public void insertTbSdrsBsnsActPln(TbSdrsBsnsActPlnVO tbSdrsBsnsActPlnVO) {
		insert("tbSdrsTaskReqstDAO.insertTbSdrsBsnsActPln", tbSdrsBsnsActPlnVO);
	}
	
	public void modifyTbSdrsBsnsActPln(TbSdrsBsnsActPlnVO tbSdrsBsnsActPlnVO) {
		update("tbSdrsTaskReqstDAO.modifyTbSdrsBsnsActPln", tbSdrsBsnsActPlnVO);
	}
	
	public void insertTbSdrsBsnsActPlnFile(TbSdrsBsnsActPlnFileVO tbSdrsBsnsActPlnFileVO) {
		insert("tbSdrsTaskReqstDAO.insertTbSdrsBsnsActPlnFile", tbSdrsBsnsActPlnFileVO);
	}


	public List<?> selectTbSdrsBsnsActPlnFileList(BigDecimal taskReqstSeq) {
		return list ("tbSdrsTaskReqstDAO.selectTbSdrsBsnsActPlnFileList", taskReqstSeq);
	}

	public void deleteTbSdrsBsnsActPlnFile(BigDecimal bsnsActplnFileSeq) {
		delete("tbSdrsTaskReqstDAO.deleteTbSdrsBsnsActPlnFile", bsnsActplnFileSeq);
	}

	public void deleteTbSdrsTaskReqst(TbSdrsComListVO VO) {
		// TODO Auto-generated method stub
		update("tbSdrsTaskReqstDAO.deleteTbSdrsTaskReqst",VO);
	}

	public void updateTbSdrsTaskReqstComplate(TbSdrsComListVO vO) {
		// TODO Auto-generated method stub
		update("tbSdrsTaskReqstDAO.updateTbSdrsTaskReqstComplate",vO);
	}

}
