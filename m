Received: from mail-pl1-f195.google.com (mail-pl1-f195.google.com [209.85.214.195])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 012BB23B62B
	for <criu@lists.linux.dev>; Wed, 28 Jan 2026 14:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.214.195
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1769608949; cv=none; b=hzCHmKHNTjPgmMCMU4uKGEc23+Q5SsXm9sKmBAfOTwWtJD4ZlE5PH5aEAnPFDO2hJFqKD7rfX0//MzV6XRNnAEubhWQmMHqiXIJVrSd1kPWv9x34h5ZlIfHpXmIdcZYVSuqbpaN4DPaHdW1Bcsx2isI47P3RaZyq0zLtC7ikE6Y=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1769608949; c=relaxed/simple;
	bh=TcAI0GlqP7+CKpXQHFN3krplQbdcWXXwg40RHBSP/0U=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=HuyPPdJhFhY2oyi9rE6LRlCREgpbRxxdljhUfE7XNcTuhchHsJYSayad8U6s1I2fkitdpPslUSs0SH6PUZubRXh9VS7iOUpnGCiwrG5KQ9sBoXJrzWuKYy0xb8VTq/vNDTbuXSkC2HLxuyhdaoRtxIwa5aQ8MTr5LPlL4tpeWdA=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=j5o1mS3U; arc=none smtp.client-ip=209.85.214.195
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="j5o1mS3U"
Received: by mail-pl1-f195.google.com with SMTP id d9443c01a7336-2a76f90872cso36265895ad.3
        for <criu@lists.linux.dev>; Wed, 28 Jan 2026 06:02:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1769608947; x=1770213747; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=PLKnFzWtXZYIqUvOS1a+rbq2qLpX3qhqUZpl8Yj3JAI=;
        b=j5o1mS3UlT1xxOZOEADdZZycmwZOXtPzryaMB2ISvClSH4zbjKPuDqBBYjLMl0sEyS
         9Wc8bbDChHHZTPeB9q3ibxGY4OL+lvFvUFMbRdcINr1lIwCp1O6HLY3ZWgWCcdAqYd28
         emQzhMoQxjKMBuXV/n7AF/ZraFPMJYR9RpEAgRnNEiV8U7LvtrypD20pSZg45SLarqdt
         Z3oAtR7qSrqt2LL1I8B/gHPE4FeLopjv6OBbDuI8FDo46h5VFFFqgkJ3GSUrD0N3o0jh
         jiHi7Csx2fXUK3D7iFzucbROEGo8yu6mUxEFcfPoUFSZ8/A269J8utkbL2cPwrdEQGbe
         v3ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1769608947; x=1770213747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=PLKnFzWtXZYIqUvOS1a+rbq2qLpX3qhqUZpl8Yj3JAI=;
        b=lpc1FNfgTFQ4HBQvxfntiahTxxsCisRR1mbTvQVQE43VhaSkCFZR9SGJ2y+I5mYaNB
         WnJHyVN+Fn9/9q69T7JW0jF/viux32ioKG0mE61wYbuDfi+0NXITtBX0LCL5GHCflTmI
         p0StGNlxRH+BXbM9l/ZGZFYniisG53YKgpOf8yh7f3wxEnpTNH36Z/TiEjACP9KZFijX
         RoJcxg/h4RuUSJlra6yxoEdTuAlv0HiWl+TMfzIo4Xa+DqgGm/c1DWwV9ZWT8s5WAebx
         Ukna4Bv61HdH2L/EiNcCXJe25YTD87q/Hk9eJvPVvuQ7QoY6/QwtlinrvSGfkpl4ye2B
         PoUA==
X-Forwarded-Encrypted: i=1; AJvYcCXMpwz489MwWdv4egbRgVunLkKXTP3B5g1Wm9M/gGox4GqlOsBofYAQtzxhvIP+JMBzGapZ@lists.linux.dev
X-Gm-Message-State: AOJu0Ywk1mg89YXfetk+8UOupQplyINSJOuSaYLszXLDb0k/6UoLEX8X
	yUJuldpm7BNflE52d37Blp4ta9ChUNmpSqjOrPLti/89K89WT+vy8nI8
X-Gm-Gg: AZuq6aJPxjZbCUAyihrXpbJQuwnuWO5VQro+jDbCtPYFVAal/OGsYH8IRZS72LQbWux
	Ex6NHlJiNVjK8LOmptyoACSYLt0JlcKA7CnZTQGAiA3vi4sMIYFZ4XXr3Y55DY1kdSZFIiubhPi
	nWrg9ipOQS8sBh5X/U7oO6v9g03st3W2glGhI01nzHDGA1ib9kGf52rhtzvBlNBOawZTDW+H8AD
	1NdtwiuO/vsbaOOuMYCCmWYrkZ2NgqtsuGr9BGY9f23UygA7tFtwD+HjB3T2YjqKBsP2+TvJJY5
	wiJxHYmxvpRt1+brEyGSJUbb01jN81dXXmrPfFN9kf0+TGdN6EYxb+GLKAZDQ9tgEb6SeYBwBbe
	gZZAAEF0QXBgBW+7EEzUIeRk3JEiFZRmFXm9+OXk8MEzTTh7iSUbDB/XO3SHD7BfAc62CtTeqVV
	9ja24uV/jhsZ2dMKW1OOuCL2r+b+NsWdxxcLDOAnwxiZQ=
