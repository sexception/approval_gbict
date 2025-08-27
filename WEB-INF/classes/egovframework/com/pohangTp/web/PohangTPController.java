package egovframework.com.pohangTp.web;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.view.json.MappingJacksonJsonView;
import org.springmodules.validation.commons.DefaultBeanValidator;

import com.ibm.icu.util.Calendar;

import egovframework.com.cmm.ComDefaultCodeVO;
import egovframework.com.cmm.EgovComponentChecker;
import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.service.EgovCmmUseService;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.cmm.util.SubWidthReplace;
import egovframework.com.cop.bbs.service.BoardMasterVO;
import egovframework.com.cop.bbs.service.BoardVO;
import egovframework.com.cop.bbs.service.EgovBBSAttributeManageService;
import egovframework.com.cop.bbs.service.EgovBBSManageService;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsPblancDefaultVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsPblancService;
import egovframework.com.pohangTp.TbSpmg.service.BsnspblancDefaultVO;
import egovframework.com.pohangTp.TbSpmg.service.BsnspblancService;
import egovframework.com.pohangTp.TbSpmg.service.BsnspblancVO;
import egovframework.com.pohangTp.company.service.ComtnentrprsmberService;
import egovframework.com.pohangTp.service.TbMainviewService;
import egovframework.com.pohangTp.service.TbMainviewVO;
import egovframework.com.sppartners.admin.comcode.service.ComCodeService;
import egovframework.com.sppartners.admin.comcode.vo.ComCodeVO;
import egovframework.com.sym.log.clg.service.EgovLoginLogService;
import egovframework.com.sym.log.clg.service.LoginLog;
import egovframework.com.uat.uia.service.EgovLoginService;
import egovframework.com.uat.uia.service.impl.LoginDAO;
import egovframework.com.uss.olp.qmc.service.EgovQustnrManageService;
import egovframework.com.uss.olp.qmc.service.QustnrManageVO;
import egovframework.com.utl.sim.service.EgovClntInfo;
import egovframework.com.utl.sim.service.EgovFileScrty;
import egovframework.rte.fdl.property.EgovPropertyService;

@Controller
public class PohangTPController {

	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;

	@Resource(name = "SubWidthReplace")
	SubWidthReplace subWidthReplace;

	/** EgovLoginService */
	@Resource(name = "loginService")
	private EgovLoginService loginService;

	@Resource(name="EgovLoginLogService")
	private EgovLoginLogService loginLogService;

	@Resource(name = "egovQustnrManageService")
	private EgovQustnrManageService egovQustnrManageService;

	/** EgovPropertyService */
	@Resource(name = "propertiesService")
	protected EgovPropertyService propertiesService;

	@Resource(name = "tbMainviewService")
	protected TbMainviewService tbMainviewService;

	@Resource(name = "ajaxMainView")
	private MappingJacksonJsonView ajaxMainView;

	@Resource(name="loginDAO")
	private LoginDAO loginDAO;

	@Resource(name = "comtnentrprsmberService")
	private ComtnentrprsmberService comtnentrprsmberService;

	@Resource(name = "EgovBBSAttributeManageService")
	private EgovBBSAttributeManageService bbsAttrbService;

	@Resource(name = "EgovBBSManageService")
	private EgovBBSManageService bbsMngService;

	@Autowired
	private DefaultBeanValidator beanValidator;

	@Resource(name = "bsnspblancService")
	protected BsnspblancService bsnspblancService;

	@Resource(name = "tbSdrsPblancService")
	protected TbSdrsPblancService tbSdrsPblancService;

	@Resource(name = "EgovCmmUseService")
	private EgovCmmUseService cmmUseService;

	@Autowired
	private JavaMailSender EMSMailSender;

	@Resource(name = "comCodeService")
	private ComCodeService comCodeService;

