package egovframework.com.sppartners.adb.web;

import java.util.Calendar;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.MessageSource;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.validation.BindingResult;
import org.springframework.validation.FieldError;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.ModelAndView;
import org.springmodules.validation.commons.DefaultBeanValidator;

import com.google.gson.Gson;

import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.ext.jfile.view.JSonView;
import egovframework.com.sppartners.adb.service.AdbDeptService;
import egovframework.com.sppartners.adb.service.AdbUserService;
import egovframework.com.sppartners.adb.vo.AdbCts;
import egovframework.com.sppartners.adb.vo.AdbDeptMvmn;
import egovframework.com.sppartners.adb.vo.AdbPassword;
import egovframework.com.sppartners.adb.vo.AdbUser;
import egovframework.com.sppartners.adb.vo.AdbVcatnUse;
import egovframework.com.sppartners.efd.service.ConfigService;
import egovframework.com.sppartners.efd.service.DraftingService;
import egovframework.com.sppartners.efd.service.SanctnAgent;
import egovframework.com.sppartners.org.user.service.UserService;
import egovframework.com.sppartners.sanctnAgent.service.SanctnAgentService;
import egovframework.com.sppartners.sanctnAgent.vo.SanctnAgentVO;

@Controller
public class AdbUserController {
	
	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;

	@Resource(name = "adbUserService")
	private AdbUserService adbUserService;

	@Resource(name = "adbDeptService")
	private AdbDeptService adbDeptService;
	
	@Resource(name = "draftingService")
	private DraftingService draftingService;

	@Resource(name = "sanctnAgentService")
	private SanctnAgentService sanctnAgentService;

	@Autowired
	private DefaultBeanValidator beanValidator;

	@Resource(name = "messageSource")
	private MessageSource messageSource;

	@Resource(name = "userService")
	private UserService userService;

	@Resource(name="configService")
	private ConfigService configService;

	/**
	 * 사용자 조직, 직위, 직책, 권한 정보 목록
	 * 
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/adb/selectOrgnztInfo.do")
	public ModelAndView selectOrgnztInfo() throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.addObject("rspofcList",
				adbUserService.selectAdbCmmnCodeList("RSPOFC"));
		mav.addObject("ofcpsList",
				adbUserService.selectAdbCmmnCodeList("OFCPS"));
		mav.addObject("authorList", adbUserService.selectAdbCmmnCodeList("AUTHOR"));
		mav.addObject("orgntList", adbDeptService.selectAdbDeptListALL());
		return mav;
	}

	/**
	 * 모든 사용자 검색
	 * 
	 * @return
	 * @throws Exception
	 */
	@ResponseBody
	@RequestMapping(value = "/sppartners/adb/selectAdbUserListAll.do", produces = "application/json; charset=utf8")
	public String selectAdbUserListAll() throws Exception {
		return new Gson().toJson(adbUserService.selectAdbUserListAll());
	}

	/**
	 * 사용자 정보 조회
	 * 
	 * @param adbUser
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/adb/selectProfile.do")
	public String selectProfile(@ModelAttribute("adbUser") AdbUser adbUser,
			ModelMap model) throws Exception {
		
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		
		String esntlId = adbUser.getEsntlId();
		
		SanctnAgentVO sanctnAgentVO = new SanctnAgentVO();
		//대결자 종료일자가 오늘날짜 보다 작으면 N으로 업데이트.
		sanctnAgentService.updateAgent(sanctnAgentVO);
		
		// 대결자 조회
		SanctnAgent sanctnAgent = new SanctnAgent();
		sanctnAgent.setSelfId(esntlId);
		model.addAttribute("delegate", configService.selectSanctnAgent(sanctnAgent));
		
		// model.addAttribute("adbUser", adbUserService.selectProfile(adbUser));
		model.addAttribute("adbUser", userService.selectUser(adbUser.getEsntlId()));
		AdbDeptMvmn adbDeptMvmn = new AdbDeptMvmn();
		adbDeptMvmn.setEsntlId(esntlId);
		model.addAttribute("adbDeptMvmnList",
				adbDeptService.selectAdbDeptMvmnList(adbDeptMvmn));
		AdbVcatnUse adbVcatnUse = new AdbVcatnUse();
		adbVcatnUse.setEsntlId(esntlId);
		adbVcatnUse.setUseYear(String.valueOf(Calendar.getInstance().get(
				Calendar.YEAR)));
		Map<String, Object> map = adbUserService.selectVcatnUse(adbVcatnUse);
		model.addAttribute("vcatnUseList", map.get("resultList"));
		model.addAttribute("useTotal", map.get("useTotal"));
		model.addAttribute("creatTotal", map.get("creatTotal"));
		model.addAttribute("cancelTotal", map.get("cancelTotal"));
		
		Map<String, Object> cnsul = draftingService.selectCnsulProfile(adbUser.getEsntlId());
		model.addAttribute("dtCnsulList", cnsul.get("dtCnsulList"));
		model.addAttribute("btCnsulList", cnsul.get("btCnsulList"));
		model.addAttribute("otoCnsulList", cnsul.get("otoCnsulList"));
		
		return "egovframework/sppartners/adb/adbUserProfilePopup";
	}

	/**
	 * 사용자 정보 조회 : JSON
	 * 
	 * @param adbUser
	 * @return
	 * @throws Exception
	 */
	@ResponseBody
	@RequestMapping(value = "/sppartners/adb/selectProfileJson.do", produces = "application/json; charset=utf8")
	public String selectProfileJson(@ModelAttribute("adbUser") AdbUser adbUser) throws Exception {
		return new Gson().toJson(adbUserService.selectProfile(adbUser));
	}

