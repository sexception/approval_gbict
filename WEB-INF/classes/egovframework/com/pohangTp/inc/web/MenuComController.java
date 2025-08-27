package egovframework.com.pohangTp.inc.web;

import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.pohangTp.inc.service.MenuComService;
import egovframework.com.pohangTp.inc.service.MenuComVO;

@Controller
public class MenuComController {

	@Resource(name = "menuComService")
	private MenuComService menuComService;

	/**
	 * 해당 하위메뉴의 총건수를 조회한다.
	 *
	 * @param fileVO
	 * @param menuNm
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping("/pohangTP/inc/menuTotCntList.do")
	public String menuTotCntList(@RequestParam(value = "menuNm", required = false) String menuNm, ModelMap model) throws Exception {

		LoginVO loginvo = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
//babbbob        if(loginvo.getAuthor() != null && !loginvo.getAuthor().isEmpty() && loginvo.getAuthor().equals("H"))
//babbob        	model.addAttribute("communitymenu", "hidden");
        
		MenuComVO menuComVO = new MenuComVO();
		menuComVO.setMenuNm(menuNm);
		menuComVO.setUniqId(loginvo.getUniqId());
		List<?> menuTotCntList = menuComService.selectMenuTotCntList(menuComVO);

		model.addAttribute("menuTotCntList", menuTotCntList);

		return "egovframework/pohangTP/inc/menuTotCntList";
	}
	
	
	@RequestMapping("/pohangTP/inc/guestMenu.do")
	public String guestMenu( ModelMap model) throws Exception {

		LoginVO loginvo = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
        if(loginvo.getAuthor() != null && !loginvo.getAuthor().isEmpty() && loginvo.getAuthor().equals("H"))
        	model.addAttribute("guestmenu", "hidden");

        return "egovframework/pohangTP/inc/guest";
	}

}