	/**
	 * @Method Name : pohangTpMainView
	 * @작성자 : 전한석
	 * @작성일 : 2016. 6. 30.
	 * @변경이력 :
	 * @Method 설명 : 포항TP 메인컨트롤러
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTp/mainView.do")
	public String pohangTpMainView(ModelMap model) throws Exception {

		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if (isAuthenticated == false || !user.getUserSe().equals("USR")) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}
		model.addAttribute("isAuthenticated", isAuthenticated);

		// 공지사항
		BoardVO boardVO = new BoardVO();
		boardVO.setFirstIndex(0);
		boardVO.setBbsId(egovMessageSource.getMessage("bbs120"));
		boardVO.setBbsNm("사업공고");
		BoardMasterVO vo = new BoardMasterVO();

		vo.setBbsId(egovMessageSource.getMessage("bbs120"));
		BoardMasterVO master = bbsAttrbService.selectBBSMasterInf(vo);
		Map<String, Object> map1 = bbsMngService.selectBoardArticles(boardVO, master.getBbsAttrbCode());
		List<BoardVO> resultList220 = (List<BoardVO>) map1.get("resultList");

		// 메인에 노출되는 공지사항 글자제한
		for (int i = 0; i < resultList220.size(); i++) {
			resultList220.get(i).setNttSj(subWidthReplace.subWidth(resultList220.get(i).getNttSj(), 350, "···"));
		}

		model.addAttribute("resultNoticList220", resultList220);
		/*
		// 자유게시판
		BoardVO boardVO1 = new BoardVO();
		boardVO1.setFirstIndex(0);
		boardVO1.setBbsId(egovMessageSource.getMessage("bbs123"));
		boardVO1.setBbsNm("사업공고");
		BoardMasterVO vo1 = new BoardMasterVO();

		vo1.setBbsId(egovMessageSource.getMessage("bbs123"));
		BoardMasterVO master1 = bbsAttrbService.selectBBSMasterInf(vo1);
		Map<String, Object> map2 = bbsMngService.selectBoardArticles(boardVO1, master1.getBbsAttrbCode());
		List<BoardVO> resultList123 = (List<BoardVO>) map2.get("resultList");

		// 메인에 노출되는 자유게시판 글자제한
		for (int i = 0; i < resultList123.size(); i++) {
			resultList123.get(i).setNttSj(subWidthReplace.subWidth(resultList123.get(i).getNttSj(), 280, "..."));
		}

		model.addAttribute("resultNoticList123", resultList123);

		// 업무보고
		BoardVO boardVO3 = new BoardVO();
		boardVO3.setFirstIndex(0);
		boardVO3.setBbsId(egovMessageSource.getMessage("bbs121"));
		boardVO3.setBbsNm("사업공고");
		BoardMasterVO vo3 = new BoardMasterVO();

		vo3.setBbsId(egovMessageSource.getMessage("bbs121"));
		BoardMasterVO master3 = bbsAttrbService.selectBBSMasterInf(vo3);
		Map<String, Object> map3 = bbsMngService.selectBoardArticles(boardVO3, master3.getBbsAttrbCode());
		List<BoardVO> resultList121 = (List<BoardVO>) map3.get("resultList");

		// 메인에 노출되는 자유게시판 글자제한
		for (int i = 0; i < resultList121.size(); i++) {
			resultList121.get(i).setNttSj(subWidthReplace.subWidth(resultList121.get(i).getNttSj(), 280, "..."));
		}

		model.addAttribute("resultList121", resultList121);

		// 자유게시판
		BoardVO boardVO2 = new BoardVO();
		boardVO2.setFirstIndex(0);
		boardVO2.setBbsId(egovMessageSource.getMessage("bbs122"));
		boardVO2.setBbsNm("사업공고");
		BoardMasterVO vo2 = new BoardMasterVO();

		vo2.setBbsId(egovMessageSource.getMessage("bbs122"));
		BoardMasterVO master2 = bbsAttrbService.selectBBSMasterInf(vo2);
		Map<String, Object> map = bbsMngService.selectBoardArticles(boardVO2, master2.getBbsAttrbCode());
		List<BoardVO> resultList122 = (List<BoardVO>) map.get("resultList");

		// 메인에 노출되는 자유게시판 글자제한
		for (int i = 0; i < resultList122.size(); i++) {
			resultList122.get(i).setNttSj(subWidthReplace.subWidth(resultList122.get(i).getNttSj(), 280, "..."));
		}

		model.addAttribute("resultNoticList122", resultList122);

		// 설문조사
		List<QustnrManageVO> QustnrList = egovQustnrManageService.selectMainQustnr();
		for (int i = 0; i < QustnrList.size(); i++) {
			QustnrList.get(i).setQestnrSj(subWidthReplace.subWidth(QustnrList.get(i).getQestnrSj(), 240, "..."));
		}
		model.addAttribute("resultList", QustnrList);

		// 지원사업
		BsnspblancDefaultVO BsnspblancsearchVO = new BsnspblancVO();
		BsnspblancsearchVO.setUniqId(user.getUniqId());
		List<?> bsnspblancList = bsnspblancService.selectBsnspblanc_S(BsnspblancsearchVO);
		model.addAttribute("bsnspblancList", bsnspblancList);
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();

		voComCode.setCodeId("COM202");
		List<?> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		model.addAttribute("comCode202", listComCode);

		// 연구성과
		TbSdrsPblancDefaultVO SdrsPblancVO = new TbSdrsPblancDefaultVO();
		SdrsPblancVO.setUniqId(user.getUniqId());
		List<?> tbPriceList = tbSdrsPblancService.selectTbSdrsPblanc_S(SdrsPblancVO);
		model.addAttribute("tbPriceList", tbPriceList);
		if(user.getAuthor() != null && !user.getAuthor().isEmpty() && user.getAuthor().equals("H"))
			model.addAttribute("topmenuhidden", "hidden");*/

