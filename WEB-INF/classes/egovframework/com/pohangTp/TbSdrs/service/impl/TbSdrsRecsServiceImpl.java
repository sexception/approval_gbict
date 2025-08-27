package egovframework.com.pohangTp.TbSdrs.service.impl;

import java.math.BigDecimal;
import java.util.List;

import javax.annotation.Resource;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import egovframework.com.pohangTp.TbSdrs.service.TbSdrsRecsService;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsRecsVO;
import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;

/**
 * @Class Name : TbCompanyinfoServiceImpl.java
 * @Description : TbCompanyinfo Business Implement class
 * @Modification Information
 *
 * @author 이영목
 * @since 20160615
 * @version 1.0
 * @see Copyright (C) All right reserved.
 */

@Service("tbSdrsRecsService")
public class TbSdrsRecsServiceImpl extends EgovAbstractServiceImpl implements TbSdrsRecsService {

	private static final Logger LOGGER = LoggerFactory.getLogger(TbSdrsRecsServiceImpl.class);

	@Resource(name = "tbSdrsRecsDAO")
	private TbSdrsRecsDAO tbSdrsRecsDAO;
	
	@Resource(name = "recsIdGnrService")
	private EgovIdGnrService recsIdGnrService;

	
	@Override
	public void insertTbSdrsRecs(TbSdrsRecsVO vo) throws Exception {
		BigDecimal taskReqstSeq = recsIdGnrService.getNextBigDecimalId();
		vo.setRecsseq(taskReqstSeq);
		tbSdrsRecsDAO.insertTbSdrsRecs(vo);
	}

	@Override
	public List<?> selectTbSdrsRecs_S(TbSdrsRecsVO vo) {
		// TODO Auto-generated method stub
		return tbSdrsRecsDAO.selectTbSdrsRecs_S(vo);
	}

	@Override
	public void updateTbSdrsRecs(TbSdrsRecsVO vo) {
		// TODO Auto-generated method stub
		tbSdrsRecsDAO.updateTbSdrsRecs(vo);
	}

	@Override
	public void deleteTbSdrsRecs(TbSdrsRecsVO vo) {
		// TODO Auto-generated method stub
		tbSdrsRecsDAO.deleteTbSdrsRecs(vo);
		
	}

	@Override
	public int selectTbSdrsRecs_CNT(TbSdrsRecsVO searchVO) throws Exception {
		// TODO Auto-generated method stub
		return tbSdrsRecsDAO.selectTbSdrsRecs_CNT(searchVO);
	}

	@Override
	public TbSdrsRecsVO selectTbSdrsRecs_Detail(TbSdrsRecsVO vo) throws Exception {
		// TODO Auto-generated method stub
		tbSdrsRecsDAO.updateTbSdrsRecs_rdcntUp(vo);
		return tbSdrsRecsDAO.selectTbSdrsRecs_Detail(vo);
	}


}
