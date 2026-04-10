Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 115942E7BD3
	for <criu@lists.linux.dev>; Fri, 10 Apr 2026 18:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=213.97.179.56
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1775847338; cv=none; b=qoa0uiqGUHlBX1J8fkO03ye5c1dITolZPEXiiOS6QJ+ilKtH0WFDt29t1N+SEUVqlkzR9k7jLdBAtn2qtnQsrV4xgRrWques/4pArCRm9pFgOIKU/Gcnr0+K4fO8nu5EPKgm4Ad8mc7nNgoSSWhwr9E/dB2+Dr5DJT5rEO0g/rk=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1775847338; c=relaxed/simple;
	bh=lw/eNjH/L3CezFyoLzU4srFz9X5///wSckj9bkybfwI=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=GLsESrvv7XZjMlrdPFYkDm7XZ3b0LpbappALc0NPWE+B4Fs8ePA2sI1P3WTtkDai5Q4CCL5IOu9jLOit5WjXoOca58gy780OCNGXTDQ9uRqHMKx5ZGrBBkXPsrA6McpxOdIVeZHyS2ekAy5DNrAQV7f5tfm++jcYHKR05Itz/t0=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com; spf=pass smtp.mailfrom=igalia.com; dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b=Ob55CMux; arc=none smtp.client-ip=213.97.179.56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b="Ob55CMux"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=3T0MFknD9dPp4vuBYHKqW44ODZGiQZ/tv0GeiU+kSVA=; b=Ob55CMuxkuMlV2UR1SHeHcl4gY
	SDZjWAY+VlufFxtYnqV8DDCKuYki/g+Du++zag/BrVuy+OqzppKryRK9YByYHh5xZB6bP59hTxh/h
	LCR4R25jHGY9Y17LsmpREnrrDDOiF7P2uX0gxlfVIrohz5PRVJQ+KxRjy4eg5wjsAONIkEhV7JQx7
	aMSn0ndSPIDeKlfc1o+vyyIIOcVdGqn2o3JweURdsSIiV3MtPcUe/m4eDM86psSQoKuIhFlcbK6vF
	IVjsL9lRR8f3brE5xoG0yDeOt5ufyabcX1aC8VtAAamVRWMhxsdjRAqYTqoTV4r/I4dB9SuJ9O/7H
	mifAW7yA==;
Received: from [90.240.106.137] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	id 1wBH0x-00EWTf-33; Fri, 10 Apr 2026 20:55:35 +0200
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: criu@lists.linux.dev
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	David Francis <David.Francis@amd.com>
Subject: [PATCH v2 05/23] plugins/amdgpu: Fix logging of failures to open files during restore init
Date: Fri, 10 Apr 2026 19:54:56 +0100
Message-ID: <20260410185514.51153-6-tvrtko.ursulin@igalia.com>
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

Currently failure to open files logs an unitialized stack string as the
failed path. Lets just log the basename and drop the unused stack buffer.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Reviewed-By: David Francis <David.Francis@amd.com>
---
 plugins/amdgpu/amdgpu_plugin.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/plugins/amdgpu/amdgpu_plugin.c b/plugins/amdgpu/amdgpu_plugin.c
index 1a029049173c..a55e6cef96c4 100644
--- a/plugins/amdgpu/amdgpu_plugin.c
+++ b/plugins/amdgpu/amdgpu_plugin.c
@@ -1130,7 +1130,6 @@ int amdgpu_restore_init(void)
 		int ret;
 		unsigned char *buf;
 		int num_handles = 0;
-		char img_path[PATH_MAX];
 		CriuRenderNode *rd = NULL;
 		CriuKfd *e = NULL;
 
@@ -1152,7 +1151,7 @@ int amdgpu_restore_init(void)
 
 					ret = read_fp(img_fp, buf, img_size);
 					if (ret) {
-						pr_perror("Unable to read from %s", img_path);
+						pr_perror("Unable to read from %s", dir->d_name);
 						fclose(img_fp);
 						xfree(buf);
 						return ret;
@@ -1177,7 +1176,7 @@ int amdgpu_restore_init(void)
 
 					ret = read_fp(img_fp, buf, img_size);
 					if (ret) {
-						pr_perror("Unable to read from %s", img_path);
+						pr_perror("Unable to read from %s", dir->d_name);
 						fclose(img_fp);
 						xfree(buf);
 						return ret;
-- 
2.52.0

