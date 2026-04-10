Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB0A92877F4
	for <criu@lists.linux.dev>; Fri, 10 Apr 2026 18:55:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=213.97.179.56
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1775847345; cv=none; b=mJ4dft9nBW1QhX2C2e75Vu8T77IT5xjDOORXwAv6PECZK+VwAfo00S/K/ysV7DsbpMossiPko1kFXRihYjiNwSP8W+jD5ATRLaxS4RuKZIDbia3qzT94qt+DJanY3mJg2jc3TLy4p3CmcuM8+4NK3gNM1MvU78mDrnY84KGu/8w=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1775847345; c=relaxed/simple;
	bh=xpNzZuD5H6fSzPw9W1VLXqpiyfx/649QwSdT6LqsjrQ=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=OdVy9rlx/QZ7xIN0Mn/iPXCD0dWVAQ4XogasP+CFuKlV3E5mcIL2aRPI850hCwKPXFdiqZ9+Yx8Y7579dSA+CFS+cFRGcBnd2GZccPeILLdfHyjizlWGzShuxKXs6+aHqWvIdFdyHwQNjs1XQxbPgoDNsd8a8uZV5g0DCZI2h4s=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com; spf=pass smtp.mailfrom=igalia.com; dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b=Fc++JhPY; arc=none smtp.client-ip=213.97.179.56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.b="Fc++JhPY"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=xOXkCYcSYqW4m72Erg+b5yyMivbIVw08Oi9X++zh6/s=; b=Fc++JhPYrFzc9ulB4Xz/yibt8n
	3QjnGfYMb1HZKAApcRDwihspsydfJI27m1lMqFRi6ecoxZTPK4UNSEZNkWOAtIiGW0wL6haz1utcv
	bFiEONi4x1DaQegyy1dh+MwJ758IocijEeM76Vb5zJxe6Ls2qhd2kRT5cDVi9ZlYIuiw+bqjO8QVU
	6801+dta6vHn3eiHm8sY4CiYhNvH3bXMn7rfK90EevEnC/qCauTzXBQzJdtKdANgZiWv2lXSXBWwm
	ehXpj+Wfksg8aWLMR/bah5VfQLRxuaFHtjJ0LCNF8Fc163hWVIsv57CYg9clcybxwtz0w38AEv0hU
	y26x90zQ==;
Received: from [90.240.106.137] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	id 1wBH13-00EWUl-ME; Fri, 10 Apr 2026 20:55:41 +0200
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: criu@lists.linux.dev
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	David Francis <David.Francis@amd.com>
Subject: [PATCH v2 14/23] plugins/amdgpu: Do not eat the errno in kmtIoctl
Date: Fri, 10 Apr 2026 19:55:05 +0100
Message-ID: <20260410185514.51153-15-tvrtko.ursulin@igalia.com>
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

Error logging for just a single error condition will eat the errno so lets
just remove it. All callers use pr_perror() and rely on the helper not
munching it up so no information is lost by removing the internal log.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Reviewed-By: David Francis <David.Francis@amd.com>
---
 plugins/amdgpu/amdgpu_plugin.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/plugins/amdgpu/amdgpu_plugin.c b/plugins/amdgpu/amdgpu_plugin.c
index b1c063a857da..2f63dcfa30a9 100644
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