	/**
	 * 사용자 등록
	 * 
	 * @param adbUser
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/adb/insertAdbUser.do")
	public ModelAndView insertAdbUser(
			@ModelAttribute("adbUser") AdbUser adbUser,
			BindingResult bindingResult) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		beanValidator.validate(adbUser, bindingResult);
		if (bindingResult.hasErrors()) {
			FieldError error = bindingResult.getFieldError();
			mav.addObject(
					"fail",
					messageSource.getMessage(error.getCode(),
							error.getArguments(), "", Locale.getDefault()));
			return mav;
		}
		adbUserService.insertAdbUser(adbUser);
		mav.addObject("result", new Gson().toJson(adbUser));
		return mav;
	}

	/**
	 * 사용자 수정
	 * 
	 * @param adbUser
	 * @return
	 * @throws Exception
	 */
	@ResponseBody
	@RequestMapping(value = "/sppartners/adb/updateAdbUser.do")
	public ModelAndView updateAdbUser(
			@ModelAttribute("adbUser") AdbUser adbUser,
			BindingResult bindingResult, HttpServletRequest request) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		beanValidator.validate(adbUser, bindingResult);
		if (bindingResult.hasErrors()) {
			FieldError error = bindingResult.getFieldError();
			mav.addObject(
					"fail",
					messageSource.getMessage(error.getCode(),
							error.getArguments(), "", Locale.getDefault()));
			return mav;
		}
		adbUserService.updateAdbUser(adbUser);
		return mav;
	}

	/**
	 * 겸직 조회 화면
	 * 
	 * @param adbUser
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/adb/selectCtsPopup.do")
	public String selectCtsPopup(@ModelAttribute("adbUser") AdbUser adbUser,
			ModelMap model) throws Exception {
		
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		
		return "egovframework/sppartners/adb/addressBookCtsPopup";
	}

	/**
	 * 겸직 목록 조회
	 * 
	 * @param adbCts
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/adb/selectAdbCtsList.do")
	public ModelAndView selectAdbCtsList(
			@ModelAttribute("adbCts") AdbCts adbCts, ModelMap model)
			throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.addObject("adbCtsList", adbUserService.selectAdbCtsList(adbCts));
		return mav;
	}

	/**
	 * 겸직 등록
	 * 
	 * @param adbCts
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/adb/insertAdbCts.do")
	public ModelAndView insertAdbCts(@ModelAttribute("adbCts") AdbCts adbCts)
			throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		adbUserService.insertAdbCts(adbCts);
		return mav;
	}
	
	/**
	 * 겸직 삭제
	 * 
	 * @param adbCts
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/adb/deleteAdbCts.do")
	public ModelAndView deleteAdbCts(@ModelAttribute("adbCts") AdbCts adbCts)
			throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		adbUserService.deleteAdbCts(adbCts);
		return mav;
	}

	/**
	 * 패스워드 변경
	 * 
	 * @param adbPassword
	 * @param bindingResult
	 * @return
	 * @throws Exception
	 */
	@ResponseBody
	@RequestMapping(value = "/sppartners/adb/updatePassword.do")
	public ModelAndView updatePassword(
			@ModelAttribute("adbPassword") AdbPassword adbPassword,
			BindingResult bindingResult) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		beanValidator.validate(adbPassword, bindingResult);
		if (bindingResult.hasErrors()) {
			FieldError error = bindingResult.getFieldError();
			mav.addObject(
					"fail",
					messageSource.getMessage(error.getCode(),
							error.getArguments(), "", Locale.getDefault()));
			return mav;
		}
		adbUserService.updatePassword(adbPassword);
		return mav;
	}

	/**
	 * 사용자 전체 엑셀 파일.
	 * 
	 * @param adbTree
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/adb/user/excel.do")
	public ModelAndView adbUserExcel() throws Exception {
		Map<String, Object> map = new HashMap<String, Object>();
		map.put("adbUser", adbUserService.selectAdbUserListAll());
		return new ModelAndView("adbUserExcelView", "adbUserMap", map);
	}

	/**
	 * 휴가 사용 조회
	 * 
	 * @param adbVcatnUse
	 * @return
	 * @throws Exception
	 */
	@ResponseBody
	@RequestMapping(value = "/sppartners/adb/selectVcatnUse.do")
	public ModelAndView selectVcatnUse(
			@ModelAttribute("adbVcatnUse") AdbVcatnUse adbVcatnUse)
			throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.addObject("result", adbUserService.selectVcatnUse(adbVcatnUse));
		return mav;
	}
	
	/**
	 * 패스워드 변경 화면
	 * 
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/adb/selectPasswordPopup.do")
	public String selectPasswordPopup(@ModelAttribute("adbUser") AdbUser adbUser, Model model)
			throws Exception {
		
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		
		return "egovframework/sppartners/adb/addressBookPasswordPopup";
	}
	
	/**
	 * 사용자 사진 등록 화면
	 * 
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/adb/userImg.do")
	public String userImg(Model model) throws Exception {
		
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if(isAuthenticated == false){
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		
		return "egovframework/sppartners/adb/addressBookImg";
	}

}
