Received: from mail-pl1-f195.google.com (mail-pl1-f195.google.com [209.85.214.195])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 308A32D780E
	for <criu@lists.linux.dev>; Thu, 26 Feb 2026 03:15:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.214.195
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1772075757; cv=none; b=T3iqpmkQcVj5egWgqyJ8cIHPg6I3hHVp0IBPomoy7haK3LkQJlttK0QTMXM+VuSKYEK4AQB1b+geNG9Qqy3JDocpHbAl7xbU1I7Gpp6s0mqHbu1VukUWZNcq9bpNTtsbQ7zek1Kgojh+q2HahNK7/0K7Bz/5hYPvNp/4uD9vfg8=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1772075757; c=relaxed/simple;
	bh=EctMNlMwcWH8kTFa3Hc9NImprJePmuyUjrGnoa5IqIc=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=FWG4r3Fsblx2BaRC3cr0nmWea/pH+x5Ow1572Ef1wiISkR70MiH1U1CEo7UQAtcL6x/aUnU4Rg06bPJ0yxSd4GleQodC+wf+x8IvBuF8N2ttJAm+E5G1XomBGf4KOhOQoh9GSz3ByKgGqEW2XUdqvuroG1nitzqaJT/F/1SxjFA=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=m4etTEL3; arc=none smtp.client-ip=209.85.214.195
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="m4etTEL3"
Received: by mail-pl1-f195.google.com with SMTP id d9443c01a7336-2ad9f316d68so1511625ad.2
        for <criu@lists.linux.dev>; Wed, 25 Feb 2026 19:15:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1772075755; x=1772680555; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=WszyCjKFKbn0nkF8UO+s5Uxt7j8q//zUS8zvrRDxODc=;
        b=m4etTEL3RJYbWTJmt/CKfNWGd3Iz3NiFYmbZKscrQcd3eJpgYEBLbB5G2CSFlwX9gn
         PLJJQUe8uC+0GXoGfKT+0Ku0XLXw2saK8Q4pwbaFmuISLHhvnECp6KUdf8rf/qEPULek
         q35OPIZnDMtxWWAsOzqDXi9ZCOpSeH0ml8YpyL8NgbdMcos2U983enKdT+bStDwXCYCy
         BsxGybbxTwDA4xc6rdQQvaglVzkBUgbtIV1xjuwOy+tDakl2BkmxpLkG8mD49KcKihAT
         M/xhH8CBnLhN71j6/T+Ta8Kq6ixsB9ryDhtKtC+IGoQVXimreehvmf9WYLzwAL3ANaZm
         9nRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1772075755; x=1772680555;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=WszyCjKFKbn0nkF8UO+s5Uxt7j8q//zUS8zvrRDxODc=;
        b=fwtaMliU5uRKA+6Jn6/y2crplr+JWaDWsKrLwUnxwo21ftaxP+g9VlfklGIzcJ+v4v
         L6XCZ7/1Stz/MzSWSig9SYvbGNrgJ7PbuyRd/LVxy71JDvj8gFepP4gnBYa8QPj7iv0Y
         5oL1lKpT+gr9BjcR71jITGsO7j3OJBOxK7EuZOMQfJYlDy2GWTHyn3YrhDdlfZjwIuBY
         YI0t4gKa3VZGEQ+T7bmoP7nWuqSBRefADSOVVtNZyONDluz3SKDfGl1Vth+mQ3LYUln3
         B2Ur8Tb3AXoWS6/qqKPAb+htJGLcCDJFaNr7ZRDIj8t2C/J6PPQ4EkcgOP89tbVMcbFY
         mVgw==
X-Forwarded-Encrypted: i=1; AJvYcCXrAwD88gtdMJzGhrT5JHbf4p/Llfgyb5jXYMSYrn+pbu4noU2Qyb0yMQveTW1rdLOA+/81@lists.linux.dev
X-Gm-Message-State: AOJu0Yw5OM9iHcfpBfX+ydskJwkgduVc9hI3wEmIZc+t9UoTlreMX5Ti
	n0YE8nXGV0OnI8xcJcujE7nv4GyyHxrEHjLnLqAkSFg/oa/OJ2fXgCbW6MsaA9sRSLbLjg==
X-Gm-Gg: ATEYQzwvlhl0fQzeTxMXfucWU1ppsxZ56NaahMzZg0z5c7dcaGycmLS1KId2YnUBFSQ
	dedgvjxhyQzRNlj2ZYmdB2EjMPoS141nLUnzcTT5VOBRF8WvOk5EWgLVi+uF7MOcBnNgLwweqdH
	ic5Y9HKuane28g2tx7XPnMjK1aTz4/NLHR8KCfXQyE6jsQQRA3+lcuo3S0f350LXEmNaQbyc5X7
	t4yzBXEwVu2IvK90I8mtDkt/qqNQ4klh8pg4yzyFyg89fB5MTyI4E7mamWRlfS0FSKq07Fr0eMo
	cn/GiQCr3yzHtdhu0fW8eaqMvfi/OhEWn+BivVNdq9MiaQWXTD5eJn2wG92Y69lDTmquQYkdzNx
	lmuXr5VeYWkktjyjdfFCXDBnAAE8a2L1VnPPggwORN1eji+WK8tDQrLWYoQbC3bMS4ASoIhnTFT
	UhSQNll+wK1gb2Vt8B6+dfjtY5zcypH0Gt6B6arJLCD+9xP7E073Lghg==
