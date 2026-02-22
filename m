Received: from mail-pl1-f193.google.com (mail-pl1-f193.google.com [209.85.214.193])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69234335BA
	for <criu@lists.linux.dev>; Sun, 22 Feb 2026 14:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.214.193
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1771771949; cv=none; b=sGnHay6hnd14pwSw4PNCGO2J/aUQFLN7Tex9zUsVZt672B9alQ7RbiPGAbVw3mjEI+R9oGI6bJ2ZdpPrAhxI/BAMXizmJSR9lrbX8k6TCK4NSuVWvB3/bSBQ+D2gw8zLtDtvZif+SfM0L9ZBQYZb/YtUojug6YjbEtZSdB6UOps=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1771771949; c=relaxed/simple;
	bh=kKjyvHUC5v8vWa/YHr0RQAdziLu06dmCVlZYZMTPHoM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=uJ1QoTbauniQ2EQFcfZBkFsY/aQvB7iqSEWhdiCZfF251WgDI1s1WrvnVzIUxB9fHNFYNfTonElDRzSmkYQlKucbS7oeUSE2UamPDYP25HgH15cuou337hiux13skxPCwoa5GJLLi2+Goq3R5JRw1hl4vTX6sIQyhvum8qNbv5E=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=LWD+pcBb; arc=none smtp.client-ip=209.85.214.193
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="LWD+pcBb"
Received: by mail-pl1-f193.google.com with SMTP id d9443c01a7336-2a871daa98fso24756995ad.1
        for <criu@lists.linux.dev>; Sun, 22 Feb 2026 06:52:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1771771948; x=1772376748; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=YsOj0v0eTtK3fzZGClU5FV4gGHVzGUwcaCvRGwVlI2U=;
        b=LWD+pcBbSlYYLNvkBgXoRJ12R5wsBjXrLzlv3UAJksW6F/mmDnuvNlJch3ciA6V/dn
         VQc/tkGLh6cxUxnPFTp3RRLA0maIjGSkgxmx5Ca3Zul00MdIIUsmWbviWVJRIq6R52Iz
         vbgkhE29AcIeZy18QlLWkjLrlpLWtVqaAuL9zewBmpowD13XM18hFSilqAig56gBs4aN
         4nVH9q2QXo53+Nz1KO6ku+1RzFzJE72CKQQW9ZgZtvLfuj+nwBmMTY9uSxQKaw8wK7u+
         01i0vSxSCLYodYHi+0E6UX5+0MQ4kXasnGt/zbjCR55H+yuRYEiNMh/T8veV4CjVQaAy
         knSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1771771948; x=1772376748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=YsOj0v0eTtK3fzZGClU5FV4gGHVzGUwcaCvRGwVlI2U=;
        b=KLwEmGfJEPzfHk7LUMLo3m3HfB/9vuinfqUNYYJjQ3hmbKgXy/MN/ie2jVvPnHp9Rj
         5yKM9exIlCdc7Im9Bf9ORCdz+GDuVSnRy815shg4mrPoIRWe7f7InTNOqJbr2hmPrWTe
         OFnuEXhVupozJhVo03taunUCl4OmBgmqHYPXbliioOCt/SgTuLnyDRLgVcdYYO8beI/H
         51UclLR2A1pD0pSaqSWO+jSnbUC25HUWlvpmm0A0+kuWzZ/gEZGom6nbUgHXMmKvJXHf
         ucuXFwQOrRfjWQSmUc3SNGKKofR6Iox1pbAcWbF78MWi05TM6fRr708MgmYps4RzAOLZ
         wjpQ==
X-Forwarded-Encrypted: i=1; AJvYcCUIVCuRed7a1iCNPeZYc6l0wz7pGERKsPUzX5IunD9mhcrKVxNIeCVUfX0r0M9LfzdXcPHj@lists.linux.dev
X-Gm-Message-State: AOJu0YwXbCHDwPtHW09ymV5spuDAcCZqZa2PqqY5pDMSrD/KFp/Iqz/2
	uYnMe93e86qFVsd/q0tTmBcCgnTCV7wHqozvbo2DzeczxBhiKdduwXMm
