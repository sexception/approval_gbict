package egovframework.com.sppartners.adb.web;

import javax.annotation.Resource;

import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import com.google.gson.Gson;

import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.sppartners.adb.service.AdbNcrdService;
import egovframework.com.sppartners.adb.service.AdbTreeService;
import egovframework.com.sppartners.adb.vo.AdbDept;
import egovframework.com.sppartners.adb.vo.AdbNcrd;
import egovframework.com.sppartners.adb.vo.AdbTree;
import egovframework.com.sppartners.adb.vo.AdbUserVO;

@Controller
public class AdbTreeController {
	
	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;

	@Resource(name = "adbTreeService")
	private AdbTreeService adbTreeService;

	@Resource(name = "adbNcrdService")
	private AdbNcrdService adbNcrdService;

	/**
	 * 트리 목록 조회
	 * 
	 * @param adbDept
	 * @param adbUserVO
	 * @param adbTree
	 * @param adbNcrd
	 * @param model
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/adb/selectAdbTreeList.do")
	public String selectAdbTreeList(@ModelAttribute("adbDept") AdbDept adbDept,
			@ModelAttribute("adbUser") AdbUserVO adbUserVO,
			@ModelAttribute("adbTree") AdbTree adbTree,
			@ModelAttribute("adbNcrd") AdbNcrd adbNcrd, ModelMap model)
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
		model.addAttribute("treeList",
				adbTreeService.selectAdbTreeList(adbTree));
		return "egovframework/sppartners/adb/addressBookList";
	}

	/**
	 * 트리 목록 조회 (현 부서의 사용자만)
	 * 
	 * @param adbTree
	 * @return
	 * @throws Exception
	 */
	/*@ResponseBody
	@RequestMapping(value = "/sppartners/adb/selectAdbTreeDeptListString.do", produces = "application/text; charset=utf8")
	public String selectAdbTreeDeptListString(
			@ModelAttribute("adbTree") AdbTree adbTree) throws Exception {
		String treeId = adbTree.getTreeId();
		String result = "";
		if ("INTERNAL".equals(treeId)) {
			result = adbTreeService.selectAdbTreeDeptList(adbTree);
		}
		return result;
	}*/

	/**
	 * 트리 목록(json)
	 * 
	 * @param adbTree
	 * @param adbNcrd
	 * @return
	 * @throws Exception
	 */
	@ResponseBody
	@RequestMapping(value = "/sppartners/adb/selectAdbTreeListString.do", produces = "application/text; charset=utf8")
	public String selectAdbTreeListString(
			@ModelAttribute("adbTree") AdbTree adbTree,
			@ModelAttribute("adbNcrd") AdbNcrd adbNcrd) throws Exception {
		String treeId = adbTree.getTreeId();
		String result = "";
		if ("INTERNAL".equals(treeId)) {
			result = adbTreeService.selectAdbTreeList(adbTree);
		} else if ("PERSONAL".equals(treeId)) {
			result = adbNcrdService.selectAdbNcrdList(adbNcrd);
		}
		return result;
	}

	/**
	 * 트리 노드 조회
	 * 
	 * @param adbTree
	 * @return
	 * @throws Exception
	 */
	@ResponseBody
	@RequestMapping(value = "/sppartners/adb/selectAdbTree.do", produces = "application/json; charset=utf8")
	public String selectAdbTree(@ModelAttribute("adbTree") AdbTree adbTree)
			throws Exception {
		return adbTreeService.selectAdbTree(adbTree);
	}

	/**
	 * 트리 노드 이동
	 * 
	 * @param adbTree
	 * @return
	 * @throws Exception
	 */
	@ResponseBody
	@RequestMapping(value = "/sppartners/adb/moveAdbTree.do", produces = "application/json; charset=utf8")
	public String moveAdbTree(@ModelAttribute("adbTree") AdbTree adbTree) throws Exception {
		adbTreeService.moveAdbTree(adbTree);
		return "";
	}

	/**
	 * 트리 노드 삭제
	 * 
	 * @param adbTree
	 * @return
	 * @throws Exception
	 */
	@ResponseBody
	@RequestMapping(value = "/sppartners/adb/deleteAdbTree.do", produces = "application/json; charset=utf8")
	public String deleteAdbTree(@ModelAttribute("adbTree") AdbTree adbTree)
			throws Exception {
		return new Gson().toJson(adbTreeService.deleteAdbTree(adbTree));
	}
}