		return "egovframework/pohangTP/pohangTpMain";
	}

	/**
	 * @Method Name : pohangTpLogin
	 * @작성자 : 전한석
	 * @작성일 : 2016. 7. 4.
	 * @변경이력 :
	 * @Method 설명 : 포항테크노파크 로그아웃 // 로그인 화면으로 이동
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTp/login.do")
	public String pohangTpLogin(ModelMap model, HttpServletRequest request) throws Exception {

		if (EgovComponentChecker.hasComponent("mberManageService")) {
			model.addAttribute("useMemberManage", "true");
		}

		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		if (isAuthenticated) {
			// 접속로그 저장
			LoginVO user = (LoginVO)EgovUserDetailsHelper.getAuthenticatedUser();
			String userIp = EgovClntInfo.getClntIP(request);
			LoginLog loginLog = new LoginLog();
			loginLog.setLoginId(user.getUniqId());
			loginLog.setLoginIp(userIp);
			loginLog.setLoginMthd("O");	// 로그인:I, 로그아웃:O
			loginLog.setErrOccrrAt("N");
			loginLog.setErrorCode("");
			loginLogService.logInsertLoginLog(loginLog);
		}

		request.getSession().setAttribute("loginVO", null);

		return "egovframework/pohangTP/login";
	}


	@RequestMapping(value = "/pohangTp/accFlgChk.do")
	public ModelAndView accFlgChk(@RequestParam("dashIndex") String dashIndex, ModelMap model) throws Exception {

		// 미인증 사용자에 대한 보안처리
		Map<String, Object> map = new HashMap<String, Object>();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();

		ComCodeVO comCodeVO = new ComCodeVO();
		ComCodeVO ccv = comCodeService.selectLoginAccessList(comCodeVO);

		if (ccv.getAccFlg().equals("N")) {
			 Calendar oCalendar = Calendar.getInstance();
			 int nowHour = oCalendar.get(Calendar.HOUR);
			 int nowMin = oCalendar.get(Calendar.MINUTE);

			 if (oCalendar.get(Calendar.AM_PM) != 0){
				 nowHour = nowHour + (int)12;
			 }
			 String nowTime = String.valueOf(nowHour) + String.valueOf(nowMin);
			 String DBStime = ccv.getsHtime() + ccv.getsMtime();
			 String DBEtime = ccv.geteHtime() + ccv.geteMtime();

			 String yoil = "";
			 if(oCalendar.get(Calendar.DAY_OF_WEEK)==2) yoil = "월요일 ";
			 else if(oCalendar.get(Calendar.DAY_OF_WEEK)==3) yoil = "화요일 ";
			 else if(oCalendar.get(Calendar.DAY_OF_WEEK)==4) yoil = "수요일 ";
			 else if(oCalendar.get(Calendar.DAY_OF_WEEK)==5) yoil = "목요일 ";
			 else if(oCalendar.get(Calendar.DAY_OF_WEEK)==6) yoil = "금요일 ";

			 if( Integer.parseInt(ccv.getYoil()) == oCalendar.get(Calendar.DAY_OF_WEEK)){
				 if( Integer.parseInt(DBStime) <= Integer.parseInt(nowTime) && Integer.parseInt(DBEtime) >= Integer.parseInt(nowTime)){
					 	map.put("divId", "NO");
					 	map.put("alert", "포털 접속 시간 제한 - " + yoil + ccv.getsHtime()+":"+ccv.getsMtime() + " ~ " + ccv.geteHtime()+":"+ccv.geteMtime() + " 사이에는 포털에 접속하실 수 없습니다.");
					 	return new ModelAndView(ajaxMainView, map);
				 }
			 }

		}
		String result = "OK";

		map.put("divId", result);

		return new ModelAndView(ajaxMainView, map);

	}

	/**
	 * 일반(세션) 로그인을 처리한다
	 *
	 * @param vo
	 *            - 아이디, 비밀번호가 담긴 LoginVO
	 * @param request
	 *            - 세션처리를 위한 HttpServletRequest
	 * @return result - 로그인결과(세션정보)
	 * @exception Exception
	 */
	@RequestMapping(value = "/pohangTp/actionLogin.do")
	public String pohangTpLogin(@ModelAttribute("loginVO") LoginVO loginVO, HttpServletRequest request, ModelMap model) throws Exception {
		// #### 20220617 Query was Empty 에러 방지
		loginVO.setUserSe("USR");
		// ####

		// 1. 일반 로그인 처리
		LoginVO resultVO = loginService.actionLogin(loginVO);

		ComCodeVO comCodeVO = new ComCodeVO();
		ComCodeVO ccv = comCodeService.selectLoginAccessList(comCodeVO);

		if (resultVO != null && resultVO.getId() != null && !resultVO.getId().equals("")) {
			if(ccv.getAccFlg().equals("Y") || resultVO.getId().equals("gbict")){
				// 접속 로그 저장
		         String userIp = EgovClntInfo.getClntIP(request);
		    	 LoginLog loginLog = new LoginLog();
		    	 loginLog.setLoginId(resultVO.getUniqId());
		    	 loginLog.setLoginIp(userIp);
		    	 loginLog.setLoginMthd("I");	// 로그인:I, 로그아웃:O
		    	 loginLog.setErrOccrrAt("N");
		    	 loginLog.setErrorCode("");
		    	 loginLogService.logInsertLoginLog(loginLog);

				// 2-1. 로그인 정보를 세션에 저장
				request.getSession().setAttribute("loginVO", resultVO);
				TbMainviewVO tbMainviewVO = new TbMainviewVO();
				tbMainviewVO.setEsntlId(resultVO.getUniqId());
				try {
					tbMainviewVO = tbMainviewService.selectTbMainview(tbMainviewVO);
				} catch (Exception e) {
					// TODO: handle exception
					if (e.getMessage().equals("해당 데이터가 없습니다.")) {
						tbMainviewVO.setEsntlId(resultVO.getUniqId());
						tbMainviewVO.setViewIndex("0,0|0,3|1,1|1,4|2,2|2,5");
						tbMainviewVO.setViewHidden("0-0-0-0-0-0-1-1-1");
						tbMainviewVO.setLeftHidden("1-0-0-0-1-1-1-1-0");
						tbMainviewVO.setRightHidden("0-0-0");
					}
				}
				request.getSession().setAttribute("tbMainviewVO", tbMainviewVO);
				// model.addAttribute("tbMainviewVO", tbMainviewVO);

				return "forward:/pohangTp/mainView.do";
			}else {
				model.addAttribute("message", "시스템 점검 중 입니다.");
				return "egovframework/pohangTP/login";
			}

		} else {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}


	}

	@RequestMapping(value = "/pohangTp/changeIndex.do")
	public ModelAndView changeIndex(@RequestParam("dashIndex") String dashIndex, ModelMap model) throws Exception {

		// 미인증 사용자에 대한 보안처리
		Map<String, Object> map = new HashMap<String, Object>();
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			map.put("divId", egovMessageSource.getMessage("fail.common.login"));
			return new ModelAndView(ajaxMainView, map);
		}
		LoginVO loginVO = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		TbMainviewVO tbMainviewVO = new TbMainviewVO();
		tbMainviewVO.setEsntlId(loginVO.getUniqId());
		tbMainviewVO.setViewIndex(dashIndex);

		tbMainviewService.updateTbMainviewIndex(tbMainviewVO);
		tbMainviewVO = tbMainviewService.selectTbMainview(tbMainviewVO);
		HttpServletRequest request = ((ServletRequestAttributes) RequestContextHolder.getRequestAttributes()).getRequest();
		request.getSession().setAttribute("tbMainviewVO", tbMainviewVO);

		String result = "OK";

		map.put("divId", result);
		return new ModelAndView(ajaxMainView, map);

	}

	@RequestMapping(value = "/pohangTp/changeCollapse.do")
	public ModelAndView changeCollapse(@RequestParam("dashcollapse") String dashcollapse, ModelMap model) throws Exception {

		Map<String, Object> map = new HashMap<String, Object>();
		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			map.put("divId", egovMessageSource.getMessage("fail.common.login"));
			return new ModelAndView(ajaxMainView, map);
		}
		LoginVO loginVO = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		TbMainviewVO tbMainviewVO = new TbMainviewVO();
		tbMainviewVO.setEsntlId(loginVO.getUniqId());
		tbMainviewVO.setViewHidden(dashcollapse);

		tbMainviewService.updateTbMainviewCollapse(tbMainviewVO);
		tbMainviewVO = tbMainviewService.selectTbMainview(tbMainviewVO);
		HttpServletRequest request = ((ServletRequestAttributes) RequestContextHolder.getRequestAttributes()).getRequest();
		request.getSession().setAttribute("tbMainviewVO", tbMainviewVO);

		String result = "OK";

		map.put("divId", result);
		return new ModelAndView(ajaxMainView, map);

	}

	@RequestMapping(value = "/pohangTp/changeRightmenu.do")
	public ModelAndView changeRightmenu(@RequestParam("dashrightmenu") String dashrightmenu, ModelMap model) throws Exception {

		Map<String, Object> map = new HashMap<String, Object>();
		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			map.put("divId", egovMessageSource.getMessage("fail.common.login"));
			return new ModelAndView(ajaxMainView, map);
		}
		LoginVO loginVO = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		TbMainviewVO tbMainviewVO = new TbMainviewVO();
		tbMainviewVO.setEsntlId(loginVO.getUniqId());
		tbMainviewVO.setRightHidden(dashrightmenu);

		tbMainviewService.updateTbMainviewrightHidden(tbMainviewVO);
		tbMainviewVO = tbMainviewService.selectTbMainview(tbMainviewVO);
		HttpServletRequest request = ((ServletRequestAttributes) RequestContextHolder.getRequestAttributes()).getRequest();
		request.getSession().setAttribute("tbMainviewVO", tbMainviewVO);

		String result = "OK";

		map.put("divId", result);
		return new ModelAndView(ajaxMainView, map);

	}


	@RequestMapping(value = "/pohangTp/changeLeftmenu.do")
	public ModelAndView changeLeftmenu(@RequestParam("dashleftmenu") String dashleftmenu, ModelMap model) throws Exception {

		Map<String, Object> map = new HashMap<String, Object>();
		// 미인증 사용자에 대한 보안처리
		Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		if (!isAuthenticated || !user.getUserSe().equals("USR")) {
			map.put("divId", egovMessageSource.getMessage("fail.common.login"));
			return new ModelAndView(ajaxMainView, map);
		}
		LoginVO loginVO = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		TbMainviewVO tbMainviewVO = new TbMainviewVO();
		tbMainviewVO.setEsntlId(loginVO.getUniqId());
		tbMainviewVO.setLeftHidden(dashleftmenu);

		tbMainviewService.updateTbMainviewleftHidden(tbMainviewVO);
		tbMainviewVO = tbMainviewService.selectTbMainview(tbMainviewVO);
		HttpServletRequest request = ((ServletRequestAttributes) RequestContextHolder.getRequestAttributes()).getRequest();
		request.getSession().setAttribute("tbMainviewVO", tbMainviewVO);

		String result = "OK";

		map.put("divId", result);
		return new ModelAndView(ajaxMainView, map);

	}

	@RequestMapping(value = "/pohangTp/popupForgetId.do")
	public String popupForgetId(ModelMap model) throws Exception {

		return "egovframework/pohangTP/inc/forgetMember";
	}


	@RequestMapping(value = "/pohangTp/forgetId.do")
	public ModelAndView forgetId(LoginVO loginVO,ModelMap model) throws Exception {

		Map<String, Object> map = new HashMap<String, Object>();
		String telNo = loginVO.getEndTelNo();
		String name = loginVO.getName();
		String mail = loginVO.getEmail();
		loginVO = loginService.searchESNTL_ID(loginVO);
		int flag = 0;
		String msg = "";
		if (loginVO == null) {
			msg = "일치하는 회원이 없습니다.";
		} else {
			Map<String, String> param = new HashMap<String, String>();
			String randomPasswrd = randomPassword();
			param.put("randomPasswrd", randomPasswrd);
			param.put("emil", mail);
			param.put("memberId", loginVO.getId());
			loginVO.setPassword(randomPasswrd);
			String pass = EgovFileScrty.encryptPassword(loginVO.getPassword(), loginVO.getId());
			loginVO.setPassword(pass);
			loginVO.setUserSe("USR");
			loginVO.setName(name);
			loginVO.setEmail(mail);
			loginVO.setEndTelNo(telNo);
			loginDAO.updatePassword(loginVO);
			sendMail(param);
			msg = "가입하신 메일로 임시 비밀번호를 발송하였습니다.";
			flag = 1;
		}
		map.put("msg", msg);
		map.put("flag", flag);
		return new ModelAndView(ajaxMainView, map);

	}

	// 비밀번호 랜덤 생성
	public String randomPassword() {
		Random rnd = new Random();
		StringBuffer buf = new StringBuffer();

		for (int i = 0; i < 10; i++) {
			if (rnd.nextBoolean()) {
				buf.append((char) ((int) (rnd.nextInt(26)) + 97));
			} else {
				buf.append((rnd.nextInt(10)));
			}
		}
		String password = String.valueOf(buf);
		return password;

	}

	public void sendMail(Map<String, String> param) {
		String mailAddr = param.get("emil");
		String password = param.get("randomPasswrd");
		String memberId = param.get("memberId");
		// setHostName에 실제 메일서버정보

		try {
			SimpleMailMessage sendemail = new SimpleMailMessage();
			// 발신계정은 임의로 입력해도 됨.
			sendemail.setTo(mailAddr);
			sendemail.setFrom("luckykin@naver.com");
			sendemail.setSubject("포항테크노파크 업무회원 임시 비밀번호 입니다.");
			sendemail.setText("포항테크노파크 아이디 : " + memberId + "\n 임시 비밀번호 : " + password + "\n 감사합니다.");
			// test mail
			// sendemail.setFrom("luckykin@naver.com");
			EMSMailSender.send(sendemail);
		} catch (Exception e) {
			e.printStackTrace();
		}

	}

	/**
	 * @Method Name : pohangTpBsupport
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 12.
	 * @변경이력 :
	 * @Method 설명 : 업무지원 페이지
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTp/common/bsupport/bsupport.do")
	public String pohangTpBsupport(ModelMap model) throws Exception {

		return "egovframework/pohangTP/common/bsupport/bsupport";
	}

	/**
	 * @Method Name : pohangTpCommunity
	 * @작성자 : "JeonHanSeok"
	 * @작성일 : 2016. 8. 12.
	 * @변경이력 :
	 * @Method 설명 : 커뮤니티
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/pohangTp/community/community.do")
	public String pohangTpCommunity(ModelMap model) throws Exception {

		return "egovframework/pohangTP/community/community";
	}

	@RequestMapping(value="/pohangTp/getPasswordUnchangedDate.do", produces = "application/json; charset=utf8")
	public @ResponseBody String getPasswordUnchangedDate( @RequestParam(value="uniqId", required=false) String uniqId
											, Model model) throws Exception {

		return loginService.selectPasswordDate(uniqId);
	}
}
