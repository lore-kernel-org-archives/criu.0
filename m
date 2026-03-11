Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B3432BF41
	for <criu@lists.linux.dev>; Wed, 11 Mar 2026 09:59:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=213.97.179.56
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1773223175; cv=none; b=uuvk/XGIQOVKM/uQ6EjWTnybT02s1cULrG79fudEuok8wUOlnpfhKBNByKCarb7hJHbIOh8mhPyqw9fY6VWytvxwY3DNLSKDAeyOYxiFlxixO0aiALxF8xwmBGsneDsZt7NAHbM7Sw/UkWtVmTo8D6jP3tDfhBHPBy3+RGlZSCw=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1773223175; c=relaxed/simple;
	bh=b4hYPBPexcyqqaEDE12H2vJjPx1JSlqbAPCycDPhfes=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=RCT3S7DERW13nyX+C3/OB/LYWiaZh3QZKgk5Tkd31L0opo/YFgzz6eYnkbT+s2YAqdc2t5ljemdtn65f9tSkr5tBd1UIFF1D9IapYnqboT3WHbYxl/sTeuffNeGnBlt4OhSLcGWCiBWxxEyp/8MPlW3cUXM1lTtw1azJO7p8RBU=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com; spf=pass smtp.mailfrom=igalia.com; dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b=Kc4M2v8c; arc=none smtp.client-ip=213.97.179.56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b="Kc4M2v8c"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=wEdPW0nZ8KL81dHCehDb0M7v5Szxg3jLvqmqIz/goaY=; b=Kc4M2v8cAx4Eg6QA8NzKKaYvze
	TqOSVAjeSqqN+3maZtkZZypnKufl71tzRwGGlMYTA2a7T6gPZD5QGO9lU3aT6QBKfaNfQAZcsOPS9
	YP8RkpJZFWrpUPdkl2Lc0q8VnyW7glWT9aWxWkjq8HVwv7vZKc+cuSYf4VS8MqmpW7kC+ErwdD92A
	wLBTRXN+c/OWSCX7Orx6i6BYEfa+waEMY/Ny5zHcZXZ4XAy8x/L/kuy8tFqE9Tn/Q6VzLkW4fOcwc
	0fukOo4vPv2YShqE6OBdYrt1DjTcKcMRLJmTKzmr2/+9573O3xReNLX56cqADkTclvovsu5wDIzrk
	vc5GGYDQ==;
Received: from [90.240.106.137] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	id 1w0GLj-00DPuu-2S; Wed, 11 Mar 2026 10:59:31 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: criu@lists.linux.dev
Cc: David Francis <David.Francis@amd.com>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Subject: [PATCH 09/25] plugins/amdgpu: Check images were opened successfully
Date: Wed, 11 Mar 2026 09:58:58 +0000
Message-ID: <20260311095914.69184-10-tvrtko.ursulin@igalia.com>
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

Avoid potentially passing a NULL file pointer to fread/fwrite inside
sdma_copy_bo() and therefore invoking undefined behaviour.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Reviewed-By: David Francis <David.Francis@amd.com>
---
 plugins/amdgpu/amdgpu_plugin_drm.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/plugins/amdgpu/amdgpu_plugin_drm.c b/plugins/amdgpu/amdgpu_plugin_drm.c
index 34014783c2d4..06976a81ce1a 100644
--- a/plugins/amdgpu/amdgpu_plugin_drm.c
+++ b/plugins/amdgpu/amdgpu_plugin_drm.c
@@ -210,6 +210,11 @@ static int restore_bo_contents_drm(int drm_render_minor, CriuRenderNode *rd, int
 		snprintf(img_path, sizeof(img_path), IMG_DRM_PAGES_FILE, rd->id, drm_render_minor, i);
 
 		bo_contents_fp = open_img_file(img_path, false, &image_size);
+		if (!bo_contents_fp) {
+			ret = -EIO;
+			pr_err("Failed to open BO image file %s\n", img_path);
+			break;
+		}
 
 		ret = sdma_copy_bo(dmabufs[i], rd->bo_entries[i]->size, bo_contents_fp, buffer, buffer_size, h_dev, max_copy_size,
 				   SDMA_OP_VRAM_WRITE, true);
@@ -380,6 +385,10 @@ int amdgpu_plugin_drm_dump_file(int fd, int id, struct stat *drm)
 		snprintf(img_path, sizeof(img_path), IMG_DRM_PAGES_FILE, rd->id, rd->drm_render_minor, i);
 		image_size = handle_entry.size;
 		bo_contents_fp = open_img_file(img_path, true, &image_size);
+		if (!bo_contents_fp) {
+			ret = -EIO;
+			goto exit;
+		}
 
 		posix_memalign(&buffer, sysconf(_SC_PAGE_SIZE), handle_entry.size);
 
-- 
2.52.0

