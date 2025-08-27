package egovframework.com.pohangTp.inc.service.impl;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.pohangTp.inc.service.MenuComVO;


@Repository("menuComDAO")
public class MenuComDAO extends EgovComAbstractDAO {
	
	public List<?> selectSubMenu05TotCntList(MenuComVO menuComVO) {
		return  list ("menuComDAO.selectSubMenu05TotCntList",menuComVO);
	}
	
	public List<?> selectSubMenu06TotCntList(MenuComVO menuComVO) {
		return  list ("menuComDAO.selectSubMenu06TotCntList",menuComVO);
	}
	
	public List<?> selectSubMenu09TotCntList(MenuComVO menuComVO) {
		return  list ("menuComDAO.selectSubMenu09TotCntList",menuComVO);
	}
	
}
