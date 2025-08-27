package egovframework.com.uss.ion.mtg.web;

import javax.annotation.Resource;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.bind.support.SessionStatus;
import org.springframework.web.servlet.ModelAndView;
import org.springmodules.validation.commons.DefaultBeanValidator;

import com.google.gson.Gson;

import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.service.EgovCmmUseService;
import egovframework.com.cmm.service.EgovFileMngPortalService;
import egovframework.com.cmm.service.EgovFileMngUtil;
import egovframework.com.ext.jfile.view.JSonView;
import egovframework.com.uss.ion.mtg.service.EgovMtgPlaceManageService;
import egovframework.com.uss.ion.mtg.service.MtgPlaceAtdrnVO;
import egovframework.com.uss.ion.mtg.service.MtgPlaceManageVO;
import egovframework.com.uss.ion.mtg.service.MtgPlaceResve;
import egovframework.rte.fdl.property.EgovPropertyService;

@Controller
@RequestMapping("/uss/ion/mtg/api")
public class EgovMtgPlaceManageJsonController {

	@Resource(name="egovMessageSource")
	EgovMessageSource egovMessageSource;

	@Resource(name = "egovMtgPlaceManageService")
	private EgovMtgPlaceManageService egovMtgPlaceManageService;

	@Autowired
	private DefaultBeanValidator beanValidator;

	@Resource(name="EgovCmmUseService")
	private EgovCmmUseService cmmUseService;

	// 첨부파일 관련
	@Resource(name = "EgovFileMngPortalService")
	private EgovFileMngPortalService fileService;

	@Resource(name = "EgovFileMngUtil")
	private EgovFileMngUtil fileUtil;
	
	/** EgovPropertyService */
	@Resource(name = "propertiesService")
	protected EgovPropertyService propertiesService;
	
	/**
	 * 회의실예약 정보를 신규로 등록한다. (포항 TP 포털에서 호출)
	 * @param mtgPlaceResve - 회의실예약 model
	 * @return String - 리턴 Url
	 */
	@ResponseBody
	@RequestMapping(value = "/insertMtgPlaceResveJson.do", produces = "application/json; charset=utf8")
	public ModelAndView insertMtgPlaceResveJson(@ModelAttribute("mtgPlaceManageVO") MtgPlaceManageVO mtgPlaceManageVO,
							@ModelAttribute("mtgPlaceResve") MtgPlaceResve mtgPlaceResve,
							@ModelAttribute("MtgPlaceAtdrnVO") MtgPlaceAtdrnVO mtgPlaceAtdrnVO,
							BindingResult bindingResult,
							SessionStatus status,
							String esntlId) throws Exception {
		
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		
		beanValidator.validate(mtgPlaceResve, bindingResult); //validation 수행
		
		//회의 참석자 등록
		mtgPlaceResve.setMtgPlaceAtdrnVO(mtgPlaceAtdrnVO);

		if (bindingResult.hasErrors()) {
			mav.addObject("mtgPlaceManageVO", mtgPlaceManageVO);
			mav.setViewName("uss/ion/mtg/selectMtgPlaceResveManage.do");
		} else {

			status.setComplete();
			mtgPlaceResve.setResveManId(esntlId);
			mtgPlaceResve.setFrstRegisterId(esntlId);
			egovMtgPlaceManageService.insertMtgPlaceResve(mtgPlaceResve);
			egovMtgPlaceManageService.updateAddWid(mtgPlaceResve);

			mav.addObject("resveId", new Gson().toJson(mtgPlaceResve.getResveId()));
		}
		return mav;
	}

	@ResponseBody
	@RequestMapping(value = "/updateMtgPlaceResveJson.do", produces = "application/json; charset=utf8")
	public ModelAndView updtMtgPlaceResveJson(
				@ModelAttribute("mtgPlaceResve") MtgPlaceResve mtgPlaceResve,
				@ModelAttribute("MtgPlaceAtdrnVO") MtgPlaceAtdrnVO mtgPlaceAtdrnVO,
				String esntlId
			) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);

		//회의 참석자 등록
		mtgPlaceResve.setMtgPlaceAtdrnVO(mtgPlaceAtdrnVO);
		egovMtgPlaceManageService.updateMtgPlaceResveExtrlAtdrn(mtgPlaceResve); // 외부 참석자
		egovMtgPlaceManageService.updateMtgPlaceResveInnerAtdrn(mtgPlaceResve); // 내부 참석자

		egovMtgPlaceManageService.updtMtgPlaceResve(mtgPlaceResve);
		mav.addObject("success", true);

		return mav;
	}

	@ResponseBody
	@RequestMapping(value = "/deleteMtgPlaceResveJson.do", produces = "application/json; charset=utf8")
	public ModelAndView deleteMtgPlaceResveJson(
			@ModelAttribute("mtgPlaceResve") MtgPlaceResve mtgPlaceResve) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mtgPlaceResve.setResveCancelAt("Y");
		egovMtgPlaceManageService.deleteMtgPlaceResve(mtgPlaceResve);
		mav.addObject("success", true);
		return mav;
	}
}
