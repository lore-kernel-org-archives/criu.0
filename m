Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50AF53BADB2
	for <criu@lists.linux.dev>; Wed, 11 Mar 2026 09:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=213.97.179.56
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1773223179; cv=none; b=DfManoBJpYz+v0xMmI4Cw03R8hv9MVWO8FcPUJJSv7+sketfcYlXrnRPd0YKqwanXSrw2d/Lza+eCmChCTTA8mHiE2LgpuPw4qc8KY/q8NWXiQaze3xUFBGKDd0iili8KoXRWCHNVaB1h5aDtOEARl9QSixzEeyjjXJqhb6MG9s=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1773223179; c=relaxed/simple;
	bh=kFZxNaXbEO2mCLiNFqzCMysHTClebsOlEh46tEWpxH8=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=WmG31fJSoL6xYSdvdssvXN99ayY4iLHTPJFR0RmnnVCTFYBgdjcpu+UHqXNrowraiy2JpsQZLmvhhtlRLN5E1XaOU19m2kjmWC04fOjTkQK30kLZkekaEi+DoE9Qu47TuA7D8h4qfIs4vuBzPyp9kt//kRL+9K9WphhZaRtQ0EI=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com; spf=pass smtp.mailfrom=igalia.com; dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b=JCEIT/KB; arc=none smtp.client-ip=213.97.179.56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b="JCEIT/KB"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=VWoE5+Z0oaDGeg6OV5f/KNSm8z305Odxp41kXdqz4wM=; b=JCEIT/KBx2hXlDumbMImaVO0qm
	qgS0vIA5vVR7DPOBaucReuiZRWdFo8XbbWeKo1FyLO3n+zOA56BcnIosc8gQ05Weq9BUlAC0JEXKj
	HJxu+sYNw6VIS4L1L2e7SR4jraLJOxu8+1OsfOlW262fcNQX86S/RCYWMaGaBVe4aJ2bGNJqt3rHG
	1sWH03DoFGivsH9W11hUXniPJ4s5dYRTrzC4Uj+pFlmNK2lLCQY/8vN9/6+g9eWqmzsCdw38P590f
	4vhsC0r++lnk/n8iFEtaaDpaoA+/+cwoX0Vq3PCOFnA9jG8BZbV3aAFcNn8WZ/nNBhMNAJkGWDozd
	N61e9/Mg==;
Received: from [90.240.106.137] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	id 1w0GLo-00DPve-An; Wed, 11 Mar 2026 10:59:36 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: criu@lists.linux.dev
Cc: David Francis <David.Francis@amd.com>,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Subject: [PATCH 16/25] plugins/amdgpu: Do not eat the errno in kmtIoctl
Date: Wed, 11 Mar 2026 09:59:05 +0000
Message-ID: <20260311095914.69184-17-tvrtko.ursulin@igalia.com>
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

Error logging for just a single error condition will eat the errno so lets
just remove it. All callers use pr_perror() and rely on the helper not
munching it up so no information is lost by removing the internal log.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
---
 plugins/amdgpu/amdgpu_plugin.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/plugins/amdgpu/amdgpu_plugin.c b/plugins/amdgpu/amdgpu_plugin.c
index 1fa9fa39ecc5..dec393324be5 100644
--- a/plugins/amdgpu/amdgpu_plugin.c
+++ b/plugins/amdgpu/amdgpu_plugin.c
@@ -102,11 +102,6 @@ int kmtIoctl(int fd, unsigned long request, void *arg)
 		ret = ioctl(fd, request, arg);
 	} while (ret == -1 && max_retries-- > 0 && (errno == EINTR || errno == EAGAIN));
 
-	if (ret == -1 && errno == EBADF)
-		/* In case pthread_atfork didn't catch it, this will
-		 * make any subsequent hsaKmt calls fail in CHECK_KFD_OPEN.
-		 */
-		pr_perror("KFD file descriptor not valid in this process");
 	return ret;
 }
 
-- 
2.52.0

