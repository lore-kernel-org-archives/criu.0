Received: from mail-pl1-f194.google.com (mail-pl1-f194.google.com [209.85.214.194])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A4230B539
	for <criu@lists.linux.dev>; Mon,  9 Feb 2026 21:22:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.214.194
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1770672171; cv=none; b=iqF7JkRd4YRq8vZROGeKweBudHY1ZUIr9SJHTzdwuB+/OQ+JyYsnDJh2ZFsLIcH5LPM4MJ1FUDXYUxKxzVvy7dUPm/Re5u0HM56FRbq3SjIYidqJHfIRH5ubQcbPV2nIh6IR4RURktmodeac6GW7ZoCsePzBd5GKI29EG8BRDN0=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1770672171; c=relaxed/simple;
	bh=XbW3gGg8wKm94FKkKVRS7sL7Cq3bBVppcx6Y0fQcYDs=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=LaK119o+qvoL0t1HPsvU8MH/NUv69Fcg1GolWyyAm1GsWVcdaTdQ+CzSe/IRTfSp3I/UODJa1x6NSC1jfqUnxzMC3Q5KNflVAPZ3JhRPa+zdzWdO/bPC6rSyXK0wwdUwJYDaAPJKPPIrK5G5XZpZuNin9ct9wotDZEvMyKb3vTg=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=EdqZPjQE; arc=none smtp.client-ip=209.85.214.194
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="EdqZPjQE"
Received: by mail-pl1-f194.google.com with SMTP id d9443c01a7336-2aae146b604so12112465ad.3
        for <criu@lists.linux.dev>; Mon, 09 Feb 2026 13:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1770672170; x=1771276970; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=JOhtZzDM3ftMKiaijyxqCjnL3u0pxWrJe8u3S6Y7mUk=;
        b=EdqZPjQE5sBTF8cCOKx0tZ+02b6v29uVtFODPr73Br28T4n+TArGqH5t5kyAoYmHxc
         PtdTTh2xh0swuArOXWtLmQfwiH+04CjTyyozj7WEftYD88h5qiMa+fjUJFbJJQxFIxls
         qgoJxvV8ggyd9Raq6c8e2U1yRfnFFfwVhsOmXdFRM43ZUdJxMt8iHcfmoPwJhnDChjH9
         ybh+wc3aX7KbFFKPhcNVdXKR4YLglVbNBj81jRM/5H/7ZFvf4BM0QOimnl3DceKyzcEC
         3HYmgvrPwRzuxwWnVPzhT8tVKj5Y9f6vujf2iNzlCZvn6+O5Spy6NR4ZYeEAZIWXIlyp
         qdhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1770672170; x=1771276970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=JOhtZzDM3ftMKiaijyxqCjnL3u0pxWrJe8u3S6Y7mUk=;
        b=A4X7E9DnU46ywpQ8oNyMYL/TUW3MLACGdjrCu8fKPGtBzdiNzczlgIP/DT/b+NKFRj
         F6CUysKLBc7cI9nQVxCSErCXpu86owtLZO8AAz76iBlsMjbIWOADz4VspZTPR8FMPSpJ
         rbartOEMoZV4F90u24afFhPUw/RkSi47wGlpbqhiLC8XDekuNXy8S9VFmqNz3Y6IEddJ
         mcoQAaLXy93/wMnF0xOIvOHlbcy5WpPAQztj1P33E8ai2cmsWPAxxEiw0ZtjEw+rmlEK
         rTTWy79r3YJCFs1+vDRF+ABDjaD4n3WuVlcpNvmgSlQC5fTmeQwjoqaWlrcvyUuWr4cY
         wZlw==
