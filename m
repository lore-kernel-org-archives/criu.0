Received: from mail-pl1-f195.google.com (mail-pl1-f195.google.com [209.85.214.195])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32E7D3064A0
	for <criu@lists.linux.dev>; Mon,  9 Feb 2026 21:22:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.214.195
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1770672149; cv=none; b=iZKzmmKlhwqw5NgceJCNwyUyjiSFg4ZvxIPvHnFliw7nguGkITpf853TFjyMGzhrbo3MPFezzQUCd6nIaWPRVPlvcwhNET6fY6cb4F5qiARQznH1VCSsHJa8h2eL8vZek5MT95ZG4IBH1ExzBnK+3kAoChMyTqgEj6X4InUScSA=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1770672149; c=relaxed/simple;
	bh=iChfn1MXlqQbuZwAY7gnDwwQ2aCSH6H/vlr3ZVmFPQk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=qjY/t8TgVbx0h6v6uFGYydqZ+RG3TJf9DOLs2CiIKC1u7ENy3nE7wzwHGBFteHG9ZJYTivRUpxtdlNl7rQ0QcqwvhdMdrP4sQluy2X2qns08FhEoVn5hoCGz9+ckiHbNxDjtLVCTiWFCMKjs7mgdMkYDClly0mxXI1mmnNTdax4=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=h5ha4GVf; arc=none smtp.client-ip=209.85.214.195
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="h5ha4GVf"
Received: by mail-pl1-f195.google.com with SMTP id d9443c01a7336-2a7d98c1879so28135895ad.3
        for <criu@lists.linux.dev>; Mon, 09 Feb 2026 13:22:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1770672147; x=1771276947; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=U07nqX+5kieehA/WPcxvyDlp9by4l6KzIXJP4tTGA7c=;
        b=h5ha4GVfUs5aWZmYC4HwnhouB8ODW/wAKpiyLahm/a1yQYnVSvVbnNo/965Ij1OoP0
         cHQc21AL8E/t3QiuVcihkmG2GtE5Tbmml+HIzGGdgUUD8cqmeRnmMs5y8Zvc0iJYQw8l
         hgo4UY+hI35eKBmBfrzUqq4vtIfNjO+YQDIfwlnPT2VR9ZPC+sti2qUBJmAECG7BiuXB
         LN26KfYvi5HI77Pcry2Y3pTmGAiEHleUeBi74QDLGeM1Nm/kWY+BsB9X2gomk9rQh1zj
         qZRWk8xSukMDG5nA3uHwzf2la7q8r51WLzb3+SveE7XZYsoAx7jnncraCtdU8GFdqNeh
         ny5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1770672147; x=1771276947;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=U07nqX+5kieehA/WPcxvyDlp9by4l6KzIXJP4tTGA7c=;
        b=XKE6EmdOX/JUUJUPmxjmX1mpSyoyzCmXfHyYdx/WfcxTdw9RfqREsRMw4C5rhsUCRl
         8FEonq0ThuQk0w8ZhbODhwyq0HNjlELgryH+ENtrnmxI2xxJS8BnRxdc46i211XyR5qS
         pTWl6A1wwvP5XuScf1YZt3/+0FFUEemXR4pdF/r0Wjm5fDZHejS4FN8deCvKBp2kFIef
         gs8ELPRJ4XtjxoR/vYwhDxoVQS7Xk4PGkcQ1XkkfXezNlPin7DY3rkZAI4wh1aA3DdOL
         rqEFoRviq/0HavcNmIqTc/nt/naUdvB3nh0rTz80QVGX5SuA4W6VtLLOxd4IDPuSnrh/
         dbUA==
X-Forwarded-Encrypted: i=1; AJvYcCW4L4b1DSXoI3lZcGplyjuxtWSlaeY6Ug1cCOP8GhKH80tMAJyPVaSbpRUYax562n72YTIs@lists.linux.dev
X-Gm-Message-State: AOJu0Yw8DARHO8UKulAgqsqC3MTvjStcu6Y+nDQrTa8fRmvHR6DJTDtG
	bgK3SF8rRwomeNf8gXTqFZuM67QsvDcEebKbw0t92K5mJRMEWnWLIxy9
