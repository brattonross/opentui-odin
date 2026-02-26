package main

import "core:c"

foreign import opentui "libopentui.so"

foreign opentui {
	// logging
	setLogCallback :: proc(callback: proc(level: u8, msgPtr: cstring, msgLen: c.size_t)) ---

	// event bus
	setEventCallback :: proc(callback: proc(namePtr: cstring, nameLen: c.size_t, dataPtr: cstring, dataLen: c.size_t)) ---

	// renderer management
	createRenderer :: proc(width: c.uint32_t, height: c.uint32_t, testing: c.bool, remote: c.bool) -> rawptr ---
	setTerminalEnvVar :: proc(rendererPtr: rawptr, keyPtr: cstring, keyLen: c.size_t, valuePtr: cstring, valueLen: c.size_t) -> c.bool ---
	destroyRenderer :: proc(rendererPtr: rawptr) ---
	setUseThread :: proc(rendererPtr: rawptr, useThread: c.bool) ---
	setBackgroundColor :: proc(rendererPtr: rawptr, color: [^]c.float) ---
	setRenderOffset :: proc(rendererPtr: rawptr, offset: c.uint32_t) ---
	updateStats :: proc(rendererPtr: rawptr, time: c.double, fps: c.uint32_t, frameCallbackTime: c.double) ---
	updateMemoryStats :: proc(rendererPtr: rawptr, heapUsed: c.uint32_t, heapTotal: c.uint32_t, arrayBuffers: c.uint32_t) ---
	render :: proc(rendererPtr: rawptr, force: c.bool) ---
	getNextBuffer :: proc(rendererPtr: rawptr) -> rawptr ---
	getCurrentBuffer :: proc(rendererPtr: rawptr) -> rawptr ---
	queryPixelResolution :: proc(rendererPtr: rawptr) ---
	createOptimizedBuffer :: proc(width: c.uint32_t, height: c.uint32_t, respectAlpha: c.bool, widthMethod: c.uint8_t, idPtr: cstring, idLen: c.size_t) -> rawptr ---
	destroyOptimizedBuffer :: proc(bufferPtr: rawptr) ---
	drawFrameBuffer :: proc(targetPtr: rawptr, destX: c.int32_t, destY: c.int32_t, frameBuffer: rawptr, sourceX: c.uint32_t, sourceY: c.uint32_t, sourceWidth: c.uint32_t, sourceHeight: c.uint32_t) ---
	getBufferWidth :: proc(bufferPtr: rawptr) -> c.uint32_t ---
	getBufferHeight :: proc(bufferPtr: rawptr) -> c.uint32_t ---
	bufferClear :: proc(bufferPtr: rawptr, bg: [^]c.float) ---
	bufferGetCharPtr :: proc(bufferPtr: rawptr) -> rawptr ---
	bufferGetFgPtr :: proc(bufferPtr: rawptr) -> rawptr ---
	bufferGetBgPtr :: proc(bufferPtr: rawptr) -> rawptr ---
	bufferGetAttributesPtr :: proc(bufferPtr: rawptr) -> rawptr ---
	bufferGetRespectAlpha :: proc(bufferPtr: rawptr) -> c.bool ---
	bufferSetRespectAlpha :: proc(bufferPtr: rawptr, respectAlpha: c.bool) ---
	bufferGetId :: proc(bufferPtr: rawptr, outPtr: [^]c.uint8_t, maxLen: c.size_t) -> c.size_t ---
	bufferGetRealCharSize :: proc(bufferPtr: rawptr) -> c.uint32_t ---
	bufferWriteResolvedChars :: proc(bufferPtr: rawptr, outputPtr: cstring, outputLen: c.size_t, addLineBreaks: c.bool) -> c.uint32_t ---
	bufferDrawText :: proc(bufferPtr: rawptr, text: cstring, textLen: c.size_t, x: c.uint32_t, y: c.uint32_t, fg: [^]c.float, bg: [^]c.float, attributes: c.uint32_t) ---
	bufferSetCellWithAlphaBlending :: proc(bufferPtr: rawptr, x: c.uint32_t, y: c.uint32_t, char: c.uint32_t, fg: [^]c.float, bg: [^]c.float, attributes: c.uint32_t) ---
	bufferSetCell :: proc(bufferPtr: rawptr, x: c.uint32_t, y: c.uint32_t, char: c.uint32_t, fg: [^]c.float, bg: [^]c.float, attributes: c.uint32_t) ---
	bufferFillRect :: proc(bufferPtr: rawptr, x: c.uint32_t, y: c.uint32_t, width: c.uint32_t, height: c.uint32_t, bg: [^]c.float) ---
	bufferResize :: proc(bufferPtr: rawptr, width: c.uint32_t, height: c.uint32_t) ---

	// link api
	linkAlloc :: proc(urlPtr: cstring, urlLen: c.size_t) -> c.uint32_t ---
	linkGetUrl :: proc(id: c.uint32_t, outPtr: [^]c.uint8_t, maxLen: c.size_t) -> c.size_t ---
	attributesWithLink :: proc(baseAttributes: c.uint32_t, linkId: c.uint32_t) -> c.uint32_t ---
	attributesGetLinkId :: proc(attributes: c.uint32_t) -> c.uint32_t ---

	resizeRenderer :: proc(rendererPtr: rawptr, width: c.uint32_t, height: c.uint32_t) ---

	// cursor functions
	setCursorPosition :: proc(rendererPtr: rawptr, x: c.int32_t, y: c.int32_t, visible: c.bool) ---
	setCursorColor :: proc(rendererPtr: rawptr, color: [^]c.float) ---
	getCursorState :: proc(rendererPtr: rawptr, outPtr: rawptr) ---

	// cursor and mouse pointer style
	setCursorStyleOptions :: proc(rendererPtr: rawptr, options: rawptr) ---

	// debug overlay
	setDebugOverlay :: proc(rendererPtr: rawptr, enabled: c.bool, corner: c.uint8_t) ---

	// terminal control
	clearTerminal :: proc(rendererPtr: rawptr) ---
	setTerminalTitle :: proc(rendererPtr: rawptr, titlePtr: cstring, titleLen: c.size_t) ---
	copyToClipboardOCS52 :: proc(rendererPtr: rawptr, target: c.uint8_t, payloadPtr: cstring, payloadLen: c.size_t) -> c.bool ---
	clearClipboardOSC52 :: proc(rendererPtr: rawptr, target: c.uint8_t) -> c.bool ---

	bufferDrawSuperSampleBuffer :: proc(bufferPtr: rawptr, x: c.uint32_t, y: c.uint32_t, pixelData: cstring, len: c.size_t, format: c.uint8_t, alignedBytesPerRow: c.uint32_t) ---
	bufferDrawPackedBuffer :: proc(bufferPtr: rawptr, data: cstring, dataLen: c.size_t, posX: c.uint32_t, posY: c.uint32_t, terminalWidthCells: c.uint32_t, terminalHeightCells: c.uint32_t) ---
	bufferDrawGrayscaleBuffer :: proc(bufferPtr: rawptr, posX: c.int32_t, posY: c.int32_t, intensities: [^]c.float, srcWidth: c.uint32_t, srcHeight: c.uint32_t, fg: [^]c.float, bg: [^]c.float) ---
	bufferDrawGrayscaleBufferSupersampled :: proc(bufferPtr: rawptr, posX: c.int32_t, posY: c.int32_t, intensities: [^]c.float, srcWidth: c.uint32_t, srcHeight: c.uint32_t, fg: [^]c.float, bg: [^]c.float) ---
	bufferDrawGrid :: proc(bufferPtr: rawptr, borderChars: [^]c.uint32_t, borderFg: [^]c.float, borderBg: [^]c.float, columnOffsets: [^]c.int32_t, columnCount: c.uint32_t, rowOffsets: [^]c.int32_t, rowCount: c.uint32_t, options: rawptr) ---
	bufferDrawBox :: proc(bufferPtr: rawptr, x: c.int32_t, y: c.int32_t, width: c.uint32_t, height: c.uint32_t, borderChars: [^]c.uint32_t, packedOptions: c.uint32_t, borderColor: [^]c.float, backgroundColor: [^]c.float, title: cstring, titleLen: c.uint32_t) ---
	bufferPushScissorRect :: proc(bufferPtr: rawptr, x: c.int32_t, y: c.int32_t, width: c.uint32_t, height: c.uint32_t) ---
	bufferPopScissorRect :: proc(bufferPtr: rawptr) ---
	bufferClearScissorRects :: proc(bufferPtr: rawptr) ---
	bufferPushOpacity :: proc(bufferPtr: rawptr, opacity: c.float) ---
	bufferPopOpacity :: proc(bufferPtr: rawptr) ---
	bufferGetCurrentOpacity :: proc(bufferPtr: rawptr) -> c.float ---
	bufferClearOpacity :: proc(bufferPtr: rawptr) ---

	addToHitGrid :: proc(rendererPtr: rawptr, x: c.int32_t, y: c.int32_t, width: c.uint32_t, height: c.uint32_t, id: c.uint32_t) ---
	clearCurrentHitGrid :: proc(rendererPtr: rawptr) ---
	hitGridPushScissorRect :: proc(rendererPtr: rawptr, x: c.int32_t, y: c.int32_t, width: c.uint32_t, height: c.uint32_t) ---
	hitGridPopScissorRect :: proc(rendererPtr: rawptr) ---
	hitGridClearScissorRects :: proc(rendererPtr: rawptr) ---
	addToHitGridClipped :: proc(rendererPtr: rawptr, x: c.int32_t, y: c.int32_t, width: c.uint32_t, height: c.uint32_t, id: c.uint32_t) ---
	checkHit :: proc(rendererPtr: rawptr, x: c.uint32_t, y: c.uint32_t) -> c.uint32_t ---
	getHitGridDirty :: proc(rendererPtr: rawptr) -> c.bool ---
	dumpHitGrid :: proc(rendererPtr: rawptr) ---
	dumpBuffers :: proc(rendererPtr: rawptr, timestamp: c.int64_t) ---
	dumpStdoutBuffer :: proc(rendererPtr: rawptr, timestamp: c.int64_t) ---
	restoreTerminalModes :: proc(rendererPtr: rawptr) ---
	enableMouse :: proc(rendererPtr: rawptr, enableMovement: c.bool) ---
	disableMouse :: proc(rendererPtr: rawptr) ---
	enableKittyKeyboard :: proc(rendererPtr: rawptr, flags: c.uint8_t) ---
	disableKittyKeyboard :: proc(rendererPtr: rawptr) ---
	setKittyKeyboardFlags :: proc(rendererPtr: rawptr, flags: c.uint8_t) ---
	getKittyKeyboardFlags :: proc(rendererPtr: rawptr) -> c.uint8_t ---
	setupTerminal :: proc(rendererPtr: rawptr, useAlternateScreen: c.bool) ---
	suspendRenderer :: proc(rendererPtr: rawptr) ---
	resumeRenderer :: proc(rendererPtr: rawptr) ---
	writeOut :: proc(rendererPtr: rawptr, dataPtr: cstring, dataLen: c.size_t) ---

	// textbuffer functions
	createTextBuffer :: proc(widthMethod: c.uint8_t) -> rawptr ---
	destroyTextBuffer :: proc(tb: rawptr) ---
	textBufferGetLength :: proc(tb: rawptr) -> c.uint32_t ---
	textBufferGetByteSize :: proc(tb: rawptr) -> c.uint32_t ---

	textBufferReset :: proc(tb: rawptr) ---
	textBufferClear :: proc(tb: rawptr) ---
	textBufferSetDefaultFg :: proc(tb: rawptr, fg: [^]c.float) ---
	textBufferSetDefaultBg :: proc(tb: rawptr, bg: [^]c.float) ---
	textBufferSetDefaultAttributes :: proc(tb: rawptr, attr: [^]c.uint32_t) ---
	textBufferResetDefaults :: proc(tb: rawptr) ---
	textBufferGetTabWidth :: proc(tb: rawptr) -> c.uint8_t ---
	textBufferSetTabWidth :: proc(tb: rawptr, width: c.uint8_t) ---
	textBufferRegisterMemBuffer :: proc(tb: rawptr, dataPtr: cstring, dataLen: c.size_t, owned: c.bool) -> c.uint16_t ---
	textBufferReplaceMemBuffer :: proc(tb: rawptr, id: c.uint8_t, dataPtr: cstring, dataLen: c.size_t, owned: c.bool) -> c.bool ---
	textBufferClearMemRegistry :: proc(tb: rawptr) ---
	textBufferSetTextFromMem :: proc(tb: rawptr, id: c.uint8_t) ---
	textBufferAppend :: proc(tb: rawptr, dataPtr: cstring, dataLen: c.size_t) ---
	textBufferAppendFromMemId :: proc(tb: rawptr, id: c.uint8_t) ---
	textBufferLoadFile :: proc(tb: rawptr, pathPtr: cstring, pathLen: c.size_t) -> c.bool ---
	textBufferSetStyledText :: proc(tb: rawptr, chunksPtr: [^]rawptr, chunkCount: c.size_t) --- // TODO: chunks type?
	textBufferGetLineCount :: proc(tb: rawptr) -> c.uint32_t ---
	textBufferGetPlainText :: proc(tb: rawptr, outPtr: [^]c.uint8_t, maxLen: c.size_t) -> c.size_t ---
	textBufferAddHighlightByCharRange :: proc(tb: rawptr, hl_ptr: rawptr) ---
	textBufferAddHighlight :: proc(tb: rawptr, line_idx: c.uint32_t, hl_ptr: rawptr) ---
	textBufferRemoveHighlightsByRef :: proc(tb: rawptr, hl_ref: c.uint16_t) ---
	textBufferClearLineHighlights :: proc(tb: rawptr, line_idx: c.uint32_t) ---
	textBufferClearAllHighlights :: proc(tb: rawptr) ---
	textBufferSetSyntaxStyle :: proc(tb: rawptr, style: rawptr) ---
	textBufferGetLineHighlightsPtr :: proc(tb: rawptr, line_idx: c.uint32_t, out_count: [^]c.size_t) -> rawptr ---
	textBufferFreeLineHighlights :: proc(ptr: rawptr, count: c.size_t) ---
	textBufferGetHighlightCount :: proc(tb: rawptr) -> c.uint32_t ---
	textBufferGetTextRange :: proc(tb: rawptr, start_offset: c.uint32_t, end_offset: c.uint32_t, outPtr: [^]c.uint8_t, maxLen: c.size_t) -> c.size_t ---
	textBufferGetTextRangeByCoords :: proc(tb: rawptr, start_row: c.uint32_t, start_col: c.uint32_t, end_row: c.uint32_t, end_col: c.uint32_t, outPtr: [^]c.uint8_t, maxLen: c.size_t) -> c.size_t ---

	// textbufferview functions
	createTextBufferView :: proc(tb: rawptr) -> rawptr ---
	destroyTextBufferView :: proc(view: rawptr) ---
	textBufferViewSetSelection :: proc(view: rawptr, start: c.uint32_t, end: c.uint32_t, bgColor: [^]c.float, fgColor: [^]c.float) ---
	textBufferViewResetSelection :: proc(view: rawptr) ---
	textBufferViewGetSelectionInfo :: proc(view: rawptr) -> c.uint64_t ---
	textBufferViewSetLocalSelection :: proc(view: rawptr, anchorX: c.int32_t, anchorY: c.int32_t, focusX: c.int32_t, focusY: c.int32_t, bgColor: [^]c.float, fgColor: [^]c.float) -> c.bool ---
	textBufferViewUpdateSelection :: proc(view: rawptr, end: c.uint32_t, bgColor: [^]c.float, fgColor: [^]c.float) ---
	textBufferViewUpdateLocalSelection :: proc(view: rawptr, anchorX: c.int32_t, anchorY: c.int32_t, focusX: c.int32_t, focusY: c.int32_t, bgColor: [^]c.float, fgColor: [^]c.float) -> c.bool ---
	textBufferViewResetLocalSelection :: proc(view: rawptr) ---
	textBufferViewSetWrapWidth :: proc(view: rawptr, width: c.uint32_t) ---
	textBufferViewSetWrapMode :: proc(view: rawptr, mode: c.uint8_t) ---
	textBufferViewSetViewportSize :: proc(view: rawptr, width: c.uint32_t, height: c.uint32_t) ---
	textBufferViewSetViewport :: proc(view: rawptr, x: c.uint32_t, y: c.uint32_t, width: c.uint32_t, height: c.uint32_t) ---
	textBufferViewGetVirtualLineCount :: proc(view: rawptr) -> c.uint32_t ---
	textBufferViewGetLineInfoDirect :: proc(view: rawptr, outPtr: rawptr) ---
	textBufferViewGetLogicalLineInfoDirect :: proc(view: rawptr, outPtr: rawptr) ---
	textBufferViewGetSelectedText :: proc(view: rawptr, outPtr: [^]c.uint8_t, maxLen: c.size_t) -> c.size_t ---
	textBufferViewGetPlainText :: proc(view: rawptr, outPtr: [^]c.uint8_t, maxLen: c.size_t) -> c.size_t ---
	textBufferViewSetTabIndicator :: proc(view: rawptr, indicator: c.uint32_t) ---
	textBufferViewSetTabIndicatorColor :: proc(view: rawptr, color: [^]c.float) ---
	textBufferViewSetTruncate :: proc(view: rawptr, truncate: c.bool) ---
	textBufferViewMeasureForDimensions :: proc(view: rawptr, width: c.uint32_t, height: c.uint32_t, outPtr: rawptr) -> c.bool ---
	bufferDrawTextBufferView :: proc(bufferPtr: rawptr, viewPtr: rawptr, x: c.int32_t, y: c.int32_t) ---
	bufferDrawEditorView :: proc(bufferPtr: rawptr, viewPtr: rawptr, x: c.int32_t, y: c.int32_t) ---

	// editorview functions
	createEditorView :: proc(edit_buffer: rawptr, viewport_width: c.uint32_t, viewport_height: c.uint32_t) -> rawptr ---
	destroyEditorView :: proc(view: rawptr) ---
	editorViewSetViewportSize :: proc(view: rawptr, width: c.uint32_t, height: c.uint32_t) ---
	editorViewSetViewport :: proc(view: rawptr, x: c.uint32_t, y: c.uint32_t, width: c.uint32_t, height: c.uint32_t, moveCursor: c.bool) ---
	editorViewGetViewport :: proc(view: rawptr, outX: [^]c.uint32_t, outY: [^]c.uint32_t, outWidth: [^]c.uint32_t, outHeight: [^]c.uint32_t) -> c.bool ---
	editorViewSetScrollMargin :: proc(view: rawptr, margin: c.float) ---
	editorViewSetWrapMode :: proc(view: rawptr, mode: c.uint8_t) ---
	editorViewGetVirutalLineCount :: proc(view: rawptr) -> c.uint32_t ---
	editorViewGetTotalVirtualLineCount :: proc(view: rawptr) -> c.uint32_t ---
	editorViewGetTextBufferView :: proc(view: rawptr) -> rawptr ---
	editorViewGetLineInfoDirect :: proc(view: rawptr, outPtr: rawptr) ---
	editorViewGetLogicalLineInfoDirect :: proc(view: rawptr, outPtr: rawptr) ---

	// editbuffer functions
	createEditBuffer :: proc(widthMethod: c.uint8_t) -> rawptr ---
	destroyEditBuffer :: proc(edit_buffer: rawptr) ---
	editBufferSetText :: proc(edit_buffer: rawptr, textPtr: cstring, textLen: c.size_t) ---
	editBufferSetTextFromMem :: proc(edit_buffer: rawptr, mem_id: c.uint8_t) ---
	editBufferReplaceText :: proc(edit_buffer: rawptr, textPtr: cstring, textLen: c.size_t) ---
	editBufferReplaceTextFromMem :: proc(edit_buffer: rawptr, mem_id: c.uint8_t) ---
	editBufferGetText :: proc(edit_buffer: rawptr, outPtr: [^]c.uint8_t, maxLen: c.size_t) -> c.size_t ---
	editBufferInsertChar :: proc(edit_buffer: rawptr, charPtr: cstring, charLen: c.size_t) ---
	editBufferInsertText :: proc(edit_buffer: rawptr, textPtr: cstring, textLen: c.size_t) ---
	editBufferDeleteChar :: proc(edit_buffer: rawptr) ---
	editBufferDeleteCharBackward :: proc(edit_buffer: rawptr) ---
	editBufferDeleteRange :: proc(edit_buffer: rawptr, start_row: c.uint32_t, start_col: c.uint32_t, end_row: c.uint32_t, end_col: c.uint32_t) ---
	editBufferNewLine :: proc(edit_buffer: rawptr) ---
	editBufferDeleteLine :: proc(edit_buffer: rawptr) ---
	editBufferMoveCursorLeft :: proc(edit_buffer: rawptr) ---
	editBufferMoveCursorRight :: proc(edit_buffer: rawptr) ---
	editBufferMoveCursorUp :: proc(edit_buffer: rawptr) ---
	editBufferMoveCursorDown :: proc(edit_buffer: rawptr) ---
	editBufferGotoLine :: proc(edit_buffer: rawptr, line: c.uint32_t) ---
	editBufferSetCursor :: proc(edit_buffer: rawptr, row: c.uint32_t, col: c.uint32_t) ---
	editBufferSetCursorToLineCol :: proc(edit_buffer: rawptr, row: c.uint32_t, col: c.uint32_t) ---
	editBufferSetCursorByOffset :: proc(edit_buffer: rawptr, offset: c.uint32_t) ---
	editBufferGetCursorPosition :: proc(edit_buffer: rawptr, outPtr: rawptr) ---
	editBufferGetId :: proc(edit_buffer: rawptr) -> c.uint16_t ---
	editBufferGetTextBuffer :: proc(edit_buffer: rawptr) -> rawptr ---
	editBufferDebugLogRope :: proc(edit_buffer: rawptr) ---
	editBufferUndo :: proc(edit_buffer: rawptr, outPtr: [^]c.uint8_t, maxLen: c.size_t) -> c.size_t ---
	editBufferRedo :: proc(edit_buffer: rawptr, outPtr: [^]c.uint8_t, maxLen: c.size_t) -> c.size_t ---
	editBufferCanUndo :: proc(edit_buffer: rawptr) -> c.bool ---
	editBufferCanRedo :: proc(edit_buffer: rawptr) -> c.bool ---
	editBufferClearHistory :: proc(edit_buffer: rawptr) ---
	editBufferClear :: proc(edit_buffer: rawptr) ---
	editBufferGetNextWordBoundary :: proc(edit_buffer: rawptr, outPtr: rawptr) ---
	editBufferGetPrevWordBoundary :: proc(edit_buffer: rawptr, outPtr: rawptr) ---
	editBufferGetEOL :: proc(edit_buffer: rawptr, outPtr: rawptr) ---
	editBufferOffsetToPosition :: proc(edit_buffer: rawptr, offset: c.uint32_t, outPtr: rawptr) -> c.bool ---
	editBufferPositionToOffset :: proc(edit_buffer: rawptr, row: c.uint32_t, col: c.uint32_t) -> c.uint32_t ---
	editBufferGetLineStartOffset :: proc(edit_buffer: rawptr, row: c.uint32_t) -> c.uint32_t ---
	editBufferGetTextRange :: proc(edit_buffer: rawptr, start_offset: c.uint32_t, end_offset: c.uint32_t, outPtr: [^]c.uint8_t, maxLen: c.size_t) -> c.size_t ---
	editBufferGetTextRangeByCoords :: proc(edit_buffer: rawptr, start_row: c.uint32_t, start_col: c.uint32_t, end_row: c.uint32_t, end_col: c.uint32_t, outPtr: [^]c.uint8_t, maxLen: c.size_t) -> c.size_t ---

	// EditorView selection and editing methods
	editorViewSetSelection :: proc(view: rawptr, start: c.uint32_t, end: c.uint32_t, bgColor: [^]c.float, fgColor: [^]c.float) ---
	editorViewResetSelection :: proc(view: rawptr) ---
	editorViewGetSelection :: proc(view: rawptr) -> c.uint64_t ---
	editorViewSetLocalSelection :: proc(view: rawptr, anchorX: c.int32_t, anchorY: c.int32_t, focusX: c.int32_t, focusY: c.int32_t, bgColor: [^]c.float, fgColor: [^]c.float, updateCursor: c.bool, followCursor: c.bool) -> c.bool ---
	editorViewUpdateSelection :: proc(view: rawptr, end: c.uint32_t, bgColor: [^]c.float, fgColor: [^]c.float) ---
	editorViewUpdateLocalSelection :: proc(view: rawptr, anchorX: c.int32_t, anchorY: c.int32_t, focusX: c.int32_t, focusY: c.int32_t, bgColor: [^]c.float, fgColor: [^]c.float, updateCursor: c.bool, followCursor: c.bool) -> c.bool ---
	editorViewResetLocalSelection :: proc(view: rawptr) ---
	editorViewGetSelectedTextBytes :: proc(view: rawptr, outPtr: [^]c.uint8_t, maxLen: c.size_t) -> c.size_t ---
	editorViewGetCursor :: proc(view: rawptr, outRow: [^]c.uint32_t, outCol: [^]c.uint32_t) ---
	editorViewGetText :: proc(view: rawptr, outPtr: [^]c.uint8_t, maxLen: c.size_t) -> c.size_t ---

	// EditorView VisualCursor methods
	editorViewGetVisualCursor :: proc(view: rawptr, outPtr: rawptr) ---

	editorViewMoveUpVisual :: proc(view: rawptr) ---
	editorViewMoveDownVisual :: proc(view: rawptr) ---
	editorViewDeleteSelectedText :: proc(view: rawptr) ---
	editorViewSetCursorByOffset :: proc(view: rawptr, offset: c.uint32_t) ---
	editorViewGetNextWordBoundary :: proc(view: rawptr, outPtr: rawptr) ---
	editorViewGetPrevWordBoundary :: proc(view: rawptr, outPtr: rawptr) ---
	editorViewGetEOL :: proc(view: rawptr, outPtr: rawptr) ---
	editorViewGetVisualSOL :: proc(view: rawptr, outPtr: rawptr) ---
	editorViewGetVisualEOL :: proc(view: rawptr, outPtr: rawptr) ---
	editorViewSetPlaceholderStyledText :: proc(view: rawptr, chunksPtr: [^]rawptr, chunkCount: c.size_t) ---
	editorViewSetTabIndicator :: proc(view: rawptr, indicator: c.uint32_t) ---
	editorViewSetTabIndicatorColor :: proc(view: rawptr, color: [^]c.float) ---

	getArenaAllocatedBytes :: proc() -> c.size_t ---
	getBuildOptions :: proc(out_ptr: rawptr) ---
	getAllocatorStats :: proc(out_ptr: rawptr) ---

	// SyntaxStyle functions
	createSyntaxStyle :: proc() -> rawptr ---
	destroySyntaxStyle :: proc(style: rawptr) ---
	syntaxStyleRegister :: proc(style: rawptr, namePtr: cstring, nameLen: c.size_t, fg: [^]c.float, bg: [^]c.float, attributes: c.uint32_t) -> c.uint32_t ---
	syntaxStyleResolveByName :: proc(style: rawptr, namePtr: cstring, nameLen: c.size_t) -> c.uint32_t ---
	syntaxStyleGetStyleCount :: proc(style: rawptr) -> c.size_t ---

	// Terminal capability functions
	getTerminalCapabilities :: proc(rendererPtr: rawptr, capsPtr: rawptr) ---
	processCapabilityResponse :: proc(rendererPtr: rawptr, responsePtr: cstring, responseLen: c.size_t) ---

	// Unicode encoding API
	encodeUnicode :: proc(textPtr: cstring, textLen: c.size_t, outPtr: [^]rawptr, outLenPtr: [^]c.size_t, widthMethod: c.uint8_t) -> c.bool ---
	freeUnicode :: proc(charsPtr: [^]rawptr, charsLen: c.size_t) ---
	bufferDrawChar :: proc(bufferPtr: rawptr, char: c.uint32_t, x: c.uint32_t, y: c.uint32_t, fg: [^]c.float, bg: [^]c.float, attributes: c.uint32_t) ---

	// NativeSpanFeed
	createNativeSpanFeed :: proc(options_ptr: rawptr) -> rawptr ---
	attachNativeSpanFeed :: proc(stream: rawptr) -> c.int32_t ---
	destroyNativeSpanFeed :: proc(stream: rawptr) ---
	streamWrite :: proc(stream: rawptr, src_ptr: rawptr, len: c.size_t) -> c.int32_t ---
	streamCommit :: proc(stream: rawptr) -> c.int32_t ---
	streamDrainSpans :: proc(stream: rawptr, out_ptr: rawptr, max_spans: c.uint32_t) -> c.uint32_t ---
	streamClose :: proc(stream: rawptr) -> c.int32_t ---
	streamReserve :: proc(stream: rawptr, min_len: c.uint32_t, out_ptr: rawptr) -> c.int32_t ---
	streamCommitReserved :: proc(stream: rawptr, len: c.uint32_t) -> c.int32_t ---
	streamSetOptions :: proc(stream: rawptr, options_ptr: rawptr) -> c.int32_t ---
	streamGetStats :: proc(stream: rawptr, stats_ptr: rawptr) -> c.int32_t ---
	streamSetCallback :: proc(stream: rawptr, callback: rawptr) ---
}

main :: proc() {
}
