Received: from mail-pl1-f193.google.com (mail-pl1-f193.google.com [209.85.214.193])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE72634FF5B
	for <criu@lists.linux.dev>; Sun, 22 Feb 2026 14:51:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.214.193
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1771771901; cv=none; b=Q1gG5ApPnU+O7e9J5svIdh3ychvEBkBsBBAGi5LO4f74o+7kxuGS215/GquxK9hP1vMSgpF+pXqlaS/dGr80bwYveg4qkaBdtZx43baXDec1jQarHkS9Ce8ayIUQzeSf3UsC/tt1/0ouHLnjYYLmpZDuAY2/8q4uNsM6XhcXVGA=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1771771901; c=relaxed/simple;
	bh=DhYHk8Polcxs+5cA2H8PnvvRk+9VjghVaB7sgHFGhcU=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=X/nehO9rEa86W9N52nca8YCJ37K0hqQxbYZBPzjSsjUI0oV9I0FVPjR3SfEiaZfYS4iTJa4oiaEMLdesDJN6YkNe1utE8l23EphG36ufPL3KMAA/68GFlUCuyVxEfGaUTMiHjJts02yBPGGnut+yxACihaRN+2czIo2xdZcdmig=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=UbH1AZx3; arc=none smtp.client-ip=209.85.214.193
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="UbH1AZx3"
Received: by mail-pl1-f193.google.com with SMTP id d9443c01a7336-2aad1bb5058so38435595ad.0
        for <criu@lists.linux.dev>; Sun, 22 Feb 2026 06:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1771771900; x=1772376700; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=76y0CIAJ5X4UByfI5xJ+a6PrN0l/NhKXUbI6EZpJ5DI=;
        b=UbH1AZx371XG1ZJqWWMygb8Z2y90Z7Zu88q1yPjW83g4QemLCGnGTm8Cvqm5gm6vNn
         YGdIQA2K3rRlWB7Rp8A+F7+JFzg3Hha0XaLbZ702qkP+qzoqXxVUxHTnZ3hNN5BUz93Q
         UD6aYHsSOoOa9292DoedCO7gjD/Hp3dJ2CpGPuzcQfa92Im+FIqHc3G4q75jrnFfCzMb
         Bpj5TfFe5t6dnXMo9s/ZNtpRZPgZjWTfsP+iGabtvwgiyVQ6z0DThUhz+Wnuw8pKUfSA
         oEOhsuJzdbMfdMgI1RBC2A04ccWWJirpvKWLZQUcV3qYF0EvG0LLYLcL6M/OOjooyfvy
         ls6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1771771900; x=1772376700;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=76y0CIAJ5X4UByfI5xJ+a6PrN0l/NhKXUbI6EZpJ5DI=;
        b=Z5+5r9oJmTr41RZHaEKdJAGPCMkjosroU5vWXK0QShE2k/V+xqAD1UTmXNWbzbcU/y
         1w/a45ZHE3lBy+m/xBMRQtUvOyiY1Jyr4esXC37gkGBu5b2W78TLJjaO4k2DXJulhDDx
         ddx/Q00dALk3eGt+ktVCCh3Kf4PbC2oT2moPtNr1LVQAue5FSMtJxxgCuoSrDjz1MW93
         yM9IY0285k9H8iYhSq0uv/luWCazBLUU1kXtD8rUKgaEVvGPsnx8UvYys/tMF7YKqS8K
         9eBTZTf4DkatP1DoF1iWwh+rmJYwjhq90ogwV998/vJt0Gzpky7zhEdGUtfKZ1PQEHUM
         Lw5g==
X-Forwarded-Encrypted: i=1; AJvYcCUA25hhS4zqmYqIWgk5FuTDxXEVgili7OkBPS8iAYg9RmQv5D3TqSusZ4axG2pa4NJ/Zxlp@lists.linux.dev
X-Gm-Message-State: AOJu0Yys+RxmUAIrKd1280ozzOApxdG/ausdY0XfjfAMrYvoFHkGTo+9
	1ITXtJxRz6lpvQgQGtEsIOrJw6qtREL2kOad7SsJqogu85li/mvas2r7
X-Gm-Gg: AZuq6aLbGixHMjc261ay6gZm6ybb7wHQrLVjSDOf2CF1fclq8NlBA5+YMRQqMzJwatM
	EsfnHi89BG7S7ijqVh7pHi+cC3eXVnhzHqeqXInAYqyHBA/agtMCMO+cDOW0NsiGGk4Unf5TIXE
	0oqmkUsnIEkFD2ntWe5VeLqts/MWfVigkVxYgo+oFdT1KWsZ6ikP1eQd9LYmcoL6yWmi5aUND5Z
	zEh5R9lr9lAepjz1sshnFn0ncF/o77eG3bOpysjqgXIjmja1NOIX/MCzkp3eNJMhyaTnpcYEMCw
	LMeBEcsMNDFUFYRIvWCjr/NUslu5rfTfUwGmaQt2vCp4fhnaXl6eSQYIf2CGCmmlkR8/5ig9ZEV
	8VU64zE/MUOt7e8YY2UhBuvWQRBoZGspJJO81SGgpDdTShfHd0EPvgxDW1DzWTfAUmvk6xssitG
	9ZPremE03DBvdsMEdYv1gEb3fMPv2JI/zNs8l3QMWKmDNDheWhuG31FGM=
X-Received: by 2002:a17:902:da90:b0:2aa:dbd6:605 with SMTP id d9443c01a7336-2ad744ec89cmr53264595ad.28.1771771900098;
        Sun, 22 Feb 2026 06:51:40 -0800 (PST)
Received: from fedora ([2405:201:3017:184:52f5:ed80:f874:1efc])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2ad7500e02asm45355415ad.56.2026.02.22.06.51.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 22 Feb 2026 06:51:39 -0800 (PST)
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
Subject: [PATCH v2 01/10] man/man2/statmount.2: Document req.mnt_ns_id and STATMOUNT_MNT_NS_ID
Date: Sun, 22 Feb 2026 20:15:51 +0530
Message-ID: <c7cb4bb9b8242009c672ddfd4d6568b8a7dde189.1771771560.git.b.sachdev1904@gmail.com>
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
 man/man2/statmount.2 | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index cdc96da92..4ffddc43a 100644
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
@@ -130,6 +136,14 @@ .SS The mnt_id_req structure
 as one or more bits may,
 in the future,
 be used to specify an extension to the buffer.
+.P
+.I req.mnt_ns_id
+can be obtained from
+.B NS_GET_MNTNS_ID
+.BR ioctl (2)
+operation and is used to specify a foreign mount namespace in which to query
+.I req.mnt_id
+(since Linux 6.11).
 .SS The returned information
 The status information for the target mount is returned in the
 .I statmount
@@ -232,6 +246,9 @@ .SS The returned information
 relative to the current root (ie if you are in a
 .BR chroot ).
 It is a null-terminated string.
+.TP
+.IR smbuf.mnt_ns_id " (since Linux 6.11)"
+The unique ID of the mount namespace the mount belongs to.
 .SH RETURN VALUE
 On success, zero is returned.
 On error, \-1 is returned, and
-- 
2.53.0

