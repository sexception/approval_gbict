package egovframework.com.sppartners.org.main.web;

import javax.annotation.Resource;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

import egovframework.com.ext.jfile.view.JSonView;
import egovframework.com.sppartners.org.main.service.OrgService;

@Controller
@RequestMapping("/sppartners/org")
public class OrgController {

	@Resource(name = "orgService")
	private OrgService orgService;

	@RequestMapping("/main.do")
	public ModelAndView main() throws Exception {
		ModelAndView mav = new ModelAndView("egovframework/sppartners/org/main");
		return mav;
	}

	/**
	 * 조직도 트리 팝업.
	 */
	@RequestMapping("/popup.do")
	public ModelAndView popup() throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.addObject("treeList", orgService.selectOrgTreeList());
		return mav;
	}
}
