Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD623BE659
	for <criu@lists.linux.dev>; Wed, 11 Mar 2026 09:59:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=213.97.179.56
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1773223176; cv=none; b=mNvPgdOxoA9OXG7yYS+fhBtpIJq7UdH+LjRkASaSp5HOqyp5TfI5z/HW5e0VCBmkzr5icH6WeVBXT1xsZnPN5LX+v2XkkF0soTgNS6ExRtzWqTlVvjS9jCSeskhKTeoeiSKrah9Enje+IW1wDUUZ5m+v+ocdrhl4yOsCl3peLXA=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1773223176; c=relaxed/simple;
	bh=mI2BsaKYXl594Figxg1Dj2TeX2bVjFBjLlFHUL75OlM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=VEBa/9Enu74yvcvpGInKWmeylx2/hYYQjaElhxAJST3/79Ist/M05+RqThSsLd42o9G1rFRzoF3a0DwpYKvhsBdau3qBlX9l3RccWk1fFJDtb0WqITJU/BaeFqZYQk7rArC9IfjXfkUGdh2xWSPyD/XuYMrv7VJ/Dkn7LRipnJw=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com; spf=pass smtp.mailfrom=igalia.com; dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b=suCnjxZg; arc=none smtp.client-ip=213.97.179.56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b="suCnjxZg"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=7i6Eisv68fx323+pEt55pTYF57JgfMYaGWkWA8JWxX4=; b=suCnjxZgdDGcKlugNjaDokKfuI
	ZyK5Xj9yxqc7BAYzxsVh61657YlhCHKkala6hgp7Mlx0+ztRsSMVBd1ov0+Rlqvj6iQOfqeBD8CeL
	tRo9v0LTYVZ5E9qQyltxRVXPK9QGwy8pBcnjuhzwJV2AjdBB8bwKGjf00dXFjKa+x2/EY5BG6rGir
	k8rVRl6AL6+IFRW7KTVLOa83eEuw8hUy389XeyLawnVJhPynEMp3JTpMzcdYZNvc53HMO23g9ytN9
	PbaQ9yy4G4ydWH/1C4mt1pdlHcXINtgO3fFfYhlK3yqIHoeLfr/rTkdo9rrSeallwex06SbXw5T1k
	4zV0vGJw==;
Received: from [90.240.106.137] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	id 1w0GLf-00DPuA-9X; Wed, 11 Mar 2026 10:59:27 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: criu@lists.linux.dev
Cc: David Francis <David.Francis@amd.com>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Subject: [PATCH 04/25] plugins/amdgpu: Fix drm pages size header
Date: Wed, 11 Mar 2026 09:58:53 +0000
Message-ID: <20260311095914.69184-5-tvrtko.ursulin@igalia.com>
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

Size needs to be initialized before opening the file for write, otherwise
garbage is written into the file.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Reviewed-By: David Francis <David.Francis@amd.com>
---
 plugins/amdgpu/amdgpu_plugin_drm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/plugins/amdgpu/amdgpu_plugin_drm.c b/plugins/amdgpu/amdgpu_plugin_drm.c
index e2fe4bd8a823..1ec133de262d 100644
--- a/plugins/amdgpu/amdgpu_plugin_drm.c
+++ b/plugins/amdgpu/amdgpu_plugin_drm.c
@@ -378,6 +378,7 @@ int amdgpu_plugin_drm_dump_file(int fd, int id, struct stat *drm)
 		drmPrimeHandleToFD(device_fd, boinfo->handle, 0, &dmabuf_fd);
 
 		snprintf(img_path, sizeof(img_path), IMG_DRM_PAGES_FILE, rd->id, rd->drm_render_minor, i);
+		image_size = handle_entry.size;
 		bo_contents_fp = open_img_file(img_path, true, &image_size);
 
 		posix_memalign(&buffer, sysconf(_SC_PAGE_SIZE), handle_entry.size);
-- 
2.52.0

