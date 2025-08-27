package egovframework.com.pohangTp.TbSdrs.service.impl;

import java.math.BigDecimal;
import java.util.List;




import java.util.Map;

import javax.annotation.Resource;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import egovframework.com.pohangTp.TbSdrs.service.TbSdrsBsnsActPlnFileVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsBsnsActPlnVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsComListVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsRelgOagVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsTaskReqstService;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsTaskReqstVO;
import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.fdl.cmmn.exception.FdlException;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;

/**
 * @FileName : TbSdrsTaskReqstServiceImpl.java
 * @Project : gbict
 * @Date : 2016. 8. 3. 
 * @작성자 : "이정우"
 * @변경이력 :
 * @프로그램 설명 : 연구성과관리 과재신청관리 ServiceImpl
 */

@Service("tbSdrsTaskReqstService")
public class TbSdrsTaskReqstServiceImpl extends EgovAbstractServiceImpl implements TbSdrsTaskReqstService {

	private static final Logger LOGGER = LoggerFactory.getLogger(TbSdrsTaskReqstServiceImpl.class);

	@Resource(name = "tbSdrsTaskReqstDAO")
	private TbSdrsTaskReqstDAO tbSdrsTaskReqstDAO;
	
	@Resource(name = "taskReqstSeqGnrService")
	private EgovIdGnrService taskReqstSeqIdgenService;
	
	@Resource(name = "relgOagSeqGnrService")
	private EgovIdGnrService relgOagSeqIdgenService;
	
	@Resource(name = "bsnsActPlnFileSeqGnrService")
	private EgovIdGnrService bsnsActPlnFileIdgenService;
	
	

	@Override
	public TbSdrsComListVO selectTbSdrsComList(BigDecimal taskReqstSeq) {
		return tbSdrsTaskReqstDAO.selectTbSdrsComList(taskReqstSeq);
	}
	
	@Override
	public List<?> selectTbSdrsTaskReqstList(TbSdrsComListVO vo) throws Exception {
		return tbSdrsTaskReqstDAO.selectTbSdrsTaskReqstList(vo);
	}
	
	@Override
	public int selectTbSdrsTaskReqstListCnt(TbSdrsComListVO vo) {
		return (Integer) tbSdrsTaskReqstDAO.selectTbSdrsTaskReqstListCnt(vo);
	}
	
	@Override
	public TbSdrsTaskReqstVO selectTbSdrsTaskReqstInfo(BigDecimal taskReqstSeq) {
		return tbSdrsTaskReqstDAO.selectTbSdrsTaskReqstInfo(taskReqstSeq);
	}
	
	@Override
	public BigDecimal insertTbSdrsTaskReqst(Map<String, Object> paramMap) throws Exception {
		
		BigDecimal taskReqstSeq = taskReqstSeqIdgenService.getNextBigDecimalId();
				
		//과제정보  등록
		TbSdrsTaskReqstVO tbSdrsTaskReqstVO =  (TbSdrsTaskReqstVO) paramMap.get("tbSdrsTaskReqstVO");
		tbSdrsTaskReqstVO.setTaskReqstSeq(taskReqstSeq);
		tbSdrsTaskReqstDAO.insertTbSdrsTaskReqst(tbSdrsTaskReqstVO);
		
		//참여기관 등록
		TbSdrsRelgOagVO tbSdrsRelgOagVO =  (TbSdrsRelgOagVO) paramMap.get("tbSdrsRelgOagVO");
				
		for(TbSdrsRelgOagVO vo : tbSdrsRelgOagVO.getTbSdrsRelgOagList())
		{
			if(!vo.getInsttNm().equals("") || !vo.getRspnberNm().equals("") || !vo.getCttpc().equals("") || !vo.getRm().equals(""))
			{
				vo.setTaskReqstSeq(taskReqstSeq);
				vo.setRelgoagSeq(relgOagSeqIdgenService.getNextBigDecimalId());
				tbSdrsTaskReqstDAO.insertTbSdrsRelgOag(vo);
			}
		}			
		
		return taskReqstSeq;
	}
	
	@Override
	public void modifyTbSdrsTaskReqst(Map<String, Object> paramMap) throws Exception{		
		//과제정보  등록
		TbSdrsTaskReqstVO tbSdrsTaskReqstVO =  (TbSdrsTaskReqstVO) paramMap.get("tbSdrsTaskReqstVO");
		tbSdrsTaskReqstDAO.modifyTbSdrsTaskReqst(tbSdrsTaskReqstVO);
		
		//참여기관 등록
		TbSdrsRelgOagVO tbSdrsRelgOagVO =  (TbSdrsRelgOagVO) paramMap.get("tbSdrsRelgOagVO");
				
		for(TbSdrsRelgOagVO vo : tbSdrsRelgOagVO.getTbSdrsRelgOagList())
		{
			if(!vo.getInsttNm().equals("") || !vo.getRspnberNm().equals("") || !vo.getCttpc().equals("") || !vo.getRm().equals(""))
			{
				vo.setTaskReqstSeq(tbSdrsRelgOagVO.getTaskReqstSeq());
				vo.setRelgoagSeq(relgOagSeqIdgenService.getNextBigDecimalId());
				tbSdrsTaskReqstDAO.insertTbSdrsRelgOag(vo);
			}
		}			
		
	}
	
