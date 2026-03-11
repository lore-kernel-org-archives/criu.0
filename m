Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56BB63C0604
	for <criu@lists.linux.dev>; Wed, 11 Mar 2026 09:59:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=213.97.179.56
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1773223177; cv=none; b=uTccsA4v9mUsVAtVgzxPF3YNL/JUTA4MNyHLCLOAdfC5VlRVQZVqBW08VPLx+7jqcSvnOZ2CrI4m9R0n7FZt1XKldKXKsB4sjAClTuf3o5caETWB1cRwZPSaJC686UiWn4lBwYZZJ3Y6pXezv6C3LgC0PruMo/2Wfdmgdb5HmKI=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1773223177; c=relaxed/simple;
	bh=u1We68c+m74PfJLlD2zdkT+/He2Rgr7G6lA4M0n01wg=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=FcYlQv7ggpmDyuCu996DlWl73bzOqb0DdhndROqsc4mrAuc6OBdS8Zbj+wQsZLTpBtwossGrG8otaerq1/ZNH8CaNfCmzCggK8WvodGrQLe86eJKQSs/jZv0l8CDXwZ5Nr+aWDXMt0cxArogOWcXTK+4/TQH3mDCLRRU9ZgTN2w=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com; spf=pass smtp.mailfrom=igalia.com; dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b=f8e5+p3I; arc=none smtp.client-ip=213.97.179.56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b="f8e5+p3I"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=nm8NDTSaxSdJ7Md8w82nYRiBWDoF3dRe7LpuoGxaXiM=; b=f8e5+p3IcQ9faVCm9mORhn/r0C
	DQzzoL1SiKrw8sNrWS1QHrJ/UPE5pspPlS8qeZsTiYxnhRXs3IO8X8U4R//vCEo1vmw8AN1P05txu
	AH776wE6Ktok0qY3vPeQjEeMXTnlCelTRgMLVvhTpQXj8jNctc9Ya+4tyn944mUqYUgrMwffVh0LM
	+iafMnnZ2ZXGyMuni1j5WH5vWmHvKJ/a6clqLVrVsZWNA1Z6AYA7R3jcgmLatPL60RhHHCdE3KVss
	aWHXBmvnpe42E6kNMgl6056LYMSlQ46zGWcbbQ5I7tUq/EvusvjcIaIMAsQMJkF0MSh1B04CSAnWs
	dXht+hFQ==;
Received: from [90.240.106.137] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	id 1w0GLg-00DPuE-1Q; Wed, 11 Mar 2026 10:59:28 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: criu@lists.linux.dev
Cc: David Francis <David.Francis@amd.com>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Subject: [PATCH 05/25] plugins/amdgpu: Fix logging of failures to open files during restore init
Date: Wed, 11 Mar 2026 09:58:54 +0000
Message-ID: <20260311095914.69184-6-tvrtko.ursulin@igalia.com>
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

Currently failure to open files logs an unitialized stack string as the
failed path. Lets just log the basename and drop the unused stack buffer.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Reviewed-By: David Francis <David.Francis@amd.com>
---
 plugins/amdgpu/amdgpu_plugin.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/plugins/amdgpu/amdgpu_plugin.c b/plugins/amdgpu/amdgpu_plugin.c
index 65f3083cd597..ad5937b942b6 100644
--- a/plugins/amdgpu/amdgpu_plugin.c
+++ b/plugins/amdgpu/amdgpu_plugin.c
@@ -1128,7 +1128,6 @@ int amdgpu_restore_init(void)
 		int ret;
 		unsigned char *buf;
 		int num_handles = 0;
-		char img_path[PATH_MAX];
 		CriuRenderNode *rd = NULL;
 		CriuKfd *e = NULL;
 
@@ -1147,7 +1146,7 @@ int amdgpu_restore_init(void)
 
 					ret = read_fp(img_fp, buf, img_size);
 					if (ret) {
-						pr_perror("Unable to read from %s", img_path);
+						pr_perror("Unable to read from %s", dir->d_name);
 						fclose(img_fp);
 						xfree(buf);
 						return ret;
@@ -1169,7 +1168,7 @@ int amdgpu_restore_init(void)
 
 					ret = read_fp(img_fp, buf, img_size);
 					if (ret) {
-						pr_perror("Unable to read from %s", img_path);
+						pr_perror("Unable to read from %s", dir->d_name);
 						fclose(img_fp);
 						xfree(buf);
 						return ret;
-- 
2.52.0

