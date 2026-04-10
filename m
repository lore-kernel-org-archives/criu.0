Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5240B1862
	for <criu@lists.linux.dev>; Fri, 10 Apr 2026 18:55:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=213.97.179.56
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1775847337; cv=none; b=S6W5NyYn2nWNSCptU99uKiEIpEy6J8RYCfdhMSPt5ScxPKbj9VWM5uUj2BiELe0gqebU66JmiH+BvU2/DtT84d337m6TK76gJ/6mZsQ5srlnOgOO6dfdJPW6vBjqJqDjqU15oZ7X27tGlV33kshJLWaJMo19OckuatWzlbDWQiM=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1775847337; c=relaxed/simple;
	bh=5VXsCKAoR9fmEu0xM82Ydf+ZfCHynyxUzAZ0tDI3ZYY=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=N70DrnSgnX1o8PRRHsFiUkGSYMMfnFTUR5xS2qHdysXxvrwyRVSJFonah5aZlYlb9SPktub6xOy651wlK4XbrROfafmbxjPJBttO0Mj3l0modRrcPLCDxmHHQ0u66KuqwkzXBrPjdNJnK6aWvO/oKbcBqo1y0Zv59w18D618dJ0=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com; spf=pass smtp.mailfrom=igalia.com; dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b=fGmojrGR; arc=none smtp.client-ip=213.97.179.56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b="fGmojrGR"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=yb1naVuTQF187o340apJbbq3d3h4Eb21LUQPhlrGc3I=; b=fGmojrGRrfYi8abF0u2VPVJy0n
	j6ILRe54Uh9ForU8MQnvUQcmGZr0KbX/KPJSlfA+SmyYHZ+qJUqXHiw3RPqv9iE9WkR1t99ZZMTAO
	he5aacIINnHs4QCEzUfww/X3e/bQujE0dwVgws+sqbfwhDGNh9IzySmlVPsRivQjdWToUCvHUMktN
	Jz5yK50t5hunRRTHtIQcPOOWuElgOqmmuhgSweWNsdOQxOgc+MS4v/9MF9ZRfvMP/m4iZOKwRuBs0
	m16DlD/WNtjV9JhxCeMRokdEjleQ4eepfRLVQFzoisNTGQW2FTptQzgZtPc6bca+oPFOAMAT5Mq2b
	daX6vRXA==;
Received: from [90.240.106.137] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	id 1wBH0t-00EWTJ-ES; Fri, 10 Apr 2026 20:55:31 +0200
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: criu@lists.linux.dev
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Andrei Vagin <avagin@google.com>,
	Radostin Stoyanov <rstoyanov@fedoraproject.org>,
	David Francis <David.Francis@amd.com>
Subject: [PATCH v2 00/23] Amdgpu plugin cleanups and fixes
Date: Fri, 10 Apr 2026 19:54:51 +0100
Message-ID: <20260410185514.51153-1-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.52.0
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series is a subset of previously posted as RFC:
https://lore.kernel.org/criu/CAEWA0a4ghpPeQjg1ETiQysGj5agfWwJRvMbWzhrYL5r8WZ5H7Q@mail.gmail.com/T/#mfb4ab4866a0cb440961be7170d0e107fab7eedf2

And as v1 cleanups only:
https://lore.kernel.org/criu/5e99e181-6e19-4b7d-8c10-a846ed4e74a3@igalia.com/T/#md4284ded141876b7d7b942d2d449d6100bd20a2e

It still only contains the fixes and cleanups with the render node hacks
removed.

All patches have now been reviewed, although from v1 to v2 it was a difficult
rebase do upstream movement that happened in the meantime. So I think it would
be good to smoke test it in an environemnt other than where I tested using my
amd_criu IGT.

Two patches have been dropped from the series:

  plugins/amdgpu: Check images were opened successfully
  plugins/amdgpu: Fix error handling in amdgpu_plugin_drm_restore_file()

The same fixes have since been implemented in upstream at least in:

  611af0188dfe ("plugin/amdgpu: add open_img_file error handling")
  16b252ee21a8 ("plugin/amdgpu: add missing xzalloc() NULL checks in drm")

Fingers crossed I have not messed up anything in this relatively extensive
rebase and ideally we can merge this sooner rather than later and carry on
working on top.

Cc: Andrei Vagin <avagin@google.com>
Cc: Radostin Stoyanov <rstoyanov@fedoraproject.org>
Cc: David Francis <David.Francis@amd.com>

v2:
 * Dropped some patches due upstream replicating them etc.
 * Heavy rebase due above.
 * Handled one more incorrect pr_perror.
 * Added newlines to pr_err after the pr_perror conversion.
 * Return error when adding plugin to inventory.

Tvrtko Ursulin (23):
  plugins/amgdpu: Fix one error message
  plugins/amdgpu: Remove unused current_pid global variable
  plugins/amdgpu: Remove unused new_minor from struct vma_metadata
  plugins/amdgpu: Fix drm pages size header
  plugins/amdgpu: Fix logging of failures to open files during restore
    init
  plugins/amdgpu: Propagate failure to save buffer object content
  plugins/amdgpu: Close the directory when image probing fails
  plugins/amdgpu: Close dma-buf image file if the read fails
  plugins/amdgpu: Flatten amdgpu_restore_init a bit
  plugins/amdgpu: Add error handling for seek operations
  plugins/amdgpu: Consolidate vm_info collection
  plugins/amdgpu: Remove plugin_log_msg()
  plugins/amdgpu: Reduce amount of debug logging a little bit
  plugins/amdgpu: Do not eat the errno in kmtIoctl
  plugins/amdgpu: Fix open_drm_render_device()
  plugins/amdgpu: Check sdma operation type early and once
  plugins/amdgpu: Add plugin to inventory even if process has no vmas
  plugins/amdgpu: Move drm file dump and restore into helpers
  plugins/amdgpu: Use the load_img helper in drm file restore
  plugins/amdgpu: Convert away from libc buffered file IO
  plugins/amdgpu: Use save_vma_updates for all call sites
  plugins/amdgpu: amdgpu_plugin_drm_restore_file() does not need to use
    libdrm
  plugins/amdgpu: Fix remaining wrong usages of pr_perror

 plugins/amdgpu/amdgpu_plugin.c          | 769 ++++++++++++------------
 plugins/amdgpu/amdgpu_plugin_dmabuf.c   |  17 +-
 plugins/amdgpu/amdgpu_plugin_drm.c      | 122 ++--
 plugins/amdgpu/amdgpu_plugin_drm.h      |   3 +-
 plugins/amdgpu/amdgpu_plugin_topology.c |  21 +-
 plugins/amdgpu/amdgpu_plugin_util.c     | 109 ++--
 plugins/amdgpu/amdgpu_plugin_util.h     |  17 +-
 7 files changed, 527 insertions(+), 531 deletions(-)

-- 
2.52.0