X-Gm-Gg: AZuq6aJkWblHW81stq7DLYXeqSH/1+d7s/2TaoeV5/RCVOllFQZFd0PzAqWd4u4BWsD
	pV6Rv3tdU6zyvVxDR3DnlVjkrY1AEs86yOeEdx5tL8dob2h7FHgenM1jk2Ascyu32hf8uUo/mPH
	1864cqwY3YYYTvoYyBqWSugWwalActGe+CjIx6UA+MSCcjp3yi756Ie2kuTmYWHNZ0hV4yENbY8
	2aPwwC6ehyiMW/mpFdnIqsB5VOfmncNWR+n8NQD7rh0rVTwz/BtUgAfMGPR0dxSC+drOSX+fhgz
	D3LC9Sch6YpM4nGB3JEkPMAqj38J2HlAGHvvlPX4SmGKSZmzIFEbQsPVcdVsOm+FEjZAJv2fHSp
	04VCh5WfykIK6veCWAIQ3WRozgQYRPFCjuZKBCf19Jdulsl2pXqmYDJZJlIJ4LVwu3oz06FBp7Q
	y1pZq19pIowYsBy964jpMwQ7hmZzFpUjj8H/jnrdJ6X2Q=
X-Received: by 2002:a17:902:ce8c:b0:29f:301a:f6cf with SMTP id d9443c01a7336-2ab106e5df9mr595375ad.35.1770672147454;
        Mon, 09 Feb 2026 13:22:27 -0800 (PST)
Received: from fedora ([2405:201:3017:184:52f5:ed80:f874:1efc])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2a9521f8a50sm121346305ad.80.2026.02.09.13.22.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 09 Feb 2026 13:22:27 -0800 (PST)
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
Subject: [PATCH v1 06/10] man/man2/statmount.2: Document STATMOUNT_OPT_SEC_ARRAY
Date: Tue, 10 Feb 2026 02:47:39 +0530
Message-ID: <7d13e42ff9e236116366ba98773a9cecf097b211.1770671863.git.b.sachdev1904@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1770671863.git.b.sachdev1904@gmail.com>
References: <cover.1770671863.git.b.sachdev1904@gmail.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Document STATMOUNT_OPT_SEC_ARRAY flag and the corresponding fields
introduced by it. This text is based this commit message [1].

Retrieves only security options separated by null bytes.

Link [1]:
<https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=aefff51e1c2986e16f2780ca8e4c97b784800ab5>

Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
---
 man/man2/statmount.2 | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index e47af22c3..b7acde8f4 100644
--- a/man/man2/statmount.2
+++ b/man/man2/statmount.2
@@ -54,6 +54,8 @@ .SH SYNOPSIS
 .B "    __u32  sb_source;"
 .B "    __u32  opt_num;"
 .B "    __u32  opt_array;"
+.B "    __u32  opt_sec_num;"
+.B "    __u32  opt_sec_array;"
 .B "    char   str[];"
 .B };
 .EE
@@ -117,6 +119,7 @@ .SS The mnt_id_req structure
 STATMOUNT_FS_SUBTYPE	/* Want/got fs_subtype */
 STATMOUNT_SB_SOURCE	/* Want/got sb_source */
 STATMOUNT_OPT_ARRAY	/* Want/got opt_... */
+STATMOUNT_OPT_SEC_ARRAY	/* Want/got opt_sec... */
 .TE
 .in
 .P
@@ -287,6 +290,15 @@ .SS The returned information
 buffer that contains file system options separated by null bytes.
 They can be iterated over the help of
 .IR smbuf.opt_num .
+.I smbuf.opt_sec_num
+The number of security options set on the mount.
+.TP
+.I smbuf.opt_sec_array
+The offset to the location in the
+.I smbuf.str
+buffer that contains security options separated by null bytes.
+They can be iterated over the help of
+.IR smbuf.opt_sec_num .
 .SH RETURN VALUE
 On success, zero is returned.
 On error, \-1 is returned, and
-- 
2.53.0

