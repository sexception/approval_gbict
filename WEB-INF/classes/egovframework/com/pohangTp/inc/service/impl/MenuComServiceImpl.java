package egovframework.com.pohangTp.inc.service.impl;

import java.util.List;

import javax.annotation.Resource;


/**
 * @FileName : TbSdrsTaskReqstService.java
 * @Project : gbict
 * @Date : 2016. 8. 3. 
 * @작성자 : "이정우"
 * @변경이력 :
 * @프로그램 설명 : 연구성과관리 과재신청관리 Service
 */
import org.springframework.stereotype.Service;

import egovframework.com.pohangTp.inc.service.MenuComService;
import egovframework.com.pohangTp.inc.service.MenuComVO;
import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;

@Service("menuComService")
public class MenuComServiceImpl extends EgovAbstractServiceImpl implements MenuComService{
	
	@Resource(name = "menuComDAO")
	private MenuComDAO menuComDAO;
	
	@Override
	public List<?> selectMenuTotCntList(MenuComVO menuComVO) {
		if(menuComVO.getMenuNm().equals("subMenu05"))
		{
			return menuComDAO.selectSubMenu05TotCntList(menuComVO);
		}else if(menuComVO.getMenuNm().equals("subMenu06"))
		{
			return menuComDAO.selectSubMenu06TotCntList(menuComVO);
		}else if(menuComVO.getMenuNm().equals("subMenu09"))
		{
			return menuComDAO.selectSubMenu09TotCntList(menuComVO);
		}
		return null;
	}
}
