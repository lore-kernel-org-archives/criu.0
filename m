Received: from mail-pl1-f196.google.com (mail-pl1-f196.google.com [209.85.214.196])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F3E2253EC
	for <criu@lists.linux.dev>; Sun, 22 Feb 2026 14:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.214.196
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1771771943; cv=none; b=L0SbjZ6/1h+rZi4QKkqthMG1pS3biA4Au7fr5ph3XLt8/zbvDrUOOrioeubfw6352nJrzUkS5nPnrPuzCJQ48xNcZhzXILT5sNAb80jVgZV9mpjJ0WpStYkqBs2jEEG7lf3uIOcXJL2BGmyssSX8/2Z0pKA8HeLnpIQ32BdAYFk=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1771771943; c=relaxed/simple;
	bh=gKLqiLzX6hmew9VMx2qlCqWq42ylLdj+5ZumHpFcSjo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=WB9njDAslebP92vmYIV4+IOvO6Y0Q1chUhncT0cddvIanQZFGZacwB3/UH/W5DWDtKHIRxGW5nCzPuB3uArFSB9Yoj8n8GEHBB67FWd1hVytsAeXJwzfbyDCw6ANMtVjAWaMck+Ziiaxrd42hegF4/E5Td4/pKJ4ysJzJqElOPM=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=behBRgpC; arc=none smtp.client-ip=209.85.214.196
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="behBRgpC"
Received: by mail-pl1-f196.google.com with SMTP id d9443c01a7336-2ad20007c73so16423375ad.2
        for <criu@lists.linux.dev>; Sun, 22 Feb 2026 06:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1771771942; x=1772376742; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to;
        bh=a3880Tl+3axRFIl1Mgotlw9rBMtq2UwL6CKS4/tmIII=;
        b=behBRgpCEtWusEv6g+qq8RmVQ/fvYXxC4jSzxm0gvdlKyFtqguL7ySnz6UhKeSUB1m
         3W1vgU4IdO8Dw43MIOGh3vYi6OsfZI9AJwCI/L4WLFEAIAcBjZKqMzIcrmApY8od0kuB
         4YBKiYybFvpkV8CnlVLHlpcDZiqcMCMxp8m0PVpdN2xLIi9IMAd83Pvdhqp2ZkKDkOWL
         FCXpZqn0sXSq0hXi/Uo2/IHco8yYJMCKeS9Xn9EC5pB199b7uxnoCpf++/+G5ogr/8Cs
         A8o82ZtSB0IOx1D6CBCOdNTltc64eOg+BZ6gK0okPv6zgpwo6KO5H7WlpsqlT5d7n7m3
         EHTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1771771942; x=1772376742;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to;
        bh=a3880Tl+3axRFIl1Mgotlw9rBMtq2UwL6CKS4/tmIII=;
        b=RcfPniLicNuPK921rhnHHElgQtJJZtDqY76OdtD/5jNncnHqFW/or7zx91RsuB/E9j
         gjop3rqOpmyvwVttuz4FL1aDBbqcMPUV282ciUCjDd3nL28ZYaKBQ9egI0W8STjCL9eV
         s4dW+w6F7KbipDyv1Ynz39vR2IPSacUOd//zubd9UpPNvaaHhF9t97ZouhmylKvgIeBY
         IR3p6XbgebERVeRuT3wCLFl5H1VRWfY55wKGt/Vb3jQJpk51/Ur3bfz0Vh2Nx1nin8AK
         F36EOSGkG6WJD+osQVp1ds4l7oa4ISZh5eAAJBdOxmvgjGMQ8aUw5/WdwWz349cjyyPD
         d5Bw==
X-Forwarded-Encrypted: i=1; AJvYcCXO/CiSuH8OWYoyk6CRDnDaDzHR2zUIgRyIlcn7K33Zx+jZUptvtijdLuV1n9lPSADJw1Gf@lists.linux.dev
X-Gm-Message-State: AOJu0YzUc4z1gRX7SIz12ytaznMuaxBNL+PPK8JqU4UU2pQ/9EB8hCcQ
	RVwePo1L6jxHsdTA093eQavKFOtreNE4XebFelS8G2dXiD7yGzBJdbpm
