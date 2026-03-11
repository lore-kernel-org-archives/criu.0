Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5561D3BC688
	for <criu@lists.linux.dev>; Wed, 11 Mar 2026 09:59:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=213.97.179.56
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1773223185; cv=none; b=fKKCetbvJ2cGqXYNN9ltOe8LBeeSqfyN7v/arS7w8yAVesxOCpBV78fBzpx2/6s3BwWPL/m/DX+KuTBq+tAITNUscru88Agj1ACW6iYwiJ+Adh9T8QGQASQQFmswmdTGQcibd+mR1GJ3jdvKiaDiCYtEtsblillXTixPsgO/Gfo=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1773223185; c=relaxed/simple;
	bh=E63sDQASJO01a/s5OPHYVuFyKyP6QsYIlNvu6yTsLPk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=tn6ozhTEpiG1AkSPLOS+tKWgjPCOhxSNzzZVmRWGeNfjWVBazu3r+jcrXh78kL+wUIGmlb3DAtK6HqCWPiWPfUiFcJTpCOZN94y8Wr4EfcQfT6nMUKY6mwF9mhK68Bkqt8LZ6guMcUeSzobWd7W6l8U9lI4nwoXvfnB87BbDBVE=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com; spf=pass smtp.mailfrom=igalia.com; dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b=QccY2dfL; arc=none smtp.client-ip=213.97.179.56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b="QccY2dfL"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=frjV84/zBgebE9a6tVHi1wtz0j0rixKlNS39tsZPpw4=; b=QccY2dfL51vL+d5KpAhnZ0ig0W
	91Uox/zMAY8kfqmi2QfmNBqevY2utNrHKl1Ef/Vkz6tqMWZe+eyEuD3qYMPoH7uPKGU623+o9wnd2
	1u0x4968g5RMvN+HrSkOnab61vEgZFD+mRLgXaHuVgvmhA0l1Qwj6dn6BlBiBFkpwd5KKcJNr3DB/
	LsI9CBn9kgCnRcj08V+appliq8puCOWXS0Ue4lN4DbEKOcVhO0kawS/3iS3MUtNyxQkO5860LJXYj
	q8nF5HblnuLCQYiWYu9EpPX8HvKZwq+JKWIissTUh2OZ7/psGbjdD0Wd6uXZHVia52A/tGiGEFInS
	D1LRx2EA==;
Received: from [90.240.106.137] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	id 1w0GLu-00DPwi-Ac; Wed, 11 Mar 2026 10:59:42 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: criu@lists.linux.dev
Cc: David Francis <David.Francis@amd.com>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Subject: [PATCH 24/25] plugins/amdgpu: amdgpu_plugin_drm_restore_file() does not need to use libdrm
Date: Wed, 11 Mar 2026 09:59:13 +0000
Message-ID: <20260311095914.69184-25-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20260311095914.69184-1-tvrtko.ursulin@igalia.com>
References: <20260311095914.69184-1-tvrtko.ursulin@igalia.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

There is no need to initialize and de-initialize libdrm only to use the
duplicated fd for calls to drmPrimeFDToHandle(). From the kernel's
perspective it is exactly the same file so operation is identical to just
using the passed in file descriptor.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Reviewed-By: David Francis <David.Francis@amd.com>
---
 plugins/amdgpu/amdgpu_plugin_drm.c | 18 +++---------------
 1 file changed, 3 insertions(+), 15 deletions(-)

diff --git a/plugins/amdgpu/amdgpu_plugin_drm.c b/plugins/amdgpu/amdgpu_plugin_drm.c
index 4f5fa49a870f..6479257d3aab 100644
--- a/plugins/amdgpu/amdgpu_plugin_drm.c
+++ b/plugins/amdgpu/amdgpu_plugin_drm.c
@@ -451,9 +451,7 @@ int amdgpu_plugin_drm_restore_file(int fd, CriuRenderNode *rd)
 {
 	int ret = 0;
 	bool retry_needed = false;
-	uint32_t major, minor;
-	amdgpu_device_handle h_dev;
-	int device_fd, *dmabufs;
+	int *dmabufs;
 
 	dmabufs = xzalloc(sizeof(int) * rd->num_of_bos);
 	if (!dmabufs) {
@@ -461,14 +459,6 @@ int amdgpu_plugin_drm_restore_file(int fd, CriuRenderNode *rd)
 		return -ENOMEM;
 	}
 
-	ret = amdgpu_device_initialize(fd, &major, &minor, &h_dev);
-	if (ret) {
-		pr_info("Error in init amdgpu device\n");
-		goto exit;
-	}
-
-	device_fd = amdgpu_device_get_fd(h_dev);
-
 	for (int i = 0; i < rd->num_of_bos; i++) {
 		DrmBoEntry *boinfo = rd->bo_entries[i];
 		int dmabuf_fd = -1;
@@ -492,7 +482,7 @@ int amdgpu_plugin_drm_restore_file(int fd, CriuRenderNode *rd)
 		}
 
 		if (boinfo->is_import) {
-			drmPrimeFDToHandle(device_fd, dmabuf_fd, &handle);
+			drmPrimeFDToHandle(fd, dmabuf_fd, &handle);
 		} else {
 			union drm_amdgpu_gem_create create_args = { 0 };
 
@@ -508,7 +498,7 @@ int amdgpu_plugin_drm_restore_file(int fd, CriuRenderNode *rd)
 			}
 			handle = create_args.out.handle;
 
-			drmPrimeHandleToFD(device_fd, handle, 0, &dmabuf_fd);
+			drmPrimeHandleToFD(fd, handle, 0, &dmabuf_fd);
 		}
 
 		change_args.handle = handle;
@@ -569,8 +559,6 @@ int amdgpu_plugin_drm_restore_file(int fd, CriuRenderNode *rd)
 	if (ret)
 		goto exit;
 
-	ret = amdgpu_device_deinitialize(h_dev);
-
 	if (rd->num_of_bos > 0) {
 		ret = restore_bo_contents_drm(rd->drm_render_minor, rd, fd, dmabufs);
 		if (ret)
-- 
2.52.0

