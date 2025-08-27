package egovframework.com.sppartners.org.user.web;

import java.util.HashMap;
import java.util.Map;

import javax.annotation.Resource;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.ModelAndView;

import com.google.gson.Gson;

import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.ext.jfile.view.JSonView;
import egovframework.com.sppartners.org.dept.service.DeptService;
import egovframework.com.sppartners.org.main.service.OrgService;
import egovframework.com.sppartners.org.user.service.UserService;
import egovframework.com.sppartners.org.user.vo.OrgCts;
import egovframework.com.sppartners.org.user.vo.OrgPassword;
import egovframework.com.sppartners.org.user.vo.User;
import egovframework.com.sppartners.org.user.vo.UserVO;

@Controller
@RequestMapping("/sppartners/org/user")
public class UserController {

	@Resource(name = "userService")
	private UserService userService;

	@Resource(name = "deptService")
	private DeptService deptService;

	@Resource(name = "orgService")
	private OrgService orgService;

	@Resource(name = "egovMessageSource")
	private EgovMessageSource egovMessageSource;

	/**
	 * 사용자 검색 조회.
	 */
	@ResponseBody
	@RequestMapping(value = "/selectList.do", produces = "application/json; charset=utf8")
	public String selectList(String searchKeyword, String isDeleteUser)
			throws Exception {
		if (isDeleteUser == null || isDeleteUser.equals("null")
				|| isDeleteUser.equals("")) {
			isDeleteUser = null;
		}
		return new Gson().toJson(userService.selectList(searchKeyword,
				isDeleteUser));
	}

	/**
	 * 부서별 사용자 조회.
	 */
	@ResponseBody
	@RequestMapping(value = "/selectListByDept.do", produces = "application/json; charset=utf8")
	public String selectListByDept(String orgnztId, String isDeleteUser)
			throws Exception {
		if (isDeleteUser == null || isDeleteUser.equals("null")
				|| isDeleteUser.equals("")) {
			isDeleteUser = null;
		}
		return new Gson().toJson(userService.selectListByDept(orgnztId,
				isDeleteUser));
	}

	/**
	 * 사용자 등록폼 이동.
	 */
	@RequestMapping("/insertForm.do")
	public ModelAndView insertForm() throws Exception {
		ModelAndView mav = new ModelAndView();
		mav.setViewName("egovframework/sppartners/org/user/insertForm");
		mav.addObject("user", new User());
		mav.addObject("deptList", deptService.selectListAll());
		mav.addObject("rspofcList", orgService.selectListByCodeId("RSPOFC"));
		mav.addObject("ofcpsList", orgService.selectListByCodeId("OFCPS"));
		mav.addObject("authorList", orgService.selectListByCodeId("AUTHOR"));
		return mav;
	}

	/**
	 * 사용자 이미지 등록 화면.
	 */
	@RequestMapping("/userImgInsertForm.do")
	public String userImgInsertForm(Model model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if (isAuthenticated == false) {
			String msg = egovMessageSource.getMessage("fail.common.login");
			model.addAttribute("message", msg);
			return "egovframework/pohangTP/login";
		}

		return "egovframework/sppartners/org/user/userImgInsertForm";
	}