X-Gm-Gg: AZuq6aIxnyQoKHgrVZBc0AfNiq5vcs59AMwFyycyCjXXIUes0kQb/85ZhZkwsiOG4/P
	TqDWP+1k3JDW7qAhhVzETU1Wljj/QBRPeg/IZub1wcVv+JNIA5iHQu3vJODB+1FggfCEyvtBT+s
	xPdCMRt43l4NQetxtyDHpMKRqdkFotu5gaTSWmcO6cngaUt0cF7Cgc0mVMpt6A6z7q54mAF0DTe
	VmnVvkAsluRrfafJ5ZQwBDrz0Yke+NE7CInuM3p8bLgd+qkvtLKM420BA7ryF559ls55yEyY0JZ
	LIqPaowrj/dnzqwm7GRVeypjFADyyYfvp77iLYvnsVBjKDtbs0w0sB8EmPyH4Yq8dYbOM9vgJ9Y
	5JUsBR55j8JIIFu9Uro4ltN5mAHAcfeRfS7Wj2TDIk7DIjTGlKFjR7GJvViGEcf+oYqEy4eaOKs
	iLBbz15SZW7MZMSG0bUMrRbO6Wbk3WLpEuMhLNnkc3tvFxBMUauhHkVdiem1XNLlq5jg==
X-Received: by 2002:a17:902:fc48:b0:2a0:c1e4:e25 with SMTP id d9443c01a7336-2ad74582c6dmr48113445ad.54.1771771941662;
        Sun, 22 Feb 2026 06:52:21 -0800 (PST)
Received: from fedora ([2405:201:3017:184:52f5:ed80:f874:1efc])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2ad7500e02asm45355415ad.56.2026.02.22.06.52.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 22 Feb 2026 06:52:21 -0800 (PST)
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
Subject: [PATCH v2 08/10] man/man2/statmount.2: Document STATMOUNT_SUPPORTED_MASK
Date: Sun, 22 Feb 2026 20:15:58 +0530
Message-ID: <b537e03ab73d8677a53730311b5a3c11ff29a51b.1771771560.git.b.sachdev1904@gmail.com>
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

Document STATMOUNT_SUPPORTED_MASK flag and the corresponding field
introduced by it. It is used to determine the flags supported by the
current kernel. The text is based on this commit message [1].

Link [1]:
<https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=8f6116b5b77b0536d2ad7482ee42bfe58b8fac01>

Signed-off-by: Bhavik Sachdev <b.sachdev1904@gmail.com>
---
 man/man2/statmount.2 | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/man/man2/statmount.2 b/man/man2/statmount.2
index e24827ad4..7951c8391 100644
--- a/man/man2/statmount.2
+++ b/man/man2/statmount.2
@@ -60,6 +60,7 @@ .SH SYNOPSIS
 .B "    __u32  mnt_uidmap;"
 .B "    __u32  mnt_gidmap_num;"
 .B "    __u32  mnt_gidmap;"
+.B "    __u64  supported_mask;"
 .B "    char   str[];"
 .B };
 .EE
@@ -126,6 +127,7 @@ .SS The mnt_id_req structure
 STATMOUNT_OPT_SEC_ARRAY	/* Want/got opt_sec... */
 STATMOUNT_MNT_UIDMAP	/* Want/got uidmap... */
 STATMOUNT_MNT_GIDMAP	/* Want/got gidmap... */
+STATMOUNT_SUPPORTED_MASK	/* Want/got supported mask flags */
 .TE
 .in
 .P
@@ -340,6 +342,11 @@ .SS The returned information
 .IR smbuf.mnt_gidmap_num .
 The whole range of gid mappings must be resolvable in the user namespace
 of the caller.
+.TP
+.IR smbuf.supported_mask " (since Linux 6.15)"
+The ORed combination of
+.BI STATMOUNT_ *
+flags supported by the current kernel.
 .SH RETURN VALUE
 On success, zero is returned.
 On error, \-1 is returned, and
-- 
2.53.0

