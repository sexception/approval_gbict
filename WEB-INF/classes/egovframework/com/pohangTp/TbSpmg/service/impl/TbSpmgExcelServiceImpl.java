package egovframework.com.pohangTp.TbSpmg.service.impl;

import java.math.BigDecimal;
import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;
import egovframework.com.pohangTp.TbDti.service.TbDtiTaskVO;
import egovframework.com.pohangTp.TbSpmg.service.BsnspblancDefaultVO;
import egovframework.com.pohangTp.TbSpmg.service.BsnspblancService;
import egovframework.com.pohangTp.TbSpmg.service.BsnspblancVO;
import egovframework.com.pohangTp.TbSpmg.service.TbSpmgEvlVO;
import egovframework.com.pohangTp.TbSpmg.service.TbSpmgExcelService;
import egovframework.com.pohangTp.TbSpmg.service.TbSpmgExcelVO;

/**
* @FileName : TbSpmgExcelServiceImpl.java
* @Project : gbict
* @최초작성일 : 20160919
* @작성자 : 전한석
* @변경이력 :
* @프로그램 설명: 지원사업관리 - 접수현황 엑셀 
*/
@Service("tbSpmgExcelService")
public class TbSpmgExcelServiceImpl extends EgovAbstractServiceImpl implements TbSpmgExcelService {

	
	@Resource(name = "tbSpmgExcelDAO")
	private TbSpmgExcelDAO tbSpmgExcelDAO;
	
	@Override
	public List<?> selectTbSpmgExcelList(TbSpmgExcelVO excelVO) throws Exception {
		// TODO Auto-generated method stub
		return tbSpmgExcelDAO.selectTbSpmgExcelList(excelVO);
	}

	@Override
	public List<?> selectTbDtiExcelList(TbDtiTaskVO excelVO) throws Exception {
		// TODO Auto-generated method stub
		return tbSpmgExcelDAO.selectTbDtiExcelList(excelVO);
	}

	@Override
	public List<?> selectTbSpmgEvlExcelList(TbSpmgEvlVO tbSpmgEvlVO) throws Exception {
		// TODO Auto-generated method stub
		return tbSpmgExcelDAO.selectTbSpmgEvlExcelList(tbSpmgEvlVO);
	}	
}
