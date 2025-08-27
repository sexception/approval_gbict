package egovframework.com.sppartners.org.company.web;

import javax.annotation.Resource;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

import egovframework.com.ext.jfile.view.JSonView;
import egovframework.com.sppartners.org.company.service.CompanyService;
import egovframework.com.sppartners.org.company.vo.Company;

@Controller
@RequestMapping("/sppartners/org/company/list")
public class CompanyListController {

	@Resource(name = "companyService")
	private CompanyService companyService;

	/**
	 * 부서 트리 목록 조회.
	 */
	@RequestMapping("/listForm.do")
	public ModelAndView selectCompany() throws Exception {
		ModelAndView mav = new ModelAndView();
		mav.setViewName("egovframework/sppartners/org/company/listForm");
		mav.addObject("companyList", companyService.selectCompany());
		return mav;
	}

	/**
	 * 부서 수정.
	 */
	@RequestMapping("/update.do")
	public ModelAndView update(@ModelAttribute Company company) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.addObject("success", companyService.updateCompany(company));
		return mav;
	}
}
