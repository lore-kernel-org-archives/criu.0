Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF3423BADB2
	for <criu@lists.linux.dev>; Wed, 11 Mar 2026 09:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=213.97.179.56
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1773223175; cv=none; b=dFS+fyJoYPVKj6Buv7iXwWU5M5FG4UkBUWSvTco4U6Q17CQQ+Wp7XG5XoxS1s+2O/EBruLTua8BismL63nhCdsj8sNnU3fGEMNeJziNlH7M9l//qoz9eEcziet9IWwRUpc6dkw8mXfrQlLX9UZ38IU+joY9mNx/2UjI36lv1RR0=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1773223175; c=relaxed/simple;
	bh=f3pIAesv0Qj9xr9j57bTYOry6fdlsSGE9tFhYklwdnI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=oYgCt7f2BJ9qUNFr5OCeboV+gI/C3MmNBrW8iQmr6z1+D9yXH+DJc4S+XGMHJPeusY/K6UHGRZb2n8G8YT4qRcjVm9IR794GAbaDXozCfeHcNP0MbbQa6HUPEuVP83xACuL0QFIicTFAdOUtnShHZY9Wwfx+1dL1n1wqTxy0WHM=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com; spf=pass smtp.mailfrom=igalia.com; dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b=ovzT0y6N; arc=none smtp.client-ip=213.97.179.56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b="ovzT0y6N"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=dI/Mn7MtYC8X7mJwNtioquPiI+A8QjuVUr6od7F5vF8=; b=ovzT0y6NWo7vu9et8Qh/qCc/gb
	XgmEbjCkOjJiYzj1uzrfXBv/TTRU/EUXLfCRUiMICPX/sjVjFR3OYoCsRrSmJP1TSMhhRxf59IL55
	6vw7TomkTnNwItTRUC5DjRBYlWD2FMKUY1svUqmpv8DUsKvxA4tiXYv0lZvjE+K/nIUa36KqHr7sG
	IL6rBtWb8E/CpBDyOxcpu/fgrLZ+XS5S7RS/pKqZjdJlfTzj+yURwHruYwfpl8Tvv+YSQBh+I9BOn
	+W59L1hn3bAbObViPj6uM6Ux8kfM4vFWT47CrX1TEIUasiyr//yt01dGoH129iQ6mNxIqINJEvvSG
	hmYmlMNQ==;
Received: from [90.240.106.137] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	id 1w0GLi-00DPuk-AP; Wed, 11 Mar 2026 10:59:30 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: criu@lists.linux.dev
Cc: David Francis <David.Francis@amd.com>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Subject: [PATCH 08/25] plugins/amdgpu: Close dma-buf image file if the read fails
Date: Wed, 11 Mar 2026 09:58:57 +0000
Message-ID: <20260311095914.69184-9-tvrtko.ursulin@igalia.com>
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

Consolidate to one fclose() call with the extra bonus the inconsequential
file descriptor leak is eliminated.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Reviewed-By: David Francis <David.Francis@amd.com>
---
 plugins/amdgpu/amdgpu_plugin_dmabuf.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/plugins/amdgpu/amdgpu_plugin_dmabuf.c b/plugins/amdgpu/amdgpu_plugin_dmabuf.c
index 11c9792e3649..93a975e16e83 100644
--- a/plugins/amdgpu/amdgpu_plugin_dmabuf.c
+++ b/plugins/amdgpu/amdgpu_plugin_dmabuf.c
@@ -120,6 +120,7 @@ int amdgpu_plugin_dmabuf_restore(int id)
 	}
 
 	ret = read_fp(img_fp, buf, img_size);
+	fclose(img_fp);
 	if (ret) {
 		pr_perror("Unable to read from %s", path);
 		xfree(buf);
@@ -130,10 +131,8 @@ int amdgpu_plugin_dmabuf_restore(int id)
 	if (rd == NULL) {
 		pr_perror("Unable to parse the dmabuf message %d", id);
 		xfree(buf);
-		fclose(img_fp);
 		return -1;
 	}
-	fclose(img_fp);
 
 	/* Match GEM handle with shared_dmabuf list */
 	fd_id = amdgpu_id_for_handle(rd->gem_handle);
-- 
2.52.0