X-Gm-Gg: AZuq6aLlG+j/JH8MoDPwqmr+y0PEzAAMUNR0zTiSU9yNdtcMnzM3onLmUA6QGh2WePj
	nqmOrRaUchIBzUYOs8yJ4BFoJGWrwb5Hxmp0b9zFX0g+m7h7dnz4T6jcuOKRplrt307kYVUacoO
	+WT8M9ZFKEt+gEYEDKgKdke1nLLfR4pmJbEHATMYVL6kEhFgSNW+MEHjj21ScRO+YxD2cbujX1K
	DvWcKW2v2F/rFGS45SGGkOj1qWOGndM+vAVv6bKrdmHEJKzVKdPntDeQ4oQxKaF+hELjQejOqeo
	NdxTZIHsx+rbGohcNXDybKGCUGr8zimA5wyi+HpmhqQvcpKKkI9izsQYajGw92RGvRpf/JR0BzX
	+CzKsz6O1bmIqk7b5qD5HahRkFRd+6qEb69nmhinAtenWeygjbvyxtjQz7LGZdqKaWuX++v03Pd
	PQd8id9ZP4P1H9PCXZ1sLvSXD2XraeB7NyClh+usp5GAroZuLgpn1c+ok=
X-Received: by 2002:a17:903:124f:b0:2a8:afbb:44fe with SMTP id d9443c01a7336-2ad74542b34mr61196775ad.43.1771771947889;
        Sun, 22 Feb 2026 06:52:27 -0800 (PST)
Received: from fedora ([2405:201:3017:184:52f5:ed80:f874:1efc])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2ad7500e02asm45355415ad.56.2026.02.22.06.52.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 22 Feb 2026 06:52:27 -0800 (PST)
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
Subject: [PATCH v2 09/10] man/man2/statmount.2: Document req.mnt_ns_fd
Date: Sun, 22 Feb 2026 20:15:59 +0530
Message-ID: <6577568b31ba8700214af1696d740d3b6aa1869d.1771771560.git.b.sachdev1904@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1771771560.git.b.sachdev1904@gmail.com>
References: <cover.1771771560.git.b.sachdev1904@gmail.com>
Precedence: bulk
X-Mailing-List: criu@lists.linux.dev
List-Id: <criu.lists.linux.dev>
List-Subscribe: <mailto:criu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:criu+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Document the new mnt_ns_fd parameter to struct mnt_id_req.

req.mnt_ns_fd can be used to query for a mount in a foreign mount
namespace.

The mnt_ns_fd parameter description is based on this commit message [1].

Link [1]:
<https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=9020d0d844ad58a051f90b1e5b82ba34123925b9>

Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
---
 man/man2/statmount.2 | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index 7951c8391..0b3a65bb3 100644
--- a/man/man2/statmount.2
+++ b/man/man2/statmount.2
@@ -24,6 +24,7 @@ .SH SYNOPSIS
 .EX
 .B struct mnt_id_req {
 .BR "    __u32  size;" "        /* sizeof(struct mnt_id_req) */"
+.BR "    __u32  mnt_ns_fd;" "   /* fd of mnt_ns to query the mnt_id in */"
 .BR "    __u64  mnt_id;" "      /* The mnt_id being queried */"
 .BR "    __u64  param;" "       /* An ORed combination of the STATMOUNT_ constants */"
 .BR "    __u32  mnt_ns_id;" "   /* The id of mnt_ns to query the mnt_id in */"
@@ -74,7 +75,9 @@ .SH DESCRIPTION
 To access a mount's status,
 the caller must have CAP_SYS_ADMIN in the user namespace.
 In case of accessing a mount in a foreign mount namespace (specified via
-.IR req.mnt_ns_id ),
+.I req.mnt_ns_id
+or
+.IR req.mnt_ns_fd ),
 the foreign mount namespace should be child of the current namespace.
 .P
 This function returns information about a mount,
@@ -97,6 +100,16 @@ .SS The mnt_id_req structure
 it should always be set to
 .IR sizeof(struct\~mnt_id_req) .
 .P
+.I req.mnt_ns_fd
+can be obtained from
+.B PIDFD_GET_MNT_NAMESPACE
+.BR ioctl (2)
+operation or by opening a file descriptor to
+.IR /proc/ pid /ns/mnt
+and is used to specify a foreign mount namespace in which to query
+.I req.mnt_id
+(Since Linux 6.18).
+.P
 .I req.mnt_id
 can be obtained from either
 .BR statx (2)
@@ -372,6 +385,13 @@ .SH ERRORS
 .I req
 is of insufficient size to be utilized.
 .TP
+.B EINVAL
+Both
+.I req.mnt_ns_id
+and
+.I req.mnt_ns_fd
+were set.
+.TP
 .B E2BIG
 .I req
 is too large.
-- 
2.53.0