X-Received: by 2002:a17:903:1b0d:b0:2a7:7c66:f3d1 with SMTP id d9443c01a7336-2a870d78e73mr58417885ad.26.1769608947156;
        Wed, 28 Jan 2026 06:02:27 -0800 (PST)
Received: from fedora ([2405:201:3017:184:6222:99fc:e57b:efec])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2a88b426a64sm24182115ad.45.2026.01.28.06.02.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 28 Jan 2026 06:02:26 -0800 (PST)
From: Bhavik Sachdev <b.sachdev1904@gmail.com>
To: Alejandro Colomar <alx@kernel.org>
Cc: Bhavik Sachdev <b.sachdev1904@gmail.com>,
	linux-man@vger.kernel.org,
	criu@lists.linux.dev,
	Andrei Vagin <avagin@gmail.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Jeff Layton <jlayton@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Josef Bacik <josef@toxicpanda.com>,
	Christian Brauner <brauner@kernel.org>
Subject: [PATCH 7/9] man/man2/statmount.2: Document STATMOUNT_{UIDMAP,GIDMAP}
Date: Wed, 28 Jan 2026 19:27:36 +0530
Message-ID: <03658d771bb50174b5bbba2e9d794430da3b7a15.1769608658.git.b.sachdev1904@gmail.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <cover.1769608658.git.b.sachdev1904@gmail.com>
References: <cover.1769608658.git.b.sachdev1904@gmail.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Document the STATMOUNT_{UIDMAP,GIDMAP} flags and the corresponding
fields introduced by them. Most of this is based on the commit message
provided here [1].

Link [1]:
<https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=37c4a9590e1efcae7749682239fc22a330d2d325>

Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
---
 man/man2/statmount.2 | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index 4dc312ec8..4ae609818 100644
--- a/man/man2/statmount.2
+++ b/man/man2/statmount.2
@@ -56,6 +56,10 @@ .SH SYNOPSIS
 .B "    __u32  opt_array;"
 .B "    __u32  opt_sec_num;"
 .B "    __u32  opt_sec_array;"
+.B "    __u32  mnt_uidmap_num;"
+.B "    __u32  mnt_uidmap;"
+.B "    __u32  mnt_gidmap_num;"
+.B "    __u32  mnt_gidmap;"
 .B "    char   str[];"
 .B };
 .EE
@@ -120,6 +124,8 @@ .SS The mnt_id_req structure
 STATMOUNT_SB_SOURCE	/* Want/got sb_source */
 STATMOUNT_OPT_ARRAY	/* Want/got opt_... */
 STATMOUNT_OPT_SEC_ARRAY	/* Want/got opt_sec... */
+STATMOUNT_MNT_UIDMAP	/* Want/got uidmap... */
+STATMOUNT_MNT_GIDMAP	/* Want/got gidmap... */
 .TE
 .in
 .P
@@ -307,6 +313,33 @@ .SS The returned information
 They can be iterated over the help of
 .IR smbuf.opt_sec_num .
 .TP
+.I smbuf.mnt_uidmap_num
+The number of uid mappings in case of an idmapped mount.
+If STATMOUNT_UIDMAP was not unset and this field is 0, the mount is not an idmapped mount.
+.TP
+.TP
+.I smbuf.mnt_uidmap
+The offset to the location in the
+.I smbuf.str
+buffer that contains uid mappings as string array separated by null bytes.
+They can be iterated over with the help of
+.IR smbuf.mnt_uidmap_num .
+The whole range of uid mappings must be resolvable in the caller's user namespace.
+.TP
+.TP
+.I smbuf.mnt_gidmap_num
+The number of gid mappings in case of an idmapped mount.
+If STATMOUNT_GIDMAP was not unset and this field is 0, the mount is not an idmapped mount.
+.TP
+.TP
+.I smbuf.mnt_gidmap
+The offset to the location in the
+.I smbuf.str
+buffer that contains uid mappings as string array separated by null bytes.
+They can be iterated over with the help of
+.IR smbuf.mnt_gidmap_num .
+The whole range of gid mappings must be resolvable in the caller's user namespace.
+.TP
 .SH RETURN VALUE
 On success, zero is returned.
 On error, \-1 is returned, and
-- 
2.52.0

