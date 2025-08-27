package egovframework.com.sppartners.org.efd.service.impl;

import java.util.ArrayList;
import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;

import egovframework.com.sppartners.org.efd.dao.OrgEfdDAO;
import egovframework.com.sppartners.org.efd.service.OrgEfdService;
import egovframework.com.sppartners.org.user.service.UserService;
import egovframework.com.sppartners.org.user.vo.OrgCts;

@Service("orgEfdService")
public class OrgEfdServiceImpl implements OrgEfdService {

	@Resource(name = "orgEfdDAO")
	private OrgEfdDAO orgEfdDAO;

	@Resource(name = "userService")
	private UserService userService;

	/**
	 * 완료되지 않은 전자결재 문서 개 수 조회.
	 */
	@Override
	public int selectNotComplete(String esntlId) throws Exception {
		List<OrgCts> ctsList = userService.selectListCts(esntlId);
		int size = ctsList.size();
		List<String> esntlIds = new ArrayList<String>();
		for (int i = 0; i < size; i++) {
			esntlIds.add(ctsList.get(i).getCtsEsntlId());
		}
		esntlIds.add(esntlId);
		return orgEfdDAO.selectNotComplete(esntlIds);
	}

}