X-Forwarded-Encrypted: i=1; AJvYcCXLphT6hguWTEmojL1/8/M7JIEOyA4oHxa/InFMBpHXaQXLjJ+vtfkL4zr1sCsiobkB3NnL@lists.linux.dev
X-Gm-Message-State: AOJu0YwgbhssFVzlm7dmc1TeySYfaRBaLfFxI4kpk0LlRAy1KFtHaZJg
	3FcjjMPQyCoutpGdt46l/2EHnf5nUuBBJGBIPhG7a0qZaPq8QHaeyu7L
X-Gm-Gg: AZuq6aLwkUNzXuT0C7zGwX6edv9LbYFatSUvPnipW5RoY4xYiIezo37OcdRXOAyNVR3
	poG5zU9eOT2zAQHRlkh1bK5B4MgKbjx5J7qtDVZ9mObjdLO0EFscCZimqZl09C4+PfZJnRi9RwT
	+EkMRz3YM8+h5sxjvtfLLrdD7ABYRwFH3DzM/bWTo0TguM25nlRckZK5gS04NyuMwYW6+MVEqMR
	NKa1vhs1EB2nLYHAcshZHmIM/wNMBhllRyEfjoYHqmCAOOoSUv622vvutrRPPUjFS9ZhGhQSPV6
	hc8hotTybv1iuuvx0YI7vj4+5GIuKzPf5h6bQtLX11dgXH4Plv+7QTHblLHlagPfuSzJE2B6S1H
	53iYX34Euet65ApSnymidffMJ73E9iKYi/JzJbZRUl1MxmmImCpm9UoLUbQ9I0tnuNP7paILGvj
	NFrjP9jQZ3XGbMYvMHC76CV1nVi//T/jrOTBHZJ4lNlrE=
X-Received: by 2002:a17:902:f54e:b0:2aa:eaa7:2a9 with SMTP id d9443c01a7336-2ab105482fcmr706875ad.8.1770672169945;
        Mon, 09 Feb 2026 13:22:49 -0800 (PST)
Received: from fedora ([2405:201:3017:184:52f5:ed80:f874:1efc])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2a9521f8a50sm121346305ad.80.2026.02.09.13.22.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 09 Feb 2026 13:22:49 -0800 (PST)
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
Subject: [PATCH v1 10/10] man/man2/statmount.2: Document STATMOUNT_BY_FD
Date: Tue, 10 Feb 2026 02:47:43 +0530
Message-ID: <fd68e1d5a021275af117f5668022bcc44d5d226b.1770671863.git.b.sachdev1904@gmail.com>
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

STATMOUNT_BY_FD introduces the ability to get information about a mount
using a fd on the mount. This functionality is currently in linux-next
[1].

Link [1]:
<https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/commit/?h=next-20260126&id=d5bc4e31f2a3f301b4214858bec834c67bb2be5c>

Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
---
 man/man2/statmount.2 | 35 +++++++++++++++++++++++++++++++++--
 1 file changed, 33 insertions(+), 2 deletions(-)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index e835eb0f6..484fec383 100644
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
 .BR "    __u64  param;" "       /* An ORed combination of the STATMOUNT_ constants */"
 .BR "    __u32  mnt_ns_id;" "   /* The id of mnt_ns to query the mnt_id in */"
@@ -89,7 +92,7 @@ .SH DESCRIPTION
 .I bufsize
 with the fields filled in as described below.
 .I flags
-must be 0.
+must either be 0 or STATMOUNT_BY_FD.
 .P
 (Note that reserved space and padding is omitted.)
 .SS The mnt_id_req structure
@@ -109,6 +112,24 @@ .SS The mnt_id_req structure
 and is used to specify a foreign mount namespace in which to query
 .IR req.mnt_id .
 .P
+.I req.mnt_fd
+is a file descriptor on a mount.
+If STATMOUNT_BY_FD flag is specified,
+.I req.mnt_id
+and
+.I req.mnt_ns_id
+are zeroed, the function will return information about the mount the fd is on.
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
@@ -384,6 +405,16 @@ .SH ERRORS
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
 .B E2BIG
 .I req
 is too large.
-- 
2.53.0