	@Override
	public List<?> selectTbSdrsRelgOagPlnList(BigDecimal taskReqstSeq) {
		return tbSdrsTaskReqstDAO.selectTbSdrsRelgOagPlnList(taskReqstSeq);
	}

	@Override
	public void deleteTbSdrsRelgOagPln(BigDecimal relgoagSeq) {
		tbSdrsTaskReqstDAO.deleteTbSdrsRelgOagPln(relgoagSeq);
		
	}
	
	@Override
	public TbSdrsBsnsActPlnVO selectTbSdrsBsnsActPln(BigDecimal taskReqstSeq) {
		return tbSdrsTaskReqstDAO.selectTbSdrsBsnsActPln(taskReqstSeq);
	}
	
	@Override
	public void insertTbSdrsBsnsActPln(Map<String, Object> paramMap) throws Exception {

		//사업계획서 등록
		TbSdrsBsnsActPlnVO tbSdrsBsnsActPlnVO =  (TbSdrsBsnsActPlnVO) paramMap.get("tbSdrsBsnsActPlnVO");
		tbSdrsTaskReqstDAO.insertTbSdrsBsnsActPln(tbSdrsBsnsActPlnVO);
		
		//참여기관 등록
		TbSdrsBsnsActPlnFileVO tbSdrsBsnsActPlnFileVO =  (TbSdrsBsnsActPlnFileVO) paramMap.get("tbSdrsBsnsActPlnFileVO");
				
		for(TbSdrsBsnsActPlnFileVO vo : tbSdrsBsnsActPlnFileVO.getTbSdrsBsnsActPlnFileList())
		{
			if(vo.getAtchFileId() != null)
			{
				vo.setTaskReqstSeq(tbSdrsBsnsActPlnVO.getTaskReqstSeq());
				vo.setBsnsActplnFileSeq(bsnsActPlnFileIdgenService.getNextBigDecimalId());
				tbSdrsTaskReqstDAO.insertTbSdrsBsnsActPlnFile(vo);
			}	
		}	
	}
	
	@Override
	public void modifyTbSdrsBsnsActPln(Map<String, Object> paramMap) throws Exception {
		//사업계획서 등록
		TbSdrsBsnsActPlnVO tbSdrsBsnsActPlnVO =  (TbSdrsBsnsActPlnVO) paramMap.get("tbSdrsBsnsActPlnVO");
		tbSdrsTaskReqstDAO.modifyTbSdrsBsnsActPln(tbSdrsBsnsActPlnVO);
		
		//참여기관 등록
		TbSdrsBsnsActPlnFileVO tbSdrsBsnsActPlnFileVO =  (TbSdrsBsnsActPlnFileVO) paramMap.get("tbSdrsBsnsActPlnFileVO");
				
		for(TbSdrsBsnsActPlnFileVO vo : tbSdrsBsnsActPlnFileVO.getTbSdrsBsnsActPlnFileList())
		{
			if(vo.getAtchFileId() != null)
			{
				vo.setTaskReqstSeq(tbSdrsBsnsActPlnVO.getTaskReqstSeq());
				vo.setBsnsActplnFileSeq(bsnsActPlnFileIdgenService.getNextBigDecimalId());
				tbSdrsTaskReqstDAO.insertTbSdrsBsnsActPlnFile(vo);
			}	
		}	
	}

	@Override
	public List<?> selectTbSdrsBsnsActPlnFileList(BigDecimal taskReqstSeq) {
		return tbSdrsTaskReqstDAO.selectTbSdrsBsnsActPlnFileList(taskReqstSeq);
	}

	@Override
	public void deleteTbSdrsBsnsActPlnFile(BigDecimal bsnsActplnFileSeq) {
		tbSdrsTaskReqstDAO.deleteTbSdrsBsnsActPlnFile(bsnsActplnFileSeq);
		
	}

	@Override
	public void deleteTbSdrsTaskReqst(TbSdrsComListVO VO) throws Exception {
		tbSdrsTaskReqstDAO.deleteTbSdrsTaskReqst(VO);
		
	}

	@Override
	public void updateTbSdrsTaskReqstComplate(TbSdrsComListVO VO) throws Exception {
		// TODO Auto-generated method stub
		tbSdrsTaskReqstDAO.updateTbSdrsTaskReqstComplate(VO);
	}
}
