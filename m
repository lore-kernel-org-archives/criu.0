Received: from mail-pl1-f194.google.com (mail-pl1-f194.google.com [209.85.214.194])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A153101BA
	for <criu@lists.linux.dev>; Mon,  9 Feb 2026 21:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.214.194
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1770672120; cv=none; b=EHugt6IBmJIIC+3NfrbaHkknpofGX7X+LdWzDUyFsoOhHwlYoTMFPUVkiGaYAwvBJNa1WkmnEgL/umVm3urOmGM/oflH6nDkO8Au6gjmp3C9fGzODKx2ZJk1MfYWMdTuAIjJyoDFM8MOa9MS2eB10jVF939jpqJlHUhpNIKhitE=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1770672120; c=relaxed/simple;
	bh=oomHEi79RQaZ6mifEIfj0z0CmfAjot7Asb1FCviu0EM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=rNjYyQ/7XChi7xH3YwHGK1IwCbW5PYqMYymsY5yWkfsP6h33Jdd8E6eUtRWaHFXbMfmMg5RilgIMxedpT2QH0woKkHFRwgd8eCgaV4sPeSzZ4zmb4bJu6G8GlaqbM9ndG3tqXC+Qtg/qokevcywhgPB3TMlsJQlwMRcQl5CQGyQ=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=TxyE/PSR; arc=none smtp.client-ip=209.85.214.194
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="TxyE/PSR"
Received: by mail-pl1-f194.google.com with SMTP id d9443c01a7336-2aad802a27aso12237695ad.1
        for <criu@lists.linux.dev>; Mon, 09 Feb 2026 13:21:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1770672117; x=1771276917; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=Lmu8/DTIAyA4Lmg/LCTSDBfYZaHc8yuVw8UgfFnk8kU=;
        b=TxyE/PSRxscpwQ8xug24TBp4ByfCYAL9QvcA7zphPWQjWMBMWadu7fdrh0NPh2i/Ua
         f/KMQowZQdwy1vnta9g6yCq76k6wJOqYRP6WeBrO1Vj/MKpIYTagQ7u6I7v8DY3YRfmm
         Mp+BYKaGS2H5q/72xokx50vbjJb93YJ5fcqwRN+EuAQqMhgAoX+pn5xUvFQuO14PXzKz
         s8nM3Q0bvFUnDMJktr8rgcW0dQPu//Yqd9IJL1ewTszYKdus19C5HXoQlqX80XAAGNT0
         drJclfkNi48h+LMwtB8hKEvXD6YkLCtlRtYvieJcwIYIhs+pTs4X3+kFZ//W6nzpfmO6
         UVXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1770672117; x=1771276917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=Lmu8/DTIAyA4Lmg/LCTSDBfYZaHc8yuVw8UgfFnk8kU=;
        b=Oeat6gUfb9DU73GRailrzWXZULWToFPW4EM0jp2q/uFDDYzr78whqi+CoJ6dM4pcyI
         gXfNG2rCqpXZsOCNWtcBqdYPs5/j8QfMfPlHVblJebaTbggY0vvlDdtdY/pZ6pr0cPTG
         8ZxQ7X0QPTyIS3ERYi9PVopcVkgis0FnXeW7a9Sx+XsiXQZTk47MVKw1oxMFTjI9OyRy
         NeY6U0RLeeeaW520zMslJ2ldCQthZTRJvxCrOrzt+plyz7W2v8S7AJnZqrqSaRznrf3x
         Kf0E2a/fRsAn7hDsQp7OdB9K60TfBgR9kZfF1xQ6d/DDxZ2wl68oLbIXpzCyB4h9tZln
         FtHg==
X-Forwarded-Encrypted: i=1; AJvYcCWsjCSYSi5vMq2c2uLmAr07aHGtm4kW5gODqsj8+WYCkuP7RjyzSYhvX8XLxBvWKu1Qzeja@lists.linux.dev
X-Gm-Message-State: AOJu0YyW5r/2m567l/sbgmYrtAZUkKjUuFS76eM6Lx17cyoFpLpKGalD
	ZeGaS1AMBWTefRBV+QmXj61sUzPaFGA7XkLeoP/Q6kXoax/cXmq2u/Ks
X-Gm-Gg: AZuq6aIh0H9hPxxzWDG2ba5s5kTELep8M5loyCL7aWOYLIdJi7MTpSUj0b6Zz8+W7gX
	XICTObQ5pjsRr9SR/WrHrsU9u1keWIFKIIKQYFDtBjI2Lt1i9LTPEj63AxJxdGg9eu52UtjwjbD
	1EtqwCUAMeS9vGGc3Ydp1WYMjmblbbNlHiVrJF80VWqMj1v3g9nufBdRA+edva9qEn7OjjuWlBd
	lcHd0STMiwsdLHlu+n4J6MfQ0wC6IbRNyBumS7Nk2SO55mQ+9VacZI90pas02BxnfZSXdBirJOZ
	Y1f7qZsXFsLBAwGOkW+K4NCDUBZRq5El8sFLtwt0oZXT+bNgfWyG+EE45qQbG7J05rW49MvLR2L
	jnVKfhEic60x6TFx2hL2vmtklNUBsiwSc7bnr13AhHe4/aLqcQGW3BhscpSKiZbJ4yU/G8lpMTq
	EjOn5H7xxhSYaIgnpXA4IXUiurSB2o4tUESUE0EVfK7nw=
