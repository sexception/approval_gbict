package egovframework.com.pohangTp.TbSpmg.service.impl;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.pohangTp.TbDti.service.TbDtiTaskVO;
import egovframework.com.pohangTp.TbSpmg.service.BsnspblancDefaultVO;
import egovframework.com.pohangTp.TbSpmg.service.BsnspblancVO;
import egovframework.com.pohangTp.TbSpmg.service.TbSpmgEvlVO;
import egovframework.com.pohangTp.TbSpmg.service.TbSpmgExcelVO;



/**
  * @FileName : TbSpmgExcelDAO.java
  * @Project : gbict
  * @Date : 2016. 9. 19. 
  * @작성자 : "JeonHanSeok"
  * @변경이력 : 지원사업관리 엑셀 다운로드
  * @프로그램 설명 :
  */
@Repository("tbSpmgExcelDAO")
public class TbSpmgExcelDAO extends EgovComAbstractDAO {    
	
	public List<?> selectTbSpmgExcelList(TbSpmgExcelVO excelVO) {
		// TODO Auto-generated method stub
		return list("tbSpmgExcelDAO.selectTbSpmgExcelList", excelVO);
	}

	public List<?> selectTbDtiExcelList(TbDtiTaskVO excelVO) {
		// TODO Auto-generated method stub
		return list("tbSpmgExcelDAO.selectTbDtiExcelList",excelVO);
	}

	public List<?> selectTbSpmgEvlExcelList(TbSpmgEvlVO tbSpmgEvlVO) {
		// TODO Auto-generated method stub
		return list("tbSpmgExcelDAO.selectTbSpmgEvlExcelList",tbSpmgEvlVO);
	}

}