X-Received: by 2002:a17:902:ec8f:b0:2aa:e6c1:cea1 with SMTP id d9443c01a7336-2ae02e58e72mr7180025ad.17.1772075755271;
        Wed, 25 Feb 2026 19:15:55 -0800 (PST)
Received: from fedora ([2405:201:3017:184:8df:188f:bb44:232b])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2adfb6a041asm7242575ad.57.2026.02.25.19.15.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 25 Feb 2026 19:15:54 -0800 (PST)
From: Bhavik Sachdev <b.sachdev1904@gmail.com>
To: alx@kernel.org
Cc: avagin@gmail.com,
	b.sachdev1904@gmail.com,
	brauner@kernel.org,
	criu@lists.linux.dev,
	jlayton@kernel.org,
	josef@toxicpanda.com,
	linux-man@vger.kernel.org,
	miklos@szeredi.hu,
	ptikhomirov@virtuozzo.com
Subject: [PATCH v3] man/man2/statmount.2: Document STATMOUNT_BY_FD
Date: Thu, 26 Feb 2026 08:40:16 +0530
Message-ID: <ef5a337e52f904d7eeb1e3fa82a09b04b46a4860.1772075365.git.b.sachdev1904@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <aZzuI5pPe19gFvPf@devuan>
References: <aZzuI5pPe19gFvPf@devuan>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

STATMOUNT_BY_FD introduces the ability to get information about a mount
using a fd on the mount. This functionality is currently in linux-next
[1].

Link [1]:
<https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/commit/?h=next-20260126&id=d5bc4e31f2a3f301b4214858bec834c67bb2be5c>

Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
Message-ID: <57c96336ccfbdc05f60b7875c315a8c1dd0d14b8.1771870334.git.b.sachdev1904@gmail.com>
Message-ID: <7d4b22c595feeadb3be6df8a8781344597120f7e.1771870502.git.b.sachdev1904@gmail.com>
---
Hey Alex!

> Also, should we say the same as elsewhere?:
>	"It is an ORed combination of the following constants"
> and then a list which contains only STATMOUNT_BY_FD?

I am not really sure that statmount flags will be a ORed combination in
the future i.e (STATMOUNT_BY_FD | STATMOUNT_NEW_FLAG) would be something
that is valid.

I think for now, it is better we don't do that.

Thanks,
Bhavik

 man/man2/statmount.2 | 40 ++++++++++++++++++++++++++++++++++++++--
 1 file changed, 38 insertions(+), 2 deletions(-)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index 5ac96796c..1556342de 100644
--- a/man/man2/statmount.2
+++ b/man/man2/statmount.2
@@ -24,7 +24,10 @@ .SH SYNOPSIS
 .EX
 .B struct mnt_id_req {
 .BR "    __u32  size;" "        /* sizeof(struct mnt_id_req) */"
-.BR "    __u32  mnt_ns_fd;" "   /* fd of mnt_ns to query the mnt_id in */"
+.BR "    union {"
+.BR "           __u32  mnt_ns_fd;" "   /* fd of mnt_ns to query the mnt_id in */"
+.BR "           __u32  mnt_fd;" "      /* fd on the mount being queried */"
+.BR "    };"
 .BR "    __u64  mnt_id;" "      /* The mnt_id being queried */"
 .BR "    __u64  param;" "       /* ORed combination of the STATMOUNT_ constants */"
 .BR "    __u32  mnt_ns_id;" "   /* The id of mnt_ns to query the mnt_id in */"
@@ -89,7 +92,8 @@ .SH DESCRIPTION
 .I bufsize
 with the fields filled in as described below.
 .I flags
-must be 0.
+must either be 0 or
+.BR STATMOUNT_BY_FD .
 .P
 (Note that reserved space and padding is omitted.)
 .SS The mnt_id_req structure
@@ -110,6 +114,27 @@ .SS The mnt_id_req structure
 .I req.mnt_id
 (since Linux 6.18).
 .P
+.I req.mnt_fd
+is a file descriptor on a mount.
+If
+.B STATMOUNT_BY_FD
+flag is specified,
+.I req.mnt_id
+and
+.I req.mnt_ns_id
+are zeroed, the function will return information about the mount the fd is on
+(Since Linux 7.0).
+.P
+The fd can also be on a mount that has been lazily unmounted (see
+.BR umount2 (2)
+with
+.BR MNT_DETACH ).
+In this case,
+.BR STATMOUNT_MNT_POINT
+and
+.BR STATMOUNT_MNT_NS_ID
+will be unset, since an unmounted mount is no longer a part of the filesystem.
+.P
 .I req.mnt_id
 can be obtained from either
 .BR statx (2)
@@ -392,6 +417,17 @@ .SH ERRORS
 .I req.mnt_ns_fd
 were set.
 .TP
+.B EINVAL
+.I req.mnt_id
+or
+.I req.mnt_ns_id
+was specified alongside
+.IR req.mnt_fd .
+.TP
+.B EBADF
+.I req.mnt_fd
+is an invalid file descriptor.
+.TP
 .B E2BIG
 .I req
 is too large.
-- 
2.53.0