X-Received: by 2002:a17:903:38c3:b0:29e:c2dd:85ea with SMTP id d9443c01a7336-2a951633a66mr130115105ad.11.1770672117140;
        Mon, 09 Feb 2026 13:21:57 -0800 (PST)
Received: from fedora ([2405:201:3017:184:52f5:ed80:f874:1efc])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2a9521f8a50sm121346305ad.80.2026.02.09.13.21.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 09 Feb 2026 13:21:56 -0800 (PST)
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
Subject: [PATCH v1 01/10] man/man2/statmount.2: Document req.mnt_ns_id and STATMOUNT_MNT_NS_ID
Date: Tue, 10 Feb 2026 02:47:34 +0530
Message-ID: <5cf41ebf2abbcf767807be999790e0e5a6bd5865.1770671863.git.b.sachdev1904@gmail.com>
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

Document the new mnt_ns_id parameter to struct mnt_id_req and the
STATMOUNT_MNT_NS_ID flag.

req.mnt_ns_id can be used to query for a mount in a foreign mount
namespace.

STATMOUNT_MNT_NS_ID can be used to retreive the mnt_ns_id of the mount
being queried.

The mnt_ns_id parameter description is based on this commit message [1]
and STATMOUNT_MNT_NS_ID text is based on [2].

Link [1]:
<https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=71aacb4c8c3d19da053363a5fe7538a8af082d56>
Link [2]:
<https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=09b31295f833031c88419550172703d45c5401e3>

Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
---
 man/man2/statmount.2 | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index cdc96da92..f5c4da122 100644
--- a/man/man2/statmount.2
+++ b/man/man2/statmount.2
@@ -23,9 +23,10 @@ .SH SYNOPSIS
 .P
 .EX
 .B struct mnt_id_req {
-.BR "    __u32  size;" "    /* sizeof(struct mnt_id_req) */"
-.BR "    __u64  mnt_id;" "  /* The mnt_id being queried */"
-.BR "    __u64  param;" "   /* An ORed combination of the STATMOUNT_ constants */"
+.BR "    __u32  size;" "        /* sizeof(struct mnt_id_req) */"
+.BR "    __u64  mnt_id;" "      /* The mnt_id being queried */"
+.BR "    __u64  param;" "       /* An ORed combination of the STATMOUNT_ constants */"
+.BR "    __u32  mnt_ns_id;" "   /* The id of mnt_ns to query the mnt_id in */"
 .B };
 .P
 .B struct statmount {
@@ -47,6 +48,7 @@ .SH SYNOPSIS
 .B "    __u64  propagate_from;"
 .B "    __u32  mnt_root;"
 .B "    __u32  mnt_point;"
+.B "    __u64  mnt_ns_id;"
 .B "    char   str[];"
 .B };
 .EE
@@ -59,6 +61,9 @@ .SH SYNOPSIS
 .SH DESCRIPTION
 To access a mount's status,
 the caller must have CAP_SYS_ADMIN in the user namespace.
+In case of accessing a mount in a foreign mount namespace (specified via
+.IR req.mnt_ns_id ),
+the foreign mount namespace should be child of the current namespace.
 .P
 This function returns information about a mount,
 storing it in the buffer pointed to by
@@ -102,6 +107,7 @@ .SS The mnt_id_req structure
 STATMOUNT_MNT_ROOT	/* Want/got mnt_root  */
 STATMOUNT_MNT_POINT	/* Want/got mnt_point */
 STATMOUNT_FS_TYPE	/* Want/got fs_type */
+STATMOUNT_MNT_NS_ID	/* Want/got mnt_ns_id */
 .TE
 .in
 .P
@@ -130,6 +136,13 @@ .SS The mnt_id_req structure
 as one or more bits may,
 in the future,
 be used to specify an extension to the buffer.
+.P
+.I req.mnt_ns_id
+can be obtained from
+.B NS_GET_MNTNS_ID
+.BR ioctl (2)
+operation and is used to specify a foreign mount namespace in which to query
+.IR req.mnt_id .
 .SS The returned information
 The status information for the target mount is returned in the
 .I statmount
@@ -232,6 +245,9 @@ .SS The returned information
 relative to the current root (ie if you are in a
 .BR chroot ).
 It is a null-terminated string.
+.TP
+.I smbuf.mnt_ns_id
+The unique ID of the mount namespace the mount belongs to.
 .SH RETURN VALUE
 On success, zero is returned.
 On error, \-1 is returned, and
-- 
2.53.0

