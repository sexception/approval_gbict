package egovframework.com.pohangTp.TbSdrs.service.impl;

import java.math.BigDecimal;
import java.util.List;

import javax.annotation.Resource;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import egovframework.com.pohangTp.TbSdrs.service.TbSdrsPblancDefaultVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsRecsVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsResultService;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsResultVO;
import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;


/**
  * @FileName : TbSdrsResultServiceImpl.java
  * @Project : gbict
  * @Date : 2016. 8. 10. 
  * @작성자 : "JeonHanSeok"
  * @변경이력 :
  * @프로그램 설명 :
  */
@Service("tbSdrsResultService")
public class TbSdrsResultServiceImpl extends EgovAbstractServiceImpl implements TbSdrsResultService {

	private static final Logger LOGGER = LoggerFactory.getLogger(TbSdrsResultServiceImpl.class);

	@Resource(name = "tbSdrsResultDAO")
	private TbSdrsResultDAO tbSdrsResultDAO;
	
	@Resource(name = "resultIdGnrService")
	private EgovIdGnrService idgenService;

	
	@Override
	public void insertTbSdrsResult(TbSdrsResultVO vo) throws Exception {
		vo.setResultseq(idgenService.getNextBigDecimalId());
		tbSdrsResultDAO.insertTbSdrsResult(vo);
	}

	@Override
	public List<?> selectTbSdrsResult_S(TbSdrsResultVO vo) {
		// TODO Auto-generated method stub
		return tbSdrsResultDAO.selectTbSdrsResult_S(vo);
	}

	@Override
	public void updateTbSdrsResult(TbSdrsResultVO vo) {
		// TODO Auto-generated method stub
		tbSdrsResultDAO.modifyTbSdrsResult(vo);
	}

	@Override
	public void deleteTbSdrsResult(TbSdrsResultVO vo) {
		// TODO Auto-generated method stub
		tbSdrsResultDAO.deleteTbSdrsResult(vo);
		
	}

	@Override
	public int selectTbSdrsResult_CNT(TbSdrsResultVO vo) throws Exception {
		// TODO Auto-generated method stub
		return tbSdrsResultDAO.selectTbSdrsResult_CNT(vo);
	}

	@Override
	public TbSdrsResultVO selectTbSdrsResult_Detail(TbSdrsResultVO vo) throws Exception {
		// TODO Auto-generated method stub
		return tbSdrsResultDAO.selectTbSdrsResult_Detail(vo);
	}


}
