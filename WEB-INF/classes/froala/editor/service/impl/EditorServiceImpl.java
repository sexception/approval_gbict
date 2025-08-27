/*
 * Copyright 2008-2009 the original author or authors.
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */
package froala.editor.service.impl;

import javax.annotation.Resource;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.fdl.cmmn.exception.FdlException;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;
import froala.editor.EditorFileVO;
import froala.editor.EditorVO;
import froala.editor.service.EditorService;

/**
 * 파일 ServiceImpl
 * @author 임종호
 *
 */
@Service("editorService")
public class EditorServiceImpl extends EgovAbstractServiceImpl implements EditorService {

	private static final Logger LOGGER = LoggerFactory.getLogger(EditorServiceImpl.class);

	@Resource(name = "EditorDAO")
	private EditorDAO editorDao;

	/** ID Generation */
	@Resource(name = "editorFileIdGnrService")
	private EgovIdGnrService egovIdGnrService;


	@Override
	public String insertEditorFile(EditorFileVO paramVO) throws Exception {
		// TODO Auto-generated method stub
		paramVO.setFileId(egovIdGnrService.getNextStringId());
		String link = paramVO.getLink();
		String fileId = paramVO.getFileId();
		paramVO.setLink(link.concat(fileId));

		editorDao.insertEditorFile(paramVO);
		return paramVO.getFileId();
	}

	@Override
	public EditorFileVO selectEditorFile(String fileId) throws Exception {
		// TODO Auto-generated method stub
		return editorDao.selectEditorFile(fileId);
	}

	@Override
	public void deleteEditorFile(String fileId) throws Exception {
		// TODO Auto-generated method stub
		editorDao.deleteEditorFile(fileId);
	}
}