	/**
	 * 로그인 아이디 중복 확인.
	 */
	@RequestMapping("duplicateEmplyrId.do")
	public ModelAndView duplicateEmplyrId(String emplyrId) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.addObject("success", userService.duplicateEmplyrId(emplyrId));
		return mav;
	}

	/**
	 * 사용자 등록.
	 */
	@RequestMapping("/insert.do")
	public ModelAndView insert(@ModelAttribute User user) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		userService.insertUser(user);
		mav.addObject("success", true);
		return mav;
	}

	/**
	 * 사용자 상세보기.
	 */
	@RequestMapping("/select.do")
	public ModelAndView select(String esntlId) throws Exception {
		ModelAndView mav = new ModelAndView();
		mav.setViewName("egovframework/sppartners/org/user/detail");
		mav.addObject("user", userService.selectUser(esntlId));
		mav.addObject("authorList", orgService.selectListByCodeId("AUTHOR"));
		return mav;
	}

	/**
	 * 사용자 수정폼 이동.
	 */
	@RequestMapping("/updateForm.do")
	public ModelAndView updateForm(String esntlId) throws Exception {
		ModelAndView mav = new ModelAndView();

		UserVO userVO = userService.selectUser(esntlId);

		mav.setViewName("egovframework/sppartners/org/user/updateForm");
		mav.addObject("user", userVO);

		// 공유목록있을경우에만 조회
		if (!"".equals(userVO.getTransferId()) && userVO.getTransferId() != null) {
			mav.addObject("transferList", userService.transferList(userVO.getTransferId()));
		}
		mav.addObject("deptList", deptService.selectListAll());
		mav.addObject("rspofcList", orgService.selectListByCodeId("RSPOFC"));
		mav.addObject("ofcpsList", orgService.selectListByCodeId("OFCPS"));
		mav.addObject("authorList", orgService.selectListByCodeId("AUTHOR"));
		return mav;
	}

	/**
	 * 사용자 수정.
	 */
	@RequestMapping("/update.do")
	public ModelAndView update(@ModelAttribute User user) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.addObject("success", userService.updateUser(user));
		return mav;
	}

	/**
	 * 사용자 삭제.
	 */
	@RequestMapping("/delete.do")
	public ModelAndView delete(String esntlId) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.addObject("success", userService.deleteUser(esntlId));
		return mav;
	}

	/**
	 * 사용자 복구.
	 */
	@RequestMapping("/restore.do")
	public ModelAndView restore(String esntlId) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.addObject("success", userService.restoreUser(esntlId));
		return mav;
	}

	/**
	 * 겸직 목록.
	 */
	@RequestMapping("/cts/list.do")
	public ModelAndView ctsList(String esntlId) throws Exception {
		ModelAndView mav = new ModelAndView();
		mav.setViewName("egovframework/sppartners/org/user/ctsForm");
		OrgCts orgCts = new OrgCts();
		orgCts.setEsntlId(esntlId);
		mav.addObject("orgCts", orgCts);
		mav.addObject("user", userService.selectUser(esntlId));
		mav.addObject("ctsList", userService.selectListCts(esntlId));
		mav.addObject("deptList", deptService.selectListAll());
		mav.addObject("rspofcList", orgService.selectListByCodeId("RSPOFC"));
		return mav;
	}

	/**
	 * 겸직 등록.
	 */
	@RequestMapping("/cts/insert.do")
	public ModelAndView insertCts(@ModelAttribute OrgCts orgCts)
			throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		userService.insertCts(orgCts);
		mav.addObject("success", true);
		return mav;
	}

	/**
	 * 겸직 삭제.
	 */
	@RequestMapping("/cts/delete.do")
	public ModelAndView deleteCts(@ModelAttribute OrgCts orgCts)
			throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.addObject("success", userService.deleteCts(orgCts));
		return mav;
	}

	/**
	 * 패스워드 변경 화면.
	 */
	@RequestMapping(value = "/passwordForm.do")
	public ModelAndView passwordForm(String esntlId) throws Exception {
		ModelAndView mav = new ModelAndView();
		mav.setViewName("egovframework/sppartners/org/user/passwordForm");
		mav.addObject("user", userService.selectUser(esntlId));
		return mav;
	}

	/**
	 * 패스워드 변경.
	 */
	@RequestMapping(value = "/updatePassword.do")
	public ModelAndView updatePassword(@ModelAttribute OrgPassword orgPassword)
			throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.addObject("success", userService.updatePassword(orgPassword));
		return mav;
	}

	/**
	 * 사용자맵.
	 */
	@RequestMapping(value = "/usermap.do")
	public ModelAndView usermap() throws Exception {
		ModelAndView mav = new ModelAndView();
		mav.setViewName("egovframework/sppartners/org/user/usermap");
		mav.addObject("userList", userService.selectUserMap());
		return mav;
	}

	/**
	 * 엑셀 다운로드.
	 */
	@RequestMapping(value = "/excel.do")
	public ModelAndView excel() throws Exception {
		Map<String, Object> map = new HashMap<String, Object>();
		map.put("orgUser", userService.selectListExcel());
		return new ModelAndView("orgUserExcelView", "orgUserMap", map);
	}

	/**
	 * 사용자 중지.
	 */
	/*@RequestMapping(value = "/suspendUser.do")
	public ModelAndView suspendUser(String esntlId) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.addObject("success", userService.suspendUser(esntlId));
		return mav;
	}*/

	/**
	 * 사용자 사용 복원.
	 */
	/*@RequestMapping(value = "/approvalUser.do")
	public ModelAndView approvalUser(String esntlId) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.addObject("success", userService.approvalUser(esntlId));
		return mav;
	}*/

	/**
	 * 사용자 사용 복원.
	 */
	@RequestMapping(value = "/hiddenUser.do")
	public ModelAndView hiddenUser(String esntlId) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.addObject("success", userService.hiddenUser(esntlId));
		return mav;
	}

	/**
	 * 사용자 사용 복원.
	 */
	@RequestMapping(value = "/showUser.do")
	public ModelAndView showUser(String esntlId) throws Exception {
		ModelAndView mav = new ModelAndView(JSonView.NAME);
		mav.addObject("success", userService.showUser(esntlId));
		return mav;
	}

}
