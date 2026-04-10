Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EAB3322A3F
	for <criu@lists.linux.dev>; Fri, 10 Apr 2026 18:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=213.97.179.56
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1775847337; cv=none; b=UZ8skJDeDUhyv+eq4rzKKlGYJcfKwc/rnZs1I+lC5sOUmZsp6CyjgLvXlDX77WDC0RE4e5L1q19zrrz5ML4gsmKszWqwu99bY9/XnsaEty3TPR2zIsgCB9cZ/6Jf3j4nMgDTTz3+Ppmap4BPM9S7PUCizuEoj1Bc3K+umxYUDKQ=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1775847337; c=relaxed/simple;
	bh=n5iidEUWuNTTpOvkhreMMm+qYsSW1kwsPfU+ewmKe2g=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=IqT/ZNeXMSDPJR+Nw2fuciVSa8gWk1Y/EVNVK0stacLeEhreJJ2fZM3GAel1WaytxQ4U/er7iiSUGCJd8Vs+Vo/FSV5jKXlUi75rfUWBb15g8g/yFQxbEx0mkvRD2mu3XjS+rtpQgLXZJ2t3vUWmdOCDxbfK0cmLfudzXERsVnA=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com; spf=pass smtp.mailfrom=igalia.com; dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b=XTj0GPtj; arc=none smtp.client-ip=213.97.179.56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b="XTj0GPtj"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=BY0BFuTP8IXQdHfKsuoytoJzq0CM+dPJEpMZ4En1soA=; b=XTj0GPtjBc9ZP2FMXuLwmKzxKu
	n6VkOP1t7PHQSimRctQbvmjuvOyR2jEPl+GZNTz21XTUJnAE1YrF1qjIQiavSyXfg5k2xLzbAsQDZ
	pl9coQ0wFbUygRT8HzhsnPL9j/atIdrBe4DrxufmqdxTJ1HB/GVwsX4wyr0hYIR6UhtjDY/roYKBd
	xK11sqCNNuJ/19lCpFSJDLqCK3dwEGFFxG6CxxE2WPB83iq6avK1CgvPa6f/14XMAz7qi7EDQS4lq
	Z+sAhl9pPiAG6Trf6bvi2PX6MxGQqE0Xf0C53rVHY9i3itEtfKsI3e87oSwWuyUk7svEHeGQFqQ6A
	LhkMndng==;
Received: from [90.240.106.137] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	id 1wBH0w-00EWTZ-Bz; Fri, 10 Apr 2026 20:55:34 +0200
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: criu@lists.linux.dev
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	David Francis <David.Francis@amd.com>
Subject: [PATCH v2 04/23] plugins/amdgpu: Fix drm pages size header
Date: Fri, 10 Apr 2026 19:54:55 +0100
Message-ID: <20260410185514.51153-5-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20260410185514.51153-1-tvrtko.ursulin@igalia.com>
References: <20260410185514.51153-1-tvrtko.ursulin@igalia.com>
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
index c51e43eaf491..487c2a1e2a6d 100644
--- a/plugins/amdgpu/amdgpu_plugin_drm.c
+++ b/plugins/amdgpu/amdgpu_plugin_drm.c
@@ -414,6 +414,7 @@ int amdgpu_plugin_drm_dump_file(int fd, int id, struct stat *drm)
 		}
 
 		snprintf(img_path, sizeof(img_path), IMG_DRM_PAGES_FILE, rd->id, rd->drm_render_minor, i);
+		image_size = handle_entry.size;
 		bo_contents_fp = open_img_file(img_path, true, &image_size, true);
 		if (!bo_contents_fp) {
 			ret = -errno;
-- 
2.52.0

